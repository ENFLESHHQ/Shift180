import type { SupabaseClient } from '@supabase/supabase-js'
import type { Database } from './database.types'
import { localGet, localSet } from './storage'
import { normalizeLessonVideos } from './lessonVideos'
import type { LessonVideo } from './lessonVideos'
import { cacheOptionalChapter, cacheOptionalCourse } from './lessonCache'
import type { CachedOptionalChapter, CachedOptionalCourse } from './lessonCache'

export const ARCHITECTURE_COURSE_ID = 'architecture-ordinateurs'

export type OptionalCourse = Database['public']['Tables']['optional_courses']['Row']
export type OptionalChapterRow = Database['public']['Tables']['optional_chapters']['Row']
export type OptionalChapter = Omit<OptionalChapterRow, 'video_resources'> & {
  video_resources: LessonVideo[]
}
export type OptionalGlossaryTerm = { term: string; definition: string }
export type OptionalLessonChecklistItem = { position: number; label: string; required: boolean }
export type OptionalCourseBundle = { course: OptionalCourse; chapters: OptionalChapter[] }

export function sortOptionalChapters<T extends { chapter_number: number }>(chapters: T[]): T[] {
  return [...chapters].sort((a, b) => a.chapter_number - b.chapter_number)
}

export function normalizeOptionalChapter(row: OptionalChapterRow): OptionalChapter {
  return { ...row, video_resources: normalizeLessonVideos(row.video_resources) }
}

export function getOptionalLessonHtml(content: unknown): string | null {
  if (!content || typeof content !== 'object' || !('html' in content)) return null
  const html = (content as { html?: unknown }).html
  return typeof html === 'string' && html.trim() ? html : null
}

export function getOptionalLessonGlossary(content: unknown): OptionalGlossaryTerm[] {
  if (!content || typeof content !== 'object' || !('glossary' in content)) return []
  const glossary = (content as { glossary?: unknown }).glossary
  if (!Array.isArray(glossary)) return []
  return glossary.flatMap(item => {
    if (!item || typeof item !== 'object') return []
    const term = (item as { term?: unknown }).term
    const definition = (item as { definition?: unknown }).definition
    return typeof term === 'string' && typeof definition === 'string' && term.trim() && definition.trim()
      ? [{ term: term.trim(), definition: definition.trim() }]
      : []
  })
}

export function getOptionalLessonChecklist(content: unknown): OptionalLessonChecklistItem[] {
  if (!content || typeof content !== 'object' || !('checklist' in content)) return []
  const checklist = (content as { checklist?: unknown }).checklist
  if (!Array.isArray(checklist)) return []
  return checklist.flatMap((item, index) => {
    if (!item || typeof item !== 'object') return []
    const label = (item as { label?: unknown }).label
    if (typeof label !== 'string' || !label.trim()) return []
    const position = (item as { position?: unknown }).position
    const required = (item as { required?: unknown }).required
    return [{
      position: typeof position === 'number' ? position : index + 1,
      label: label.trim(),
      required: required !== false,
    }]
  }).sort((a, b) => a.position - b.position)
}

export function countOptionalCompleted(chapters: OptionalChapter[], completedIds: Iterable<string>): number {
  const completed = completedIds instanceof Set ? completedIds : new Set(completedIds)
  return chapters.filter(chapter => completed.has(chapter.id)).length
}

export function getChapterNeighbors(chapters: OptionalChapter[], chapterId: string): { previous: OptionalChapter | null; next: OptionalChapter | null } {
  const sorted = sortOptionalChapters(chapters)
  const index = sorted.findIndex(chapter => chapter.id === chapterId)
  if (index < 0) return { previous: null, next: null }
  return { previous: sorted[index - 1] ?? null, next: sorted[index + 1] ?? null }
}

export function formatOptionalDuration(minutes: number | null | undefined): string {
  if (!minutes || minutes < 1) return '—'
  if (minutes < 60) return `${Math.round(minutes)} min`
  const hours = Math.floor(minutes / 60)
  const rest = Math.round(minutes % 60)
  return rest ? `${hours} h ${String(rest).padStart(2, '0')}` : `${hours} h`
}

export async function fetchOptionalCourse(client: SupabaseClient<Database>, courseId: string): Promise<OptionalCourseBundle | null> {
  const { data: course, error: courseError } = await client
    .from('optional_courses')
    .select('*')
    .eq('id', courseId)
    .eq('published', true)
    .maybeSingle()
  if (courseError || !course) return null
  const { data: chapters, error: chaptersError } = await client
    .from('optional_chapters')
    .select('*')
    .eq('course_id', courseId)
    .eq('published', true)
    .order('chapter_number', { ascending: true })
  if (chaptersError) return null
  return {
    course: course as OptionalCourse,
    chapters: sortOptionalChapters((chapters ?? []).map(row => normalizeOptionalChapter(row as OptionalChapterRow))),
  }
}

export async function cacheOptionalCourseBundle(bundle: OptionalCourseBundle): Promise<void> {
  const course: Omit<CachedOptionalCourse, 'accessed_at'> = bundle.course
  await cacheOptionalCourse(course)
  await Promise.all(bundle.chapters.map(chapter => cacheOptionalChapter({
    ...chapter,
    lesson_content: chapter.lesson_content,
  } as Omit<CachedOptionalChapter, 'accessed_at'>)))
}

export function cachedOptionalChapterToChapter(chapter: CachedOptionalChapter): OptionalChapter {
  return {
    id: chapter.id,
    course_id: chapter.course_id,
    chapter_number: chapter.chapter_number,
    slug: chapter.slug,
    title: chapter.title,
    summary: chapter.summary,
    lesson_content: chapter.lesson_content as OptionalChapter['lesson_content'],
    video_resources: normalizeLessonVideos(chapter.video_resources),
    estimated_minutes: chapter.estimated_minutes,
    published: chapter.published,
    created_at: '',
    updated_at: '',
  }
}

export function cachedOptionalCourseToCourse(course: CachedOptionalCourse): OptionalCourse {
  return {
    id: course.id,
    slug: course.slug,
    title: course.title,
    subtitle: course.subtitle,
    description: course.description,
    level: course.level,
    estimated_minutes: course.estimated_minutes,
    position: course.position,
    published: course.published,
    created_at: '',
    updated_at: '',
  }
}

// ── Progression locale + synchronisation compte ──

function optionalProgressStorageKey(courseId: string): string {
  return 'optional-progress:' + courseId
}

export function readLocalOptionalProgress(userId: string | null, courseId: string): string[] {
  try {
    const parsed = JSON.parse(localGet(optionalProgressStorageKey(courseId), userId) || '[]') as unknown
    return Array.isArray(parsed) ? parsed.filter((id): id is string => typeof id === 'string') : []
  } catch {
    return []
  }
}

export function writeLocalOptionalProgress(userId: string | null, courseId: string, chapterIds: Iterable<string>): void {
  localSet(optionalProgressStorageKey(courseId), JSON.stringify([...new Set(chapterIds)]), userId)
}

export function mergeOptionalProgress(...lists: string[][]): string[] {
  return [...new Set(lists.flat().filter(id => typeof id === 'string' && id.length > 0))]
}

export async function fetchOptionalProgress(
  client: SupabaseClient<Database>,
  userId: string,
  courseId: string,
): Promise<string[]> {
  const { data, error } = await client
    .from('user_optional_chapter_progress')
    .select('chapter_id')
    .eq('user_id', userId)
    .eq('course_id', courseId)
  if (error || !data) return []
  return data.map(row => row.chapter_id).filter(Boolean)
}

export async function upsertOptionalProgress(
  client: SupabaseClient<Database>,
  userId: string,
  courseId: string,
  chapterIds: string[],
): Promise<boolean> {
  if (!chapterIds.length) return true
  const completedAt = new Date().toISOString()
  const { error } = await client
    .from('user_optional_chapter_progress')
    .upsert(
      chapterIds.map(chapterId => ({
        user_id: userId,
        chapter_id: chapterId,
        course_id: courseId,
        completed_at: completedAt,
      })),
      { onConflict: 'user_id,chapter_id', ignoreDuplicates: true },
    )
  return !error
}
