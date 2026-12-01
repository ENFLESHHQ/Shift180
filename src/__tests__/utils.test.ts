import { describe, it, expect } from 'vitest'
import { buildProgressGraph, localDateStamp, shiftDateStamp } from '../lib/progressGraph'

// ── Helpers extraits d'App.tsx (fonctions pures, testables isolément) ──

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

// ── buildProgressGraph ──────────────────────────────────────────────────────

describe('buildProgressGraph', () => {
  it('construit une courbe plate quand aucun jour n\'est validé', () => {
    const graph = buildProgressGraph([], {}, 260, 48, '2026-12-01')
    expect(graph.points).toHaveLength(0)
    expect(graph.calendarStreak).toBe(0)
    expect(graph.todayCount).toBe(0)
    expect(graph.path).toContain('M')
  })

  it('évolue jour après jour avec les dates réelles de validation et calcule la série', () => {
    const days = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    const dates: Record<string, string> = {
      '1': '2026-11-28T12:00:00Z',
      '2': '2026-11-28T12:05:00Z',
      '3': '2026-11-28T12:10:00Z',
      '4': '2026-11-28T12:15:00Z',
      '5': '2026-11-28T12:20:00Z',
      '6': '2026-11-28T12:25:00Z',
      '7': '2026-11-28T12:30:00Z',
      '8': '2026-11-29T21:35:00Z',
      '9': '2026-11-30T15:51:00Z',
      '10': '2026-12-01T07:19:00Z',
    }
    const graph = buildProgressGraph(days, dates, 260, 48, '2026-12-01')
    expect(graph.mode).toBe('calendar')
    expect(graph.calendarStreak).toBe(4)
    expect(graph.todayCount).toBe(1)
    expect(graph.maxTotal).toBe(10)
    const last = graph.points[graph.points.length - 1]
    const prev = graph.points[graph.points.length - 2]
    expect(last.total).toBe(10)
    expect(prev.total).toBe(9)
    expect(last.y).toBeLessThan(prev.y)
    expect(last.x).toBeGreaterThan(prev.x)
  })

  it('bascule en mode parcours quand aucune date n\'est enregistrée', () => {
    const graph = buildProgressGraph([1, 2, 3], {}, 260, 48, '2026-12-01')
    expect(graph.mode).toBe('curriculum')
    expect(graph.maxTotal).toBe(3)
    expect(graph.points[graph.points.length - 1].total).toBe(3)
  })

  it('décale correctement les dates calendaires', () => {
    expect(shiftDateStamp('2026-12-01', -1)).toBe('2026-11-30')
    expect(shiftDateStamp('2026-11-30', 1)).toBe('2026-12-01')
  })
})
