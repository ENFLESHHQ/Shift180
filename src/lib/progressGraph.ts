export type ProgressPoint = {
  x: number
  y: number
  label: string
  total: number
  added: number
}

export type ProgressGraphData = {
  path: string
  areaPath: string
  points: ProgressPoint[]
  calendarStreak: number
  todayCount: number
  startLabel: string
  endLabel: string
  maxTotal: number
  mode: 'calendar' | 'curriculum'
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
  const [y, m, d] = stamp.split('-').map(Number)
  const dt = new Date(Date.UTC(y, (m || 1) - 1, (d || 1) + deltaDays))
  const pad = (n: number) => String(n).padStart(2, '0')
  return `${dt.getUTCFullYear()}-${pad(dt.getUTCMonth() + 1)}-${pad(dt.getUTCDate())}`
}

function formatShortDate(stamp: string): string {
  const [y, m, d] = stamp.split('-').map(Number)
  if (!y || !m || !d) return stamp
  return `${String(d).padStart(2, '0')}/${String(m).padStart(2, '0')}`
}

export function computeCalendarStreak(
  dailyCounts: Map<string, number>,
  todayStamp: string
): number {
  let cursor = (dailyCounts.get(todayStamp) ?? 0) > 0
    ? todayStamp
    : shiftDateStamp(todayStamp, -1)
  if ((dailyCounts.get(cursor) ?? 0) <= 0) return 0
  let streak = 0
  while ((dailyCounts.get(cursor) ?? 0) > 0 && streak < 366) {
    streak++
    cursor = shiftDateStamp(cursor, -1)
  }
  return streak
}

export function buildProgressGraph(
  days: number[],
  completionDates: Record<string, string>,
  width: number,
  height: number,
  todayStamp = localDateStamp(new Date())
): ProgressGraphData {
  const uniqueDays = [...new Set(days)].filter(n => n >= 1 && n <= 180).sort((a, b) => a - b)
  const padX = Math.min(6, width * 0.02)
  const padTop = Math.max(5, Math.round(height * 0.12))
  const padBottom = Math.max(5, Math.round(height * 0.12))
  const usableW = Math.max(1, width - padX * 2)
  const usableH = Math.max(1, height - padTop - padBottom)
  const baseY = padTop + usableH

  if (uniqueDays.length === 0) {
    const path = `M${padX.toFixed(1)} ${baseY.toFixed(1)} L${(width - padX).toFixed(1)} ${baseY.toFixed(1)}`
    return {
      path,
      areaPath: `${path} L${(width - padX).toFixed(1)} ${height} L${padX.toFixed(1)} ${height} Z`,
      points: [],
      calendarStreak: 0,
      todayCount: 0,
      startLabel: formatShortDate(shiftDateStamp(todayStamp, -6)),
      endLabel: formatShortDate(todayStamp),
      maxTotal: 0,
      mode: 'calendar',
    }
  }

  const dailyCounts = new Map<string, number>()
  let datedCount = 0
  for (const dayNumber of uniqueDays) {
    const raw = completionDates[String(dayNumber)]
    if (!raw) continue
    const parsed = new Date(raw)
    if (Number.isNaN(parsed.getTime())) continue
    const stamp = localDateStamp(parsed)
    dailyCounts.set(stamp, (dailyCounts.get(stamp) ?? 0) + 1)
    datedCount++
  }

  if (dailyCounts.size > 0) {
    const sortedStamps = [...dailyCounts.keys()].sort()
    const firstStamp = sortedStamps[0]
    const lastStamp = sortedStamps[sortedStamps.length - 1]
    const endStamp = lastStamp > todayStamp ? lastStamp : todayStamp
    const minWindowStart = shiftDateStamp(endStamp, -6)
    const baselineStart = shiftDateStamp(firstStamp, -1)
    const windowStart = baselineStart < minWindowStart ? baselineStart : minWindowStart

    const rawSeries: Array<{ label: string; total: number; added: number }> = []
    let running = uniqueDays.length - datedCount
    let cursor = windowStart
    let guard = 0
    while (cursor <= endStamp && guard < 400) {
      const added = dailyCounts.get(cursor) ?? 0
      running += added
      rawSeries.push({ label: cursor, total: running, added })
      cursor = shiftDateStamp(cursor, 1)
      guard++
    }

    const maxTotal = Math.max(1, running)
    const denom = Math.max(1, rawSeries.length - 1)
    const points: ProgressPoint[] = rawSeries.map((entry, index) => ({
      x: Number((padX + (index / denom) * usableW).toFixed(1)),
      y: Number((padTop + usableH - (entry.total / maxTotal) * usableH).toFixed(1)),
      label: formatShortDate(entry.label),
      total: entry.total,
      added: entry.added,
    }))

    const path = points.map((pt, i) => `${i === 0 ? 'M' : 'L'}${pt.x} ${pt.y}`).join(' ')
    const firstX = points[0]?.x ?? padX
    const lastX = points[points.length - 1]?.x ?? width - padX
    return {
      path,
      areaPath: `${path} L${lastX} ${height} L${firstX} ${height} Z`,
      points,
      calendarStreak: computeCalendarStreak(dailyCounts, todayStamp),
      todayCount: dailyCounts.get(todayStamp) ?? 0,
      startLabel: formatShortDate(windowStart),
      endLabel: formatShortDate(endStamp),
      maxTotal,
      mode: 'calendar',
    }
  }

  // Fallback when only curriculum day numbers exist without timestamps
  const set = new Set(uniqueDays)
  const horizon = Math.min(180, Math.max(7, uniqueDays[uniqueDays.length - 1]))
  const maxTotal = Math.max(1, uniqueDays.length)
  const points: ProgressPoint[] = []
  let running = 0
  for (let n = 0; n <= horizon; n++) {
    const added = n > 0 && set.has(n) ? 1 : 0
    running += added
    points.push({
      x: Number((padX + (n / horizon) * usableW).toFixed(1)),
      y: Number((padTop + usableH - (running / maxTotal) * usableH).toFixed(1)),
      label: `J${String(n).padStart(2, '0')}`,
      total: running,
      added,
    })
  }
  const path = points.map((pt, i) => `${i === 0 ? 'M' : 'L'}${pt.x} ${pt.y}`).join(' ')
  return {
    path,
    areaPath: `${path} L${points[points.length - 1].x} ${height} L${points[0].x} ${height} Z`,
    points,
    calendarStreak: 0,
    todayCount: 0,
    startLabel: 'J01',
    endLabel: `J${String(horizon).padStart(2, '0')}`,
    maxTotal,
    mode: 'curriculum',
  }
}
