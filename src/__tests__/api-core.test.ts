import { describe, expect, it } from 'vitest'
import {
  buildProgressSummary,
  canAccessCourseDay,
  computeRequestHash,
  isOriginAllowed,
  isValidExternalUserId,
  isValidIdempotencyKey,
  missingRequiredChecklistPositions,
  normalizeLinkCode,
  parseApiKey,
  parseBearerToken,
  parseDayNumber,
  sha256Hex,
  stableStringify,
  validateBatchPayload,
  validateChecklistState,
  validateLinkPayload,
  validateProgressPayload,
} from '../../supabase/functions/_shared/api-core'

describe('clés et authentification API', () => {
  it('reconnaît une clé sh180_live valide', () => {
    const key = `sh180_live_${'a'.repeat(8)}_${'b'.repeat(48)}`
    expect(parseApiKey(key)).toEqual({ prefix: `sh180_live_${'a'.repeat(8)}`, key })
  })

  it('refuse une clé au format invalide', () => {
    expect(parseApiKey('')).toBeNull()
    expect(parseApiKey('sh180_live_short')).toBeNull()
    expect(parseApiKey(`sh180_live_${'Z'.repeat(8)}_${'b'.repeat(48)}`)).toBeNull()
  })

  it('extrait le jeton Bearer', () => {
    expect(parseBearerToken('Bearer abcdef')).toBe('abcdef')
    expect(parseBearerToken('Basic abcdef')).toBeNull()
    expect(parseBearerToken(null)).toBeNull()
  })

  it('calcule un SHA-256 stable', async () => {
    const digest = await sha256Hex('shift180')
    expect(digest).toMatch(/^[a-f0-9]{64}$/)
    expect(await sha256Hex('shift180')).toBe(digest)
  })
})

describe('validation des entrées', () => {
  it('accepte un identifiant utilisateur externe propre', () => {
    expect(isValidExternalUserId('lms-user-42')).toBe(true)
    expect(isValidExternalUserId('user@campus.cg')).toBe(true)
    expect(isValidExternalUserId('bad/user')).toBe(false)
    expect(isValidExternalUserId('')).toBe(false)
  })

  it('valide les jours 1 à 180', () => {
    expect(parseDayNumber('1')).toBe(1)
    expect(parseDayNumber('180')).toBe(180)
    expect(parseDayNumber('0')).toBeNull()
    expect(parseDayNumber('181')).toBeNull()
    expect(parseDayNumber('1.5')).toBeNull()
  })

  it('valide les clés d’idempotence', () => {
    expect(isValidIdempotencyKey('sync-2026-0001')).toBe(true)
    expect(isValidIdempotencyKey('short')).toBe(false)
    expect(isValidIdempotencyKey('a'.repeat(201))).toBe(false)
  })

  it('normalise et valide une checklist', () => {
    expect(validateChecklistState({ '01': true, '2': false })).toEqual({ ok: true, value: { '1': true, '2': false } })
    expect(validateChecklistState({ foo: true }).ok).toBe(false)
    expect(validateChecklistState({ '1': 'oui' }).ok).toBe(false)
    expect(validateChecklistState([]).ok).toBe(false)
  })

  it('valide le corps de mise à jour de progression', () => {
    const valid = validateProgressPayload({ completed: true, completedAt: '2026-12-17T10:00:00.000Z', checklistState: { '1': true } })
    expect(valid.ok).toBe(true)
    expect(validateProgressPayload({}).ok).toBe(false)
    expect(validateProgressPayload({ completed: 'yes' }).ok).toBe(false)
    expect(validateProgressPayload({ unknown: true }).ok).toBe(false)
    expect(validateProgressPayload({ completedAt: 'not-a-date' }).ok).toBe(false)
    expect(validateProgressPayload({ completedAt: '2999-01-01T00:00:00.000Z' }).ok).toBe(false)
    expect(validateProgressPayload({ completed: false, completedAt: null })).toEqual({ ok: true, value: { completed: false, completedAt: null } })
  })

  it('liste les points obligatoires manquants', () => {
    const items = [
      { position: 1, label: 'Lire', required: true },
      { position: 2, label: 'Option', required: false },
      { position: 3, label: 'Pratiquer', required: true },
    ]
    expect(missingRequiredChecklistPositions(items, { '1': true })).toEqual([3])
    expect(missingRequiredChecklistPositions(items, { '1': true, '3': true })).toEqual([])
  })

  it('normalise et valide un code de liaison', () => {
    expect(normalizeLinkCode(' ab2-cd3 ')).toBe('AB2CD3')
    expect(normalizeLinkCode('AB2CD')).toBeNull()
    expect(normalizeLinkCode('AB2CD0')).toBeNull()
    expect(validateLinkPayload({ externalUserId: 'lms-user-42', code: 'ab2-cd3' })).toEqual({
      ok: true,
      value: { externalUserId: 'lms-user-42', code: 'AB2CD3' },
    })
    expect(validateLinkPayload({ externalUserId: 'lms-user-42' }).ok).toBe(false)
    expect(validateLinkPayload({ externalUserId: 'bad/id', code: 'AB2CD3' }).ok).toBe(false)
    expect(validateLinkPayload({ externalUserId: 'lms-user-42', code: 'AB2CD3', extra: true }).ok).toBe(false)
  })

  it('valide une demande de progression groupée', () => {
    expect(validateBatchPayload({ externalUserIds: ['user-1', 'user-2', 'user-1'] })).toEqual({
      ok: true,
      value: { externalUserIds: ['user-1', 'user-2'] },
    })
    expect(validateBatchPayload({ externalUserIds: [] }).ok).toBe(false)
    expect(validateBatchPayload({ externalUserIds: ['bad/id'] }).ok).toBe(false)
    expect(validateBatchPayload({ externalUserIds: Array.from({ length: 51 }, (_, i) => `user-${i}`) }).ok).toBe(false)
    expect(validateBatchPayload({ externalUserIds: ['user-1'], other: true }).ok).toBe(false)
  })
})

describe('règles pédagogiques et résumé de progression', () => {
  const days = [
    { id: 'd1', day_number: 1, month_number: 1, title: 'Jour 1' },
    { id: 'd2', day_number: 2, month_number: 1, title: 'Jour 2' },
    { id: 'd3', day_number: 3, month_number: 1, title: 'Jour 3' },
  ]

  it('applique le déblocage séquentiel', () => {
    const dates = { '1': '2026-12-16T10:00:00.000Z' }
    expect(canAccessCourseDay(1, [], {}, '2026-12-17')).toBe(true)
    expect(canAccessCourseDay(2, [1], dates, '2026-12-17')).toBe(true)
    expect(canAccessCourseDay(2, [1], dates, '2026-12-16')).toBe(false)
    expect(canAccessCourseDay(3, [1], dates, '2026-12-17')).toBe(false)
  })

  it('construit le résumé des jours validés, du jour courant et de la série', () => {
    const rows = [
      { learning_day_id: 'd1', completed_at: '2026-12-15T10:00:00.000Z', checklist_state: { '1': true }, updated_at: '2026-12-15T10:00:00.000Z' },
      { learning_day_id: 'd2', completed_at: '2026-12-16T09:00:00.000Z', checklist_state: { '1': true, '2': false }, updated_at: '2026-12-16T09:00:00.000Z' },
      { learning_day_id: 'd3', completed_at: null, checklist_state: { '1': true }, updated_at: '2026-12-16T12:00:00.000Z' },
    ]
    const summary = buildProgressSummary(days, rows, '2026-12-17')
    expect(summary.totalDays).toBe(3)
    expect(summary.completedDays).toEqual([1, 2])
    expect(summary.completedCount).toBe(2)
    expect(summary.currentDay).toBe(3)
    expect(summary.calendarStreak).toBe(2)
    expect(summary.completedAtByDay['1']).toBe('2026-12-15T10:00:00.000Z')
    expect(summary.checklistByDay['2']).toEqual({ '1': true, '2': false })
    expect(summary.updatedAt).toBe('2026-12-16T12:00:00.000Z')
  })

  it('ignore les lignes de jours non publiés', () => {
    const rows = [{ learning_day_id: 'unknown', completed_at: '2026-12-16T00:00:00.000Z', checklist_state: {} }]
    const summary = buildProgressSummary(days, rows, '2026-12-17')
    expect(summary.completedDays).toEqual([])
    expect(summary.currentDay).toBe(1)
  })
})

describe('origines, hachage et idempotence', () => {
  it('autorise les appels serveur sans Origin et refuse les origines non listées', () => {
    expect(isOriginAllowed(null, [])).toBe(true)
    expect(isOriginAllowed('https://shift180.pages.dev', [])).toBe(false)
    expect(isOriginAllowed('https://shift180.pages.dev', ['https://shift180.pages.dev'])).toBe(true)
  })

  it('produit un hash de requête stable quel que soit l’ordre des clés', async () => {
    expect(stableStringify({ b: 1, a: { d: 2, c: 3 } })).toBe('{"a":{"c":3,"d":2},"b":1}')
    const first = await computeRequestHash('put', '/v1/users/u/progress/1', { completed: true, checklistState: { '1': true } })
    const second = await computeRequestHash('PUT', '/v1/users/u/progress/1', { checklistState: { '1': true }, completed: true })
    expect(first).toBe(second)
    const third = await computeRequestHash('PUT', '/v1/users/u/progress/1', { completed: false })
    expect(third).not.toBe(first)
  })
})
