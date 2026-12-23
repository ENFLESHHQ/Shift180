import { useEffect, useState } from 'react'
import type { ReactNode } from 'react'
import { ArrowRight, BookOpen, CalendarIcon, Check, ChevronLeft, Info, Play } from '../lib/icons'
import { publicContentClient, supabase } from '../lib/supabase'
import {
  getCachedOptionalCourse,
  listCachedOptionalChapters,
} from '../lib/lessonCache'
import {
  ARCHITECTURE_COURSE_ID,
  cacheOptionalCourseBundle,
  cachedOptionalCourseToCourse,
  cachedOptionalChapterToChapter,
  countOptionalCompleted,
  fetchOptionalCourse,
  fetchOptionalProgress,
  formatOptionalDuration,
  getChapterNeighbors,
  getOptionalLessonChecklist,
  getOptionalLessonGlossary,
  getOptionalLessonHtml,
  mergeOptionalProgress,
  readLocalOptionalProgress,
  sortOptionalChapters,
  upsertOptionalProgress,
  writeLocalOptionalProgress,
} from '../lib/optionalCourses'
import type { OptionalChapter, OptionalCourse, OptionalGlossaryTerm } from '../lib/optionalCourses'
import LessonVideoPlayer from './LessonVideoPlayer'

type OptionalCourseModuleProps = {
  mode: 'course' | 'chapter'
  courseId: string
  activeChapterId: string | null
  userId: string | null
  renderLessonHtml: (html: string, terms: OptionalGlossaryTerm[]) => ReactNode
  onOpenCourse: () => void
  onOpenChapter: (chapterId: string) => void
  onBackToCatalogue: () => void
}

export function OptionalCourseModule({
  mode,
  courseId,
  activeChapterId,
  userId,
  renderLessonHtml,
  onOpenCourse,
  onOpenChapter,
  onBackToCatalogue,
}: OptionalCourseModuleProps) {
  const [course, setCourse] = useState<OptionalCourse | null>(null)
  const [chapters, setChapters] = useState<OptionalChapter[]>([])
  const [completed, setCompleted] = useState<Set<string>>(() => new Set(readLocalOptionalProgress(userId, courseId)))
  const [loading, setLoading] = useState(true)
  const [loadError, setLoadError] = useState(false)
  const [offline, setOffline] = useState(() => typeof navigator !== 'undefined' && !navigator.onLine)

  useEffect(() => {
    let cancelled = false
    async function load() {
      setLoading(true)
      setLoadError(false)
      const localIds = readLocalOptionalProgress(userId, courseId)
      if (!cancelled) setCompleted(new Set(localIds))

      const [cachedCourse, cachedChapters] = await Promise.all([
        getCachedOptionalCourse(courseId),
        listCachedOptionalChapters(courseId),
      ])
      const hasCache = Boolean(cachedCourse && cachedChapters.length)
      if (hasCache && !cancelled) {
        setCourse(cachedOptionalCourseToCourse(cachedCourse!))
        setChapters(sortOptionalChapters(cachedChapters.map(cachedOptionalChapterToChapter)))
        setLoading(false)
      }

      const contentClient = publicContentClient ?? supabase
      if (contentClient && navigator.onLine) {
        try {
          const fresh = await fetchOptionalCourse(contentClient, courseId)
          if (fresh) {
            if (!cancelled) {
              setCourse(fresh.course)
              setChapters(fresh.chapters)
              setOffline(false)
              setLoading(false)
            }
            await cacheOptionalCourseBundle(fresh)
          } else if (!hasCache && !cancelled) {
            setLoadError(true)
          }
        } catch {
          if (!cancelled) {
            setOffline(true)
            if (!hasCache) setLoadError(true)
          }
        }
      } else if (!cancelled) {
        setOffline(true)
        if (!hasCache) setLoadError(true)
      }

      if (userId && supabase && navigator.onLine) {
        try {
          const serverIds = await fetchOptionalProgress(supabase, userId, courseId)
          const merged = mergeOptionalProgress(localIds, serverIds)
          if (!cancelled) setCompleted(new Set(merged))
          writeLocalOptionalProgress(userId, courseId, merged)
          const localOnly = merged.filter(id => !serverIds.includes(id))
          if (localOnly.length) await upsertOptionalProgress(supabase, userId, courseId, localOnly)
        } catch {
          // La progression locale reste disponible si le serveur est injoignable.
        }
      }
      if (!cancelled) setLoading(false)
    }
    void load()
    const handleOnline = () => { void load() }
    window.addEventListener('online', handleOnline)
    return () => { cancelled = true; window.removeEventListener('online', handleOnline) }
  }, [courseId, userId])

  function completeChapter(chapter: OptionalChapter) {
    if (completed.has(chapter.id)) return
    const next = new Set(completed)
    next.add(chapter.id)
    setCompleted(next)
    writeLocalOptionalProgress(userId, courseId, next)
    if (userId && supabase && navigator.onLine) {
      void upsertOptionalProgress(supabase, userId, courseId, [chapter.id])
    }
  }

  const sortedChapters = sortOptionalChapters(chapters)
  const activeChapter = sortedChapters.find(chapter => chapter.id === activeChapterId) ?? sortedChapters[0] ?? null
  const doneCount = countOptionalCompleted(sortedChapters, completed)
  const percent = sortedChapters.length ? Math.round(doneCount / sortedChapters.length * 100) : 0

  if (loading && !course) {
    return (
      <section className="lesson optional-page">
        <div className="lesson-loading" role="status" aria-live="polite">
          <span className="ef-loader" aria-hidden="true"><span /><span /></span>
          <p>Chargement du cours…</p>
        </div>
      </section>
    )
  }

  if (!course || loadError) {
    return (
      <section className="lesson optional-page">
        <div className="optional-shell">
          <button type="button" className="text-button optional-back" onClick={onBackToCatalogue}>
            <ChevronLeft size={16} /> Retour au catalogue
          </button>
          <div className="lesson-locked">
            <Info size={22} />
            <h2>Cours indisponible</h2>
            <p>Le cours facultatif ne peut pas être chargé pour le moment. Vérifie ta connexion puis réessaie.</p>
          </div>
        </div>
      </section>
    )
  }

  const offlineNotice = offline ? (
    <p className="optional-offline" role="status">
      <Info size={16} /> Version hors-ligne — le contenu enregistré reste accessible.
    </p>
  ) : null

  if (mode === 'chapter' && activeChapter) {
    const { previous, next } = getChapterNeighbors(sortedChapters, activeChapter.id)
    const html = getOptionalLessonHtml(activeChapter.lesson_content)
    const glossary = getOptionalLessonGlossary(activeChapter.lesson_content)
    const checklist = getOptionalLessonChecklist(activeChapter.lesson_content)
    const isDone = completed.has(activeChapter.id)

    return (
      <section className="lesson optional-page optional-chapter-page">
        <div className="optional-shell">
          <button type="button" className="text-button optional-back" onClick={onOpenCourse}>
            <ChevronLeft size={16} /> Retour au cours
          </button>
          <header className="optional-chapter-head">
            <p className="eyebrow">
              CHAPITRE {String(activeChapter.chapter_number).padStart(2, '0')} / {String(sortedChapters.length).padStart(2, '0')}
            </p>
            <h1>{activeChapter.title}<em>.</em></h1>
            <p className="optional-lead">{activeChapter.summary}</p>
            {offlineNotice}
          </header>

          <LessonVideoPlayer
            videos={activeChapter.video_resources}
            small="Vidéo du chapitre"
            title="Expliqué en vidéo"
          />

          <article className="optional-chapter-article">
            {html ? (
              <div className="lesson-rich-content">{renderLessonHtml(html, glossary)}</div>
            ) : (
              <p>Le contenu écrit de ce chapitre est en cours de préparation.</p>
            )}
            {checklist.length > 0 && (
              <div className="lesson-checklist optional-takeaways">
                <small>À RETENIR</small>
                <ul>
                  {checklist.map(item => <li key={item.position}>{item.label}</li>)}
                </ul>
              </div>
            )}
          </article>

          <div className="optional-chapter-actions">
            <button
              type="button"
              className="primary"
              disabled={isDone}
              onClick={() => completeChapter(activeChapter)}
            >
              {isDone ? <><Check size={16} /> CHAPITRE LU</> : 'MARQUER COMME LU'}
            </button>
            <div className="optional-chapter-nav">
              <button
                type="button"
                className="optional-nav-button"
                disabled={!previous}
                onClick={() => previous && onOpenChapter(previous.id)}
              >
                <ChevronLeft size={16} /> Précédent
              </button>
              <button
                type="button"
                className="optional-nav-button"
                disabled={!next}
                onClick={() => next && onOpenChapter(next.id)}
              >
                Suivant <ArrowRight size={16} />
              </button>
            </div>
          </div>

          <button type="button" className="text-button optional-back optional-back-bottom" onClick={onOpenCourse}>
            <ChevronLeft size={16} /> Retour à la liste des chapitres
          </button>
        </div>
      </section>
    )
  }

  return (
    <section className="lesson optional-page">
      <div className="optional-shell">
        <button type="button" className="text-button optional-back" onClick={onBackToCatalogue}>
          <ChevronLeft size={16} /> Retour au catalogue
        </button>
        <p className="eyebrow">COURS FACULTATIF / DÉVELOPPEUR</p>
        <h1>{course.title}<em>.</em></h1>
        <p className="optional-lead">{course.description}</p>
        <div className="optional-meta">
          <span className="pill">Facultatif</span>
          <span className="pill">{course.level}</span>
          <span><BookOpen size={14} /> {sortedChapters.length} chapitres</span>
          <span><Play size={14} /> ~2 h de vidéo</span>
          <span><CalendarIcon size={14} /> {formatOptionalDuration(course.estimated_minutes)} avec la lecture</span>
        </div>
        {offlineNotice}

        <div className="optional-progress-card">
          <div className="optional-progress-head">
            <div>
              <small>PROGRESSION DU COURS</small>
              <strong>{doneCount} / {sortedChapters.length} chapitres lus</strong>
            </div>
            <span>{percent} %</span>
          </div>
          <div className="bar"><i style={{ width: percent + '%' }} /></div>
          <p>Cette progression est indépendante des 180 jours du parcours principal.</p>
        </div>

        <ol className="optional-chapter-list">
          {sortedChapters.map(chapter => {
            const isDone = completed.has(chapter.id)
            return (
              <li key={chapter.id}>
                <button
                  type="button"
                  className={'optional-chapter-card' + (isDone ? ' done' : '')}
                  onClick={() => onOpenChapter(chapter.id)}
                >
                  <span className="optional-chapter-num">{String(chapter.chapter_number).padStart(2, '0')}</span>
                  <span className="optional-chapter-copy">
                    <strong>{chapter.title}</strong>
                    <span>{chapter.summary}</span>
                    <small>
                      {formatOptionalDuration(chapter.estimated_minutes)}
                      {chapter.video_resources.length > 0 ? ' · 1 vidéo' : ''}
                    </small>
                  </span>
                  <span className="optional-chapter-state">
                    {isDone ? <><Check size={14} /> Lu</> : <>Lire <ArrowRight size={14} /></>}
                  </span>
                </button>
              </li>
            )
          })}
        </ol>
      </div>
    </section>
  )
}

type OptionalCourseTeaserProps = {
  userId: string | null
  onOpen: () => void
}

export function OptionalCourseTeaser({ userId, onOpen }: OptionalCourseTeaserProps) {
  const [doneCount, setDoneCount] = useState(() => readLocalOptionalProgress(userId, ARCHITECTURE_COURSE_ID).length)

  useEffect(() => {
    let cancelled = false
    const localIds = readLocalOptionalProgress(userId, ARCHITECTURE_COURSE_ID)
    setDoneCount(localIds.length)
    if (userId && supabase && navigator.onLine) {
      void fetchOptionalProgress(supabase, userId, ARCHITECTURE_COURSE_ID).then(serverIds => {
        const merged = mergeOptionalProgress(localIds, serverIds)
        writeLocalOptionalProgress(userId, ARCHITECTURE_COURSE_ID, merged)
        if (!cancelled) setDoneCount(merged.length)
      }).catch(() => { /* garder le compteur local */ })
    }
    const handleOnline = () => {
      if (userId && supabase) {
        void fetchOptionalProgress(supabase, userId, ARCHITECTURE_COURSE_ID).then(serverIds => {
          const merged = mergeOptionalProgress(readLocalOptionalProgress(userId, ARCHITECTURE_COURSE_ID), serverIds)
          writeLocalOptionalProgress(userId, ARCHITECTURE_COURSE_ID, merged)
          if (!cancelled) setDoneCount(merged.length)
        }).catch(() => {})
      }
    }
    window.addEventListener('online', handleOnline)
    return () => { cancelled = true; window.removeEventListener('online', handleOnline) }
  }, [userId])

  const capped = Math.min(12, doneCount)
  const percent = Math.min(100, Math.round(capped / 12 * 100))

  return (
    <button type="button" className="optional-teaser-card" onClick={onOpen}>
      <span className="optional-teaser-main">
        <span className="pill">Facultatif</span>
        <strong className="optional-teaser-title">Architecture des ordinateurs<span>.</span></strong>
        <span className="optional-teaser-text">
          Les fondations de l’outil informatique : processeur, mémoire, stockage, système d’exploitation et exécution du code.
        </span>
        <span className="optional-teaser-meta">
          <span><BookOpen size={14} /> 12 chapitres courts</span>
          <span><Play size={14} /> ~2 h de vidéo</span>
          <span>Hors parcours 180 jours</span>
        </span>
      </span>
      <span className="optional-teaser-aside">
        <span className="optional-teaser-count">
          <strong>{String(capped).padStart(2, '0')} / 12</strong>
          <small>chapitres lus</small>
        </span>
        <span className="bar"><i style={{ width: percent + '%' }} /></span>
        <span className="optional-teaser-action">
          {capped > 0 ? 'Reprendre le cours' : 'Ouvrir le cours'} <ArrowRight size={16} />
        </span>
      </span>
    </button>
  )
}
