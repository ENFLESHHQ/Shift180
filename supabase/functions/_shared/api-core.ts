// Fonctions pures de l'API Shift180 — testables hors Edge Runtime.

export const API_SCOPES = ['content:read', 'progress:read', 'progress:write', 'links:write'] as const
export type ApiScope = (typeof API_SCOPES)[number]

export type ApiErrorCode =
  | 'unauthorized'
  | 'forbidden'
  | 'not_found'
  | 'method_not_allowed'
  | 'validation_error'
  | 'conflict'
  | 'rate_limited'
  | 'idempotency_mismatch'
  | 'payload_too_large'
  | 'origin_not_allowed'
  | 'internal_error'

export type ApiClient = {
  id: string
  label: string
  key_prefix: string
  key_hash: string
  scopes: string[]
  rate_limit_per_hour: number
  active: boolean
  revoked_at: string | null
}

export type ProgressRow = {
  learning_day_id: string
  completed_at: string | null
  checklist_state: unknown
  updated_at?: string | null
}

export type DayInfo = {
  id: string
  day_number: number
  month_number: number
  title: string
  summary?: string | null
}

export type ChecklistItemInfo = {
  position: number
  label: string
  required: boolean
}

export type ChecklistState = Record<string, boolean>

export type ProgressPayload = {
  completed?: boolean
  completedAt?: string | null
  checklistState?: ChecklistState
}

export type ProgressSummary = {
  totalDays: number
  completedDays: number[]
  completedCount: number
  currentDay: number
  calendarStreak: number
  completedAtByDay: Record<string, string>
  checklistByDay: Record<string, ChecklistState>
  updatedAt: string | null
}

const API_KEY_PATTERN = /^(sh180_live_[a-f0-9]{8})_([a-f0-9]{48})$/
const EXTERNAL_USER_ID_PATTERN = /^[A-Za-z0-9._:@-]{1,200}$/
const IDEMPOTENCY_KEY_PATTERN = /^[A-Za-z0-9._:-]{8,200}$/
const LINK_CODE_PATTERN = /^[ABCDEFGHJKLMNPQRSTUVWXYZ23456789]{6}$/
const MAX_FUTURE_SKEW_MS = 5 * 60 * 1000

export type LinkPayload = {
  externalUserId: string
  code: string
}

export type BatchPayload = {
  externalUserIds: string[]
}

export function parseApiKey(raw: string | null | undefined): { prefix: string; key: string } | null {
  const value = (raw ?? '').trim()
  const match = API_KEY_PATTERN.exec(value)
  if (!match) return null
  return { prefix: match[1], key: value }
}

export async function sha256Hex(value: string): Promise<string> {
  const bytes = new TextEncoder().encode(value)
  const digest = await globalThis.crypto.subtle.digest('SHA-256', bytes)
  return [...new Uint8Array(digest)].map(byte => byte.toString(16).padStart(2, '0')).join('')
}

export function constantTimeEqual(a: string, b: string): boolean {
  if (a.length !== b.length) return false
  let diff = 0
  for (let index = 0; index < a.length; index++) diff |= a.charCodeAt(index) ^ b.charCodeAt(index)
  return diff === 0
}

export function parseBearerToken(header: string | null | undefined): string | null {
  if (!header) return null
  const match = /^Bearer\s+(.+)$/i.exec(header.trim())
  return match ? match[1].trim() : null
}

export function isValidExternalUserId(raw: string | null | undefined): raw is string {
  return typeof raw === 'string' && EXTERNAL_USER_ID_PATTERN.test(raw)
}

export function parseDayNumber(raw: string | null | undefined): number | null {
  if (!raw || !/^\d{1,3}$/.test(raw)) return null
  const value = Number(raw)
  return Number.isInteger(value) && value >= 1 && value <= 180 ? value : null
}

export function isValidIdempotencyKey(raw: string | null | undefined): raw is string {
  return typeof raw === 'string' && IDEMPOTENCY_KEY_PATTERN.test(raw)
}

export function isPlainObject(value: unknown): value is Record<string, unknown> {
  return !!value && typeof value === 'object' && !Array.isArray(value)
}

export function validateChecklistState(value: unknown): { ok: true; value: ChecklistState } | { ok: false; error: string } {
  if (!isPlainObject(value)) return { ok: false, error: 'checklistState doit être un objet de booléens.' }
  const entries = Object.entries(value)
  if (entries.length > 100) return { ok: false, error: 'checklistState contient trop d’entrées.' }
  const normalized: ChecklistState = {}
  for (const [key, entry] of entries) {
    if (!/^\d{1,5}$/.test(key)) return { ok: false, error: 'Les clés de checklistState doivent être des positions entières.' }
    const position = Number(key)
    if (!Number.isInteger(position) || position < 1) return { ok: false, error: 'Position de checklist invalide.' }
    if (typeof entry !== 'boolean') return { ok: false, error: 'Les valeurs de checklistState doivent être des booléens.' }
    normalized[String(position)] = entry
  }
  return { ok: true, value: normalized }
}

export function validateProgressPayload(body: unknown): { ok: true; value: ProgressPayload } | { ok: false; error: string } {
  if (!isPlainObject(body)) return { ok: false, error: 'Le corps de la requête doit être un objet JSON.' }
  const allowed = new Set(['completed', 'completedAt', 'checklistState'])
  const unknownKeys = Object.keys(body).filter(key => !allowed.has(key))
  if (unknownKeys.length) return { ok: false, error: `Champ(s) non reconnu(s) : ${unknownKeys.join(', ')}.` }
  if (!Object.keys(body).length) return { ok: false, error: 'Au moins un champ est attendu : completed, completedAt ou checklistState.' }

  const payload: ProgressPayload = {}
  if ('completed' in body) {
    if (typeof body.completed !== 'boolean') return { ok: false, error: 'completed doit être un booléen.' }
    payload.completed = body.completed
  }
  if ('completedAt' in body) {
    if (body.completedAt !== null && typeof body.completedAt !== 'string') {
      return { ok: false, error: 'completedAt doit être une date ISO 8601 ou null.' }
    }
    if (typeof body.completedAt === 'string') {
      const timestamp = Date.parse(body.completedAt)
      if (!Number.isFinite(timestamp)) return { ok: false, error: 'completedAt n’est pas une date valide.' }
      if (timestamp > Date.now() + MAX_FUTURE_SKEW_MS) return { ok: false, error: 'completedAt ne peut pas être dans le futur.' }
      payload.completedAt = new Date(timestamp).toISOString()
    } else {
      payload.completedAt = null
    }
  }
  if ('checklistState' in body) {
    const checklist = validateChecklistState(body.checklistState)
    if (!checklist.ok) return checklist
    payload.checklistState = checklist.value
  }
  return { ok: true, value: payload }
}

export function normalizeLinkCode(raw: string | null | undefined): string | null {
  if (typeof raw !== 'string') return null
  const normalized = raw.trim().toUpperCase().replace(/[\s-]/g, '')
  return LINK_CODE_PATTERN.test(normalized) ? normalized : null
}

export function validateLinkPayload(body: unknown): { ok: true; value: LinkPayload } | { ok: false; error: string } {
  if (!isPlainObject(body)) return { ok: false, error: 'Le corps de la requête doit être un objet JSON.' }
  const allowed = new Set(['externalUserId', 'code'])
  const unknownKeys = Object.keys(body).filter(key => !allowed.has(key))
  if (unknownKeys.length) return { ok: false, error: `Champ(s) non reconnu(s) : ${unknownKeys.join(', ')}.` }
  if (typeof body.externalUserId !== 'string' || !isValidExternalUserId(body.externalUserId.trim())) {
    return { ok: false, error: 'externalUserId invalide (1 à 200 caractères : lettres, chiffres, . _ : @ -).' }
  }
  const code = normalizeLinkCode(typeof body.code === 'string' ? body.code : null)
  if (!code) return { ok: false, error: 'Code de liaison invalide (6 caractères).' }
  return { ok: true, value: { externalUserId: body.externalUserId.trim(), code } }
}

export function validateBatchPayload(body: unknown): { ok: true; value: BatchPayload } | { ok: false; error: string } {
  if (!isPlainObject(body)) return { ok: false, error: 'Le corps de la requête doit être un objet JSON.' }
  const allowed = new Set(['externalUserIds'])
  const unknownKeys = Object.keys(body).filter(key => !allowed.has(key))
  if (unknownKeys.length) return { ok: false, error: `Champ(s) non reconnu(s) : ${unknownKeys.join(', ')}.` }
  if (!Array.isArray(body.externalUserIds) || body.externalUserIds.length === 0) {
    return { ok: false, error: 'externalUserIds doit être un tableau non vide (50 identifiants maximum).' }
  }
  if (body.externalUserIds.length > 50) {
    return { ok: false, error: 'externalUserIds est limité à 50 identifiants par requête.' }
  }
  const seen = new Set<string>()
  const externalUserIds: string[] = []
  for (const raw of body.externalUserIds) {
    if (typeof raw !== 'string' || !isValidExternalUserId(raw.trim())) {
      return { ok: false, error: 'Chaque identifiant de externalUserIds doit contenir 1 à 200 caractères valides.' }
    }
    const value = raw.trim()
    if (!seen.has(value)) {
      seen.add(value)
      externalUserIds.push(value)
    }
  }
  return { ok: true, value: { externalUserIds } }
}

export function sanitizeStoredChecklistState(value: unknown): ChecklistState {
  if (!isPlainObject(value)) return {}
  const normalized: ChecklistState = {}
  for (const [key, entry] of Object.entries(value)) {
    if (/^\d{1,5}$/.test(key) && typeof entry === 'boolean') normalized[String(Number(key))] = entry
  }
  return normalized
}

export function missingRequiredChecklistPositions(items: ChecklistItemInfo[], state: ChecklistState): number[] {
  return items.filter(item => item.required && state[String(item.position)] !== true).map(item => item.position)
}

export function localDateStamp(value: Date): string {
  const parts = new Intl.DateTimeFormat('en-CA', {
    timeZone: 'Africa/Brazzaville',
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
  }).formatToParts(value)
  const part = (type: string) => parts.find(item => item.type === type)?.value ?? '00'
  return part('year') + '-' + part('month') + '-' + part('day')
}

export function shiftDateStamp(stamp: string, deltaDays: number): string {
  const [year, month, day] = stamp.split('-').map(Number)
  const date = new Date(Date.UTC(year, (month || 1) - 1, (day || 1) + deltaDays))
  const pad = (value: number) => String(value).padStart(2, '0')
  return `${date.getUTCFullYear()}-${pad(date.getUTCMonth() + 1)}-${pad(date.getUTCDate())}`
}

export function computeCalendarStreak(dailyCounts: Map<string, number>, todayStamp: string): number {
  let cursor = (dailyCounts.get(todayStamp) ?? 0) > 0 ? todayStamp : shiftDateStamp(todayStamp, -1)
  if ((dailyCounts.get(cursor) ?? 0) <= 0) return 0
  let streak = 0
  while ((dailyCounts.get(cursor) ?? 0) > 0 && streak < 366) {
    streak++
    cursor = shiftDateStamp(cursor, -1)
  }
  return streak
}

export function canAccessCourseDay(
  dayNumber: number,
  completedDays: number[],
  completionDates: Record<string, string>,
  todayStamp = localDateStamp(new Date())
): boolean {
  if (completedDays.includes(dayNumber) || dayNumber === 1) return true
  if (dayNumber < 1 || dayNumber > 180) return false
  if (!completedDays.includes(dayNumber - 1)) return false
  const previousCompletedAt = completionDates[String(dayNumber - 1)]
  if (!previousCompletedAt) return false
  const parsed = new Date(previousCompletedAt)
  if (Number.isNaN(parsed.getTime())) return false
  return localDateStamp(parsed) < todayStamp
}

export function buildProgressSummary(days: DayInfo[], rows: ProgressRow[], todayStamp = localDateStamp(new Date())): ProgressSummary {
  const dayNumberById = new Map(days.map(day => [day.id, day.day_number]))
  const completedAtByDay: Record<string, string> = {}
  const checklistByDay: Record<string, ChecklistState> = {}
  let updatedAt: string | null = null

  for (const row of rows) {
    const dayNumber = dayNumberById.get(row.learning_day_id)
    if (!dayNumber) continue
    if (row.completed_at) completedAtByDay[String(dayNumber)] = row.completed_at
    checklistByDay[String(dayNumber)] = sanitizeStoredChecklistState(row.checklist_state)
    if (row.updated_at && (!updatedAt || Date.parse(row.updated_at) > Date.parse(updatedAt))) updatedAt = row.updated_at
  }

  const completedDays = Object.keys(completedAtByDay).map(Number).filter(day => Number.isInteger(day) && day >= 1 && day <= 180).sort((a, b) => a - b)
  let currentDay = 1
  while (currentDay <= 180 && completedDays.includes(currentDay)) currentDay++
  currentDay = Math.min(180, currentDay)

  const dailyCounts = new Map<string, number>()
  for (const completedAt of Object.values(completedAtByDay)) {
    const parsed = new Date(completedAt)
    if (Number.isNaN(parsed.getTime())) continue
    const stamp = localDateStamp(parsed)
    dailyCounts.set(stamp, (dailyCounts.get(stamp) ?? 0) + 1)
  }

  return {
    totalDays: days.length,
    completedDays,
    completedCount: completedDays.length,
    currentDay,
    calendarStreak: computeCalendarStreak(dailyCounts, todayStamp),
    completedAtByDay,
    checklistByDay,
    updatedAt,
  }
}

export function isOriginAllowed(origin: string | null, allowedOrigins: string[]): boolean {
  if (!origin) return true
  return allowedOrigins.includes(origin)
}

export function stableStringify(value: unknown): string {
  if (value === null || typeof value !== 'object') return JSON.stringify(value)
  if (Array.isArray(value)) return '[' + value.map(stableStringify).join(',') + ']'
  const entries = Object.entries(value as Record<string, unknown>).sort(([a], [b]) => a.localeCompare(b))
  return '{' + entries.map(([key, entry]) => JSON.stringify(key) + ':' + stableStringify(entry)).join(',') + '}'
}

export async function computeRequestHash(method: string, path: string, body: unknown): Promise<string> {
  return sha256Hex(`${method.toUpperCase()}\n${path}\n${stableStringify(body ?? null)}`)
}
