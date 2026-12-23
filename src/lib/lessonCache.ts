/**
 * lessonCache.ts — Cache des leçons (IndexedDB) + file d'attente de sync + quota
 *
 * Nouvelles fonctionnalités pour le multi-utilisateur :
 * - Store `sync_queue` : opérations en attente (progression, checklist, avatar, profil)
 *   avec timestamp, retry_count, statut et backoff exponentiel
 * - Suivi `accessed_at` sur chaque leçon pour l'éviction LRU
 * - Vérification du quota de stockage avant mise en cache
 * - Éviction LRU automatique quand le stockage est proche de la limite
 */

export type CachedChecklistItem = { position: number; label: string; required: boolean }
export type CachedVideoResource = { channel: 'g' | 'v' | 'yt' | string; channelLabel?: string; title: string; videoId: string }
export type CachedLesson = {
  id: string
  day_number: number
  title: string
  summary: string | null
  lesson_content: unknown
  video_url: string | null
  video_resources: CachedVideoResource[]
  code_language: string | null
  starter_code: string | null
  expected_output: string | null
  checklist: CachedChecklistItem[]
  accessed_at: number // timestamp de dernier accès (pour LRU)
}
export type CachedOptionalCourse = {
  id: string
  slug: string
  title: string
  subtitle: string | null
  description: string
  level: string
  estimated_minutes: number
  position: number
  published: boolean
  accessed_at: number
}
export type CachedOptionalChapter = {
  id: string
  course_id: string
  chapter_number: number
  slug: string
  title: string
  summary: string
  lesson_content: unknown
  video_resources: CachedVideoResource[]
  estimated_minutes: number
  published: boolean
  accessed_at: number
}

const databaseName = 'shift180-offline'
const lessonStoreName = 'lessons'
const syncQueueStoreName = 'sync_queue'
const optionalCourseStoreName = 'optional_courses'
const optionalChapterStoreName = 'optional_chapters'

// ── Seuils de quota ──
const QUOTA_WARNING_PCT = 80  // alerte à 80 %
const QUOTA_EVICT_PCT = 90    // éviction LRU à 90 %

// ── Types pour la file d'attente de sync ──
export type SyncQueueItem = {
  id?: number
  type: 'progress' | 'checklist' | 'avatar' | 'profile'
  payload: unknown
  created_at: string
  updated_at: string
  retry_count: number
  max_retries: number
  status: 'pending' | 'processing' | 'synced' | 'failed'
  error?: string
}

function openDatabase(): Promise<IDBDatabase> {
  return new Promise((resolve, reject) => {
    const request = indexedDB.open(databaseName, 3) // version 3 pour ajouter les cours facultatifs
    request.onupgradeneeded = () => {
      const db = request.result
      if (!db.objectStoreNames.contains(lessonStoreName)) {
        db.createObjectStore(lessonStoreName, { keyPath: 'day_number' })
      }
      if (!db.objectStoreNames.contains(syncQueueStoreName)) {
        const store = db.createObjectStore(syncQueueStoreName, { keyPath: 'id', autoIncrement: true })
        store.createIndex('status', 'status', { unique: false })
        store.createIndex('type', 'type', { unique: false })
        store.createIndex('created_at', 'created_at', { unique: false })
      }
      if (!db.objectStoreNames.contains(optionalCourseStoreName)) {
        db.createObjectStore(optionalCourseStoreName, { keyPath: 'id' })
      }
      if (!db.objectStoreNames.contains(optionalChapterStoreName)) {
        const store = db.createObjectStore(optionalChapterStoreName, { keyPath: 'id' })
        store.createIndex('course_id', 'course_id', { unique: false })
      }
    }
    request.onsuccess = () => resolve(request.result)
    request.onerror = () => reject(request.error)
  })
}

// ── Leçons ──
export async function getCachedLesson(dayNumber: number): Promise<CachedLesson | null> {
  try {
    const db = await openDatabase()
    return await new Promise((resolve, reject) => {
      const request = db.transaction(lessonStoreName, 'readonly').objectStore(lessonStoreName).get(dayNumber)
      request.onsuccess = () => {
        const result = request.result as CachedLesson | undefined
        // Mise à jour de accessed_at pour LRU (fire and forget)
        if (result) {
          result.accessed_at = Date.now()
          const tx = db.transaction(lessonStoreName, 'readwrite')
          tx.objectStore(lessonStoreName).put(result)
          tx.oncomplete = () => resolve(result)
          tx.onerror = () => resolve(result)
        } else {
          resolve(null)
        }
      }
      request.onerror = () => reject(request.error)
    })
  } catch {
    return null
  }
}

export async function cacheLesson(lesson: CachedLesson): Promise<void> {
  try {
    // Vérifier le quota avant écriture
    const quota = await checkAndEvictIfNeeded()
    if (quota && quota.percentage > QUOTA_EVICT_PCT) {
      // Même après éviction, si on dépasse encore, on ne met pas en cache
      return
    }

    const db = await openDatabase()
    await new Promise<void>((resolve, reject) => {
      const request = db.transaction(lessonStoreName, 'readwrite').objectStore(lessonStoreName).put({
        ...lesson,
        accessed_at: Date.now(),
      })
      request.onsuccess = () => resolve()
      request.onerror = () => reject(request.error)
    })
  } catch {
    // IndexedDB peut être indisponible (navigation privée) ; l'app fonctionne en ligne.
  }
}

/**
 * Liste tous les numéros de jours mis en cache dans IndexedDB.
 */
export async function listCachedLessonDays(): Promise<number[]> {
  try {
    const db = await openDatabase()
    return await new Promise<number[]>((resolve, reject) => {
      const request = db.transaction(lessonStoreName, 'readonly').objectStore(lessonStoreName).getAllKeys()
      request.onsuccess = () => resolve((request.result as number[]).sort((a, b) => a - b))
      request.onerror = () => reject(request.error)
    })
  } catch {
    return []
  }
}

/**
 * Retire une leçon du cache IndexedDB (supprime le téléchargement hors-ligne).
 */
export async function removeCachedLesson(dayNumber: number): Promise<void> {
  try {
    const db = await openDatabase()
    await new Promise<void>((resolve, reject) => {
      const request = db.transaction(lessonStoreName, 'readwrite').objectStore(lessonStoreName).delete(dayNumber)
      request.onsuccess = () => resolve()
      request.onerror = () => reject(request.error)
    })
  } catch {
    // Ignorer les erreurs de suppression
  }
}

/**
 * Vide entièrement le cache des leçons hors-ligne.
 */
export async function clearAllCachedLessons(): Promise<number> {
  try {
    const days = await listCachedLessonDays()
    const db = await openDatabase()
    const tx = db.transaction(lessonStoreName, 'readwrite')
    const store = tx.objectStore(lessonStoreName)
    for (const day of days) {
      store.delete(day)
    }
    await new Promise<void>((resolve, reject) => {
      tx.oncomplete = () => resolve()
      tx.onerror = () => reject(tx.error)
    })
    return days.length
  } catch {
    return 0
  }
}

/**
 * Vérifie le quota de stockage et effectue une éviction LRU si nécessaire.
 * Retourne les infos de quota ou null si indisponible.
 */
export async function checkAndEvictIfNeeded(): Promise<{ usage: number; quota: number; percentage: number } | null> {
  if (!navigator.storage || !navigator.storage.estimate) return null
  try {
    const estimate = await navigator.storage.estimate()
    const usage = estimate.usage ?? 0
    const quota = estimate.quota ?? 0
    const percentage = quota > 0 ? (usage / quota) * 100 : 0

    if (percentage > QUOTA_EVICT_PCT) {
      await evictLRULessons(0.2) // évacuer 20 % des leçons les plus anciennes
    } else if (percentage > QUOTA_WARNING_PCT) {
      await evictLRULessons(0.1) // évacuer 10 %
    }

    return { usage, quota, percentage }
  } catch {
    return null
  }
}

/**
 * Éviction LRU : supprime les `ratio` leçons les moins récemment consultées.
 */
async function evictLRULessons(ratio: number): Promise<void> {
  try {
    const db = await openDatabase()
    const allLessons = await new Promise<CachedLesson[]>((resolve, reject) => {
      const request = db.transaction(lessonStoreName, 'readonly').objectStore(lessonStoreName).getAll()
      request.onsuccess = () => resolve(request.result as CachedLesson[])
      request.onerror = () => reject(request.error)
    })

    if (allLessons.length === 0) return

    // Trier par accessed_at croissant (les plus anciens d'abord)
    allLessons.sort((a, b) => (a.accessed_at || 0) - (b.accessed_at || 0))
    const toEvict = Math.ceil(allLessons.length * ratio)

    const tx = db.transaction(lessonStoreName, 'readwrite')
    const store = tx.objectStore(lessonStoreName)
    for (let i = 0; i < toEvict; i++) {
      store.delete(allLessons[i].day_number)
    }
  } catch {
    // Ignorer les erreurs d'éviction
  }
}

// ── Cours facultatifs ──
export async function getCachedOptionalCourse(courseId: string): Promise<CachedOptionalCourse | null> {
  try {
    const db = await openDatabase()
    return await new Promise((resolve, reject) => {
      const request = db.transaction(optionalCourseStoreName, 'readonly').objectStore(optionalCourseStoreName).get(courseId)
      request.onsuccess = () => resolve((request.result as CachedOptionalCourse | undefined) ?? null)
      request.onerror = () => reject(request.error)
    })
  } catch {
    return null
  }
}

export async function cacheOptionalCourse(course: Omit<CachedOptionalCourse, 'accessed_at'>): Promise<void> {
  try {
    const db = await openDatabase()
    await new Promise<void>((resolve, reject) => {
      const request = db.transaction(optionalCourseStoreName, 'readwrite').objectStore(optionalCourseStoreName).put({
        ...course,
        accessed_at: Date.now(),
      })
      request.onsuccess = () => resolve()
      request.onerror = () => reject(request.error)
    })
  } catch {
    // IndexedDB indisponible : l'application continue en ligne.
  }
}

export async function getCachedOptionalChapter(chapterId: string): Promise<CachedOptionalChapter | null> {
  try {
    const db = await openDatabase()
    return await new Promise((resolve, reject) => {
      const request = db.transaction(optionalChapterStoreName, 'readonly').objectStore(optionalChapterStoreName).get(chapterId)
      request.onsuccess = () => {
        const result = request.result as CachedOptionalChapter | undefined
        if (result) {
          result.accessed_at = Date.now()
          const tx = db.transaction(optionalChapterStoreName, 'readwrite')
          tx.objectStore(optionalChapterStoreName).put(result)
          tx.oncomplete = () => resolve(result)
          tx.onerror = () => resolve(result)
        } else {
          resolve(null)
        }
      }
      request.onerror = () => reject(request.error)
    })
  } catch {
    return null
  }
}

export async function listCachedOptionalChapters(courseId: string): Promise<CachedOptionalChapter[]> {
  try {
    const db = await openDatabase()
    return await new Promise<CachedOptionalChapter[]>((resolve, reject) => {
      const request = db.transaction(optionalChapterStoreName, 'readonly').objectStore(optionalChapterStoreName).index('course_id').getAll(courseId)
      request.onsuccess = () => resolve(request.result as CachedOptionalChapter[])
      request.onerror = () => reject(request.error)
    })
  } catch {
    return []
  }
}

export async function cacheOptionalChapter(chapter: Omit<CachedOptionalChapter, 'accessed_at'>): Promise<void> {
  try {
    const db = await openDatabase()
    await new Promise<void>((resolve, reject) => {
      const request = db.transaction(optionalChapterStoreName, 'readwrite').objectStore(optionalChapterStoreName).put({
        ...chapter,
        accessed_at: Date.now(),
      })
      request.onsuccess = () => resolve()
      request.onerror = () => reject(request.error)
    })
  } catch {
    // IndexedDB indisponible : l'application continue en ligne.
  }
}

// ── File d'attente de sync ──
export async function enqueueSync(item: Omit<SyncQueueItem, 'id' | 'created_at' | 'updated_at' | 'retry_count' | 'status'>): Promise<void> {
  try {
    const db = await openDatabase()
    const now = new Date().toISOString()
    await new Promise<void>((resolve, reject) => {
      const request = db.transaction(syncQueueStoreName, 'readwrite').objectStore(syncQueueStoreName).add({
        ...item,
        created_at: now,
        updated_at: now,
        retry_count: 0,
        status: 'pending',
      })
      request.onsuccess = () => resolve()
      request.onerror = () => reject(request.error)
    })
  } catch {
    // IndexedDB indisponible ; la sync sera retentée plus tard via le fallback localStorage
  }
}

export async function getPendingSync(): Promise<SyncQueueItem[]> {
  try {
    const db = await openDatabase()
    return await new Promise((resolve, reject) => {
      const tx = db.transaction(syncQueueStoreName, 'readonly')
      const store = tx.objectStore(syncQueueStoreName)
      const index = store.index('status')
      const request = index.getAll(IDBKeyRange.only('pending'))
      request.onsuccess = () => resolve(request.result as SyncQueueItem[])
      request.onerror = () => reject(request.error)
    })
  } catch {
    return []
  }
}

export async function markSyncStatus(id: number, status: 'synced' | 'failed' | 'processing', error?: string): Promise<void> {
  try {
    const db = await openDatabase()
    await new Promise<void>((resolve, reject) => {
      const tx = db.transaction(syncQueueStoreName, 'readwrite')
      const store = tx.objectStore(syncQueueStoreName)
      const getRequest = store.get(id)
      getRequest.onsuccess = () => {
        const item = getRequest.result as SyncQueueItem | undefined
        if (!item) { resolve(); return }
        item.status = status
        item.updated_at = new Date().toISOString()
        if (error) item.error = error
        if (status === 'failed') item.retry_count = (item.retry_count || 0) + 1
        if (status === 'processing') item.retry_count = (item.retry_count || 0) + 1
        const putRequest = store.put(item)
        putRequest.onsuccess = () => resolve()
        putRequest.onerror = () => reject(putRequest.error)
      }
      getRequest.onerror = () => reject(getRequest.error)
    })
  } catch {
    // Ignorer
  }
}

export async function getFailedSyncCount(): Promise<number> {
  try {
    const db = await openDatabase()
    return await new Promise((resolve, reject) => {
      const tx = db.transaction(syncQueueStoreName, 'readonly')
      const store = tx.objectStore(syncQueueStoreName)
      const index = store.index('status')
      const request = index.getAll(IDBKeyRange.only('failed'))
      request.onsuccess = () => resolve((request.result as SyncQueueItem[]).filter(i => (i.retry_count || 0) < (i.max_retries || 5)).length)
      request.onerror = () => reject(request.error)
    })
  } catch {
    return 0
  }
}
