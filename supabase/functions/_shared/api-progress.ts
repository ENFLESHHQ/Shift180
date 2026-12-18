import {
  buildProgressSummary,
  canAccessCourseDay,
  localDateStamp,
  missingRequiredChecklistPositions,
  sanitizeStoredChecklistState,
} from './api-core.ts'
import type {
  ChecklistItemInfo,
  ChecklistState,
  DayInfo,
  ProgressPayload,
  ProgressRow,
} from './api-core.ts'
import type { ApiEnv } from './api-http.ts'
import { eq, restJson } from './api-supabase.ts'

export type CatalogDay = {
  dayNumber: number
  monthNumber: number
  title: string
  summary: string | null
  checklist: ChecklistItemInfo[]
}

export type DayProgressDetail = {
  day: {
    dayNumber: number
    monthNumber: number
    title: string
    summary: string | null
    checklist: ChecklistItemInfo[]
  }
  progress: {
    completed: boolean
    completedAt: string | null
    checklistState: ChecklistState
    updatedAt: string | null
  }
}

export type ProgressData = {
  days: DayInfo[]
  rows: ProgressRow[]
  summary: ReturnType<typeof buildProgressSummary>
}

type StoredChecklistRow = {
  learning_day_id: string
  position: number
  label: string
  required: boolean
}

export async function loadPublishedDays(env: ApiEnv): Promise<DayInfo[]> {
  return restJson<DayInfo[]>(
    env,
    '/rest/v1/learning_days?published=eq.true&select=id,day_number,month_number,title,summary&order=day_number.asc'
  )
}

export async function loadPublishedChecklist(env: ApiEnv, dayIds: string[]): Promise<Map<string, ChecklistItemInfo[]>> {
  const map = new Map<string, ChecklistItemInfo[]>()
  if (!dayIds.length) return map
  const rows = await restJson<StoredChecklistRow[]>(
    env,
    `/rest/v1/learning_checklist_items?learning_day_id=in.(${dayIds.map(encodeURIComponent).join(',')})&select=learning_day_id,position,label,required&order=position.asc`
  )
  for (const row of rows) {
    const list = map.get(row.learning_day_id) ?? []
    list.push({ position: row.position, label: row.label, required: row.required })
    map.set(row.learning_day_id, list)
  }
  return map
}

export async function loadProgressRows(env: ApiEnv, userId: string): Promise<ProgressRow[]> {
  return restJson<ProgressRow[]>(
    env,
    `/rest/v1/user_day_progress?user_id=eq.${eq(userId)}&select=learning_day_id,completed_at,checklist_state,updated_at`
  )
}

export async function loadProgressData(env: ApiEnv, userId: string): Promise<ProgressData> {
  const [days, rows] = await Promise.all([loadPublishedDays(env), loadProgressRows(env, userId)])
  return { days, rows, summary: buildProgressSummary(days, rows) }
}

export async function getCatalogDays(env: ApiEnv): Promise<CatalogDay[]> {
  const days = await loadPublishedDays(env)
  const checklistByDay = await loadPublishedChecklist(env, days.map(day => day.id))
  return days.map(day => ({
    dayNumber: day.day_number,
    monthNumber: day.month_number,
    title: day.title,
    summary: day.summary ?? null,
    checklist: checklistByDay.get(day.id) ?? [],
  }))
}

export async function getProgressSummary(env: ApiEnv, userId: string): Promise<ReturnType<typeof buildProgressSummary>> {
  return (await loadProgressData(env, userId)).summary
}

export type BatchProgressItem =
  | { externalUserId: string; linked: false }
  | ({ externalUserId: string; linked: true } & ReturnType<typeof buildProgressSummary>)

export async function getBatchProgressSummaries(
  env: ApiEnv,
  clientId: string,
  externalUserIds: string[]
): Promise<BatchProgressItem[]> {
  const encodedIds = externalUserIds.map(encodeURIComponent).join(',')
  const links = await restJson<{ external_user_id: string; user_id: string }[]>(
    env,
    `/rest/v1/api_client_user_links?client_id=eq.${eq(clientId)}&external_user_id=in.(${encodedIds})&select=external_user_id,user_id`
  )
  const linkByExternalId = new Map(links.map(link => [link.external_user_id, link.user_id]))
  const userIds = [...new Set(links.map(link => link.user_id))]
  if (!userIds.length) return externalUserIds.map(externalUserId => ({ externalUserId, linked: false as const }))

  const [days, rows] = await Promise.all([
    loadPublishedDays(env),
    restJson<(ProgressRow & { user_id: string })[]>(
      env,
      `/rest/v1/user_day_progress?user_id=in.(${userIds.map(encodeURIComponent).join(',')})&select=user_id,learning_day_id,completed_at,checklist_state,updated_at`
    ),
  ])
  const rowsByUserId = new Map<string, ProgressRow[]>()
  for (const row of rows) {
    const list = rowsByUserId.get(row.user_id) ?? []
    list.push(row)
    rowsByUserId.set(row.user_id, list)
  }

  return externalUserIds.map(externalUserId => {
    const userId = linkByExternalId.get(externalUserId)
    if (!userId) return { externalUserId, linked: false as const }
    return {
      externalUserId,
      linked: true as const,
      ...buildProgressSummary(days, rowsByUserId.get(userId) ?? []),
    }
  })
}

type DayWithChecklist = {
  day: DayInfo
  checklist: ChecklistItemInfo[]
  progressRow: ProgressRow | null
}

async function loadDayWithChecklist(env: ApiEnv, userId: string, dayNumber: number): Promise<DayWithChecklist | null> {
  const days = await restJson<DayInfo[]>(
    env,
    `/rest/v1/learning_days?day_number=eq.${dayNumber}&published=eq.true&select=id,day_number,month_number,title,summary&limit=1`
  )
  const day = days[0]
  if (!day) return null
  const [checklist, rows] = await Promise.all([
    restJson<ChecklistItemInfo[]>(
      env,
      `/rest/v1/learning_checklist_items?learning_day_id=eq.${eq(day.id)}&select=position,label,required&order=position.asc`
    ),
    restJson<ProgressRow[]>(
      env,
      `/rest/v1/user_day_progress?user_id=eq.${eq(userId)}&learning_day_id=eq.${eq(day.id)}&select=learning_day_id,completed_at,checklist_state,updated_at&limit=1`
    ),
  ])
  return { day, checklist, progressRow: rows[0] ?? null }
}

function toDetail(data: DayWithChecklist): DayProgressDetail {
  const row = data.progressRow
  return {
    day: {
      dayNumber: data.day.day_number,
      monthNumber: data.day.month_number,
      title: data.day.title,
      summary: data.day.summary ?? null,
      checklist: data.checklist,
    },
    progress: {
      completed: Boolean(row?.completed_at),
      completedAt: row?.completed_at ?? null,
      checklistState: sanitizeStoredChecklistState(row?.checklist_state),
      updatedAt: row?.updated_at ?? null,
    },
  }
}

export async function getDayProgress(env: ApiEnv, userId: string, dayNumber: number): Promise<DayProgressDetail | null> {
  const data = await loadDayWithChecklist(env, userId, dayNumber)
  return data ? toDetail(data) : null
}

type WriteResult =
  | { ok: true; detail: DayProgressDetail }
  | { ok: false; status: number; code: 'not_found' | 'validation_error' | 'conflict'; message: string; details?: unknown }

async function persistProgress(
  env: ApiEnv,
  userId: string,
  day: DayInfo,
  completedAt: string | null,
  checklistState: ChecklistState
): Promise<DayWithChecklist> {
  const updatedAt = new Date().toISOString()
  const upserted = await restJson<ProgressRow[]>(
    env,
    '/rest/v1/user_day_progress?on_conflict=user_id,learning_day_id&select=learning_day_id,completed_at,checklist_state,updated_at',
    {
      method: 'POST',
      headers: { Prefer: 'resolution=merge-duplicates,return=representation' },
      body: JSON.stringify([{
        user_id: userId,
        learning_day_id: day.id,
        completed_at: completedAt,
        checklist_state: checklistState,
        updated_at: updatedAt,
      }]),
    }
  )
  const checklist = await restJson<ChecklistItemInfo[]>(
    env,
    `/rest/v1/learning_checklist_items?learning_day_id=eq.${eq(day.id)}&select=position,label,required&order=position.asc`
  )
  return { day, checklist, progressRow: upserted[0] ?? { learning_day_id: day.id, completed_at: completedAt, checklist_state: checklistState, updated_at: updatedAt } }
}

export async function updateDayProgress(
  env: ApiEnv,
  userId: string,
  dayNumber: number,
  payload: ProgressPayload
): Promise<WriteResult> {
  const current = await loadDayWithChecklist(env, userId, dayNumber)
  if (!current) return { ok: false, status: 404, code: 'not_found', message: 'Jour introuvable ou non publié.' }

  const existingRow = current.progressRow
  const existingChecklist = sanitizeStoredChecklistState(existingRow?.checklist_state)
  const checklistState = payload.checklistState ?? existingChecklist
  let completedAt = existingRow?.completed_at ?? null

  if (payload.completed === false) {
    completedAt = null
  } else if (payload.completed === undefined && payload.completedAt !== undefined) {
    completedAt = payload.completedAt
  } else if (payload.completed === true) {
    if (payload.completedAt === null) {
      completedAt = existingRow?.completed_at ?? new Date().toISOString()
    } else {
      completedAt = payload.completedAt ?? existingRow?.completed_at ?? new Date().toISOString()
    }

    const missing = missingRequiredChecklistPositions(current.checklist, checklistState)
    if (missing.length) {
      return {
        ok: false,
        status: 422,
        code: 'validation_error',
        message: 'Tous les points obligatoires de la checklist doivent être validés avant de terminer le jour.',
        details: { reason: 'checklist_incomplete', missingPositions: missing },
      }
    }

    if (dayNumber > 1 && !existingRow?.completed_at) {
      const progressData = await loadProgressData(env, userId)
      const allowed = canAccessCourseDay(
        dayNumber,
        progressData.summary.completedDays,
        progressData.summary.completedAtByDay,
        localDateStamp(new Date())
      )
      if (!allowed) {
        return {
          ok: false,
          status: 409,
          code: 'conflict',
          message: 'Ce jour est verrouillé : le jour précédent doit être validé et débloqué.',
          details: { reason: 'day_locked', dayNumber },
        }
      }
    }
  }

  const saved = await persistProgress(env, userId, current.day, completedAt, checklistState)
  return { ok: true, detail: toDetail(saved) }
}

export async function removeDayProgress(env: ApiEnv, userId: string, dayNumber: number): Promise<WriteResult> {
  const current = await loadDayWithChecklist(env, userId, dayNumber)
  if (!current) return { ok: false, status: 404, code: 'not_found', message: 'Jour introuvable ou non publié.' }

  const progressData = await loadProgressData(env, userId)
  const laterCompleted = progressData.summary.completedDays.filter(day => day > dayNumber)
  if (laterCompleted.length) {
    return {
      ok: false,
      status: 409,
      code: 'conflict',
      message: 'Impossible de retirer ce jour : des jours suivants sont déjà validés.',
      details: { reason: 'later_days_completed', days: laterCompleted },
    }
  }

  const checklistState = sanitizeStoredChecklistState(current.progressRow?.checklist_state)
  const saved = await persistProgress(env, userId, current.day, null, checklistState)
  return { ok: true, detail: toDetail(saved) }
}
