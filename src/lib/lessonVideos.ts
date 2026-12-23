export type LessonVideo = {
  channel: 'g' | 'v' | 'yt' | string
  channelLabel?: string
  title: string
  videoId: string
}

export function isValidVideoId(value: unknown): value is string {
  return typeof value === 'string' && /^[A-Za-z0-9_-]{11}$/.test(value)
}

export function normalizeLessonVideos(...sources: unknown[]): LessonVideo[] {
  const videos: LessonVideo[] = []
  for (const source of sources) {
    if (!Array.isArray(source)) continue
    for (const entry of source) {
      if (!entry || typeof entry !== 'object') continue
      const raw = entry as { channel?: unknown; channelLabel?: unknown; title?: unknown; videoId?: unknown }
      if (!isValidVideoId(raw.videoId)) continue
      const video: LessonVideo = {
        channel: typeof raw.channel === 'string' ? raw.channel : 'yt',
        title: typeof raw.title === 'string' && raw.title.trim() ? raw.title.trim() : 'Vidéo explicative',
        videoId: raw.videoId,
      }
      if (typeof raw.channelLabel === 'string' && raw.channelLabel.trim()) video.channelLabel = raw.channelLabel.trim()
      if (!videos.some(item => item.videoId === video.videoId)) videos.push(video)
    }
  }
  return videos
}

export function videoChannelLabel(video: LessonVideo): string {
  if (video.channelLabel) return video.channelLabel
  if (video.channel === 'g') return 'GRAFIKART.FR'
  if (video.channel === 'v') return 'GRAVEN — DÉVELOPPEMENT'
  return 'YOUTUBE'
}
