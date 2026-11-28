import { describe, it, expect } from 'vitest'

// ── Helpers extraits d'App.tsx (fonctions pures, testables isolément) ──
function localDateStamp(value: Date): string {
  const parts = new Intl.DateTimeFormat('en-CA', { timeZone: 'Africa/Brazzaville', year: 'numeric', month: '2-digit', day: '2-digit' }).formatToParts(value)
  const part = (type: string) => parts.find(item => item.type === type)?.value ?? '00'
  return part('year') + '-' + part('month') + '-' + part('day')
}

function canAccessCourseDay(
  dayNumber: number,
  completedDays: number[],
  completionDates: Record<string, string>,
  todayStamp = localDateStamp(new Date())
): boolean {
  if (completedDays.includes(dayNumber) || dayNumber === 1) return true
  if (dayNumber < 1 || dayNumber > 180) return false
  if (!completedDays.includes(dayNumber - 1)) return false
  // Règle pédagogique : le jour N se débrouille à partir du lendemain
  // de la validation du jour N-1 (heure locale Africa/Brazzaville).
  const prevCompletedAt = completionDates[String(dayNumber - 1)]
  if (!prevCompletedAt) return false
  const prevDayStamp = localDateStamp(new Date(prevCompletedAt))
  return prevDayStamp < todayStamp
}

function isValidEmail(value: string): boolean {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value.trim())
}

// ── localDateStamp ──────────────────────────────────────────────────────────

describe('localDateStamp', () => {
  it('retourne une date au format AAAA-MM-JJ', () => {
    const d = new Date(2026, 10, 28) // 28 novembre 2026
    const result = localDateStamp(d)
    expect(result).toMatch(/^\d{4}-\d{2}-\d{2}$/)
  })

  it('utilise le fuseau Africa/Brazzaville (UTC+1)', () => {
    // Minuit UTC le 28 novembre = 01:00 à Brazzaville (UTC+1), même jour local
    const d = new Date(Date.UTC(2026, 10, 28, 0, 0, 0))
    const result = localDateStamp(d)
    expect(result).toBe('2026-11-28')
  })
})

// ── canAccessCourseDay ──────────────────────────────────────────────────────

describe('canAccessCourseDay', () => {
  // todayStamp = 2026-11-28 (jour de test)
  const todayStamp = '2026-11-28'

  it('jour 1 est toujours accessible', () => {
    expect(canAccessCourseDay(1, [], {}, todayStamp)).toBe(true)
  })

  it('jour non consécutif (jour 3 sans jour 2) est bloqué', () => {
    expect(canAccessCourseDay(3, [1], {}, todayStamp)).toBe(false)
  })

  it('jour déjà complété est accessible', () => {
    expect(canAccessCourseDay(5, [5], {}, todayStamp)).toBe(true)
  })

  it('jour hors limites (0 ou 181) est bloqué', () => {
    expect(canAccessCourseDay(0, [1], {}, todayStamp)).toBe(false)
    expect(canAccessCourseDay(181, [1], {}, todayStamp)).toBe(false)
  })

  it('jour 2 accessible si jour 1 complété hier (avant aujourd\'hui)', () => {
    const dates = { '1': '2026-11-27T10:00:00Z' } // complété le 27/11
    expect(canAccessCourseDay(2, [1], dates, todayStamp)).toBe(true)
  })

  it('jour 2 BLOQUÉ si jour 1 complété aujourd\'hui (même jour)', () => {
    const dates = { '1': '2026-11-28T10:00:00Z' } // complété le 28/11 = aujourd'hui
    expect(canAccessCourseDay(2, [1], dates, todayStamp)).toBe(false)
  })

  it('jour 2 BLOQUÉ si jour 1 complété sans date', () => {
    const dates = {} as Record<string, string>
    expect(canAccessCourseDay(2, [1], dates, todayStamp)).toBe(false)
  })

  it('jour 3 accessible si jour 2 complété hier', () => {
    const dates = { '1': '2026-11-26T10:00:00Z', '2': '2026-11-27T14:00:00Z' }
    expect(canAccessCourseDay(3, [1, 2], dates, todayStamp)).toBe(true)
  })
})

// ── isValidEmail ────────────────────────────────────────────────────────────

describe('isValidEmail', () => {
  it('accepte les adresses valides', () => {
    expect(isValidEmail('user@example.com')).toBe(true)
    expect(isValidEmail('prenom.nom@domaine.co.uk')).toBe(true)
  })

  it('rejette les adresses invalides', () => {
    expect(isValidEmail('')).toBe(false)
    expect(isValidEmail('pasunadresse')).toBe(false)
    expect(isValidEmail('user@')).toBe(false)
    expect(isValidEmail('@example.com')).toBe(false)
  })
})
