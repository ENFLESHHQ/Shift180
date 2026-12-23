import { useState } from 'react'
import { ArrowRight, ExternalLink } from '../lib/icons'
import { normalizeLessonVideos, videoChannelLabel } from '../lib/lessonVideos'
import type { LessonVideo } from '../lib/lessonVideos'

type LessonVideoPlayerProps = {
  videos: LessonVideo[]
  small?: string
  title?: string
  className?: string
}

export default function LessonVideoPlayer({
  videos,
  small = 'Vidéos complémentaires',
  title = 'Aller plus loin en vidéo',
  className = '',
}: LessonVideoPlayerProps) {
  const validVideos = normalizeLessonVideos(videos)
  const [selectedVideoId, setSelectedVideoId] = useState<string | null>(null)
  if (!validVideos.length) return null

  const activeVideo = validVideos.find(video => video.videoId === selectedVideoId) ?? validVideos[0]

  return (
    <section className={'lesson-videos ' + className} aria-labelledby="lesson-videos-title">
      <div className="lesson-videos-head">
        <div>
          <small>{small}</small>
          <h3 id="lesson-videos-title">{title}</h3>
        </div>
        <span className="lesson-videos-count">
          {String(validVideos.length).padStart(2, '0')} vidéo{validVideos.length > 1 ? 's' : ''}
        </span>
      </div>
      <div className="lesson-video-selected">
        <div className="lesson-video-frame">
          <iframe
            key={activeVideo.videoId}
            src={'https://www.youtube-nocookie.com/embed/' + activeVideo.videoId}
            title={activeVideo.title}
            loading="lazy"
            allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
            allowFullScreen
          />
        </div>
        <div className="lesson-video-meta">
          <div>
            <small>{videoChannelLabel(activeVideo)}</small>
            <p><strong>{activeVideo.title}</strong></p>
          </div>
          <a
            className="youtube-button"
            href={'https://www.youtube.com/watch?v=' + activeVideo.videoId}
            target="_blank"
            rel="noreferrer"
          >
            <ExternalLink size={16} />
            <span>Ouvrir sur YouTube</span>
          </a>
        </div>
      </div>
      {validVideos.length > 1 && (
        <div className="lesson-video-chips">
          {validVideos.map((video, index) => (
            <button
              type="button"
              key={video.videoId}
              className={'lesson-video-chip ' + (activeVideo.videoId === video.videoId ? 'selected' : '')}
              aria-pressed={activeVideo.videoId === video.videoId}
              onClick={() => setSelectedVideoId(video.videoId)}
            >
              <span className="lesson-video-index">{String(index + 1).padStart(2, '0')}</span>
              <span className="lesson-video-copy">
                <small>{videoChannelLabel(video)}</small>
                <strong>{video.title}</strong>
              </span>
              <ArrowRight size={16} />
            </button>
          ))}
        </div>
      )}
    </section>
  )
}
