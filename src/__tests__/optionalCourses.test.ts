import { describe, expect, it } from 'vitest'
import {
  countOptionalCompleted,
  formatOptionalDuration,
  getChapterNeighbors,
  getOptionalLessonChecklist,
  getOptionalLessonGlossary,
  getOptionalLessonHtml,
  mergeOptionalProgress,
  sortOptionalChapters,
} from '../lib/optionalCourses'
import { normalizeLessonVideos, videoChannelLabel } from '../lib/lessonVideos'

describe('cours facultatifs — vidéos', () => {
  it('valide, nettoie et déduplique les vidéos', () => {
    const videos = normalizeLessonVideos(
      [
        { channel: 'yt', channelLabel: 'codeur-pro', title: '  Une vidéo  ', videoId: '85XUJXHbjBo' },
        { channel: 'yt', title: 'Doublon', videoId: '85XUJXHbjBo' },
        { channel: 'g', title: 'Trop court', videoId: 'abc' },
        { channel: 'v', title: 'Caractère interdit', videoId: 'abc$defghij' },
      ],
    )
    expect(videos).toEqual([
      { channel: 'yt', channelLabel: 'codeur-pro', title: 'Une vidéo', videoId: '85XUJXHbjBo' },
    ])
    expect(videoChannelLabel(videos[0])).toBe('codeur-pro')
  })

  it('conserve les libellés historiques Grafikart et Graven', () => {
    expect(videoChannelLabel({ channel: 'g', title: 'x', videoId: 'abcdefghijk' })).toBe('GRAFIKART.FR')
    expect(videoChannelLabel({ channel: 'v', title: 'x', videoId: 'abcdefghijk' })).toBe('GRAVEN — DÉVELOPPEMENT')
    expect(videoChannelLabel({ channel: 'yt', title: 'x', videoId: 'abcdefghijk' })).toBe('YOUTUBE')
  })
})

describe('cours facultatifs — contenu', () => {
  const content = {
    html: '<h3>Test</h3><p>Contenu</p>',
    glossary: [{ term: 'Cache', definition: 'Mémoire rapide.' }],
    checklist: [
      { position: 2, label: 'Deuxième point', required: true },
      { position: 1, label: 'Premier point', required: true },
      { position: 3, label: '', required: true },
    ],
  }

  it('lit le HTML, le glossaire et la checklist triée', () => {
    expect(getOptionalLessonHtml(content)).toBe('<h3>Test</h3><p>Contenu</p>')
    expect(getOptionalLessonGlossary(content)).toEqual([{ term: 'Cache', definition: 'Mémoire rapide.' }])
    expect(getOptionalLessonChecklist(content).map(item => item.position)).toEqual([1, 2])
    expect(getOptionalLessonChecklist(content)[0].label).toBe('Premier point')
  })

  it('tolère un contenu absent ou mal formé', () => {
    expect(getOptionalLessonHtml(null)).toBeNull()
    expect(getOptionalLessonGlossary({ glossary: 'non' })).toEqual([])
    expect(getOptionalLessonChecklist({ checklist: [null, { label: '  ' }] })).toEqual([])
  })
})

describe('cours facultatifs — progression', () => {
  const chapters = sortOptionalChapters([
    { id: 'c', chapter_number: 3 },
    { id: 'a', chapter_number: 1 },
    { id: 'b', chapter_number: 2 },
  ])

  it('trie les chapitres et calcule les voisins', () => {
    expect(chapters.map(chapter => chapter.id)).toEqual(['a', 'b', 'c'])
    expect(getChapterNeighbors(chapters as never, 'b')).toEqual({
      previous: { id: 'a', chapter_number: 1 },
      next: { id: 'c', chapter_number: 3 },
    })
    expect(getChapterNeighbors(chapters as never, 'inconnu')).toEqual({ previous: null, next: null })
  })

  it('compte les chapitres lus et fusionne les identifiants', () => {
    expect(countOptionalCompleted(chapters as never, new Set(['a', 'c', 'x']))).toBe(2)
    expect(mergeOptionalProgress(['a', 'b'], ['b', 'c'], [''])).toEqual(['a', 'b', 'c'])
  })

  it('formate les durées', () => {
    expect(formatOptionalDuration(16)).toBe('16 min')
    expect(formatOptionalDuration(60)).toBe('1 h')
    expect(formatOptionalDuration(195)).toBe('3 h 15')
    expect(formatOptionalDuration(0)).toBe('—')
  })
})
