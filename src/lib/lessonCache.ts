export type CachedChecklistItem = { position: number; label: string; required: boolean }
export type CachedVideoResource = { channel: 'g' | 'v'; title: string; videoId: string }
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
}

const databaseName = 'shift180-offline'
const storeName = 'lessons'

function openDatabase(): Promise<IDBDatabase> {
  return new Promise((resolve, reject) => {
    const request = indexedDB.open(databaseName, 1)
    request.onupgradeneeded = () => {
      const db = request.result
      if (!db.objectStoreNames.contains(storeName)) db.createObjectStore(storeName, { keyPath: 'day_number' })
    }
    request.onsuccess = () => resolve(request.result)
    request.onerror = () => reject(request.error)
  })
}

export async function getCachedLesson(dayNumber: number): Promise<CachedLesson | null> {
  try {
    const db = await openDatabase()
    return await new Promise((resolve, reject) => {
      const request = db.transaction(storeName, 'readonly').objectStore(storeName).get(dayNumber)
      request.onsuccess = () => resolve((request.result as CachedLesson | undefined) ?? null)
      request.onerror = () => reject(request.error)
    })
  } catch {
    return null
  }
}

export async function cacheLesson(lesson: CachedLesson): Promise<void> {
  try {
    const db = await openDatabase()
    await new Promise<void>((resolve, reject) => {
      const request = db.transaction(storeName, 'readwrite').objectStore(storeName).put(lesson)
      request.onsuccess = () => resolve()
      request.onerror = () => reject(request.error)
    })
  } catch {
    // IndexedDB can be unavailable in private browsing; the app still works online.
  }
}
