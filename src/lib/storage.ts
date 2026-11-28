/**
 * storage.ts — Stockage isolé par utilisateur / appareil
 *
 * Toutes les clés localStorage / sessionStorage sont préfixées avec un scope
 * (ID utilisateur Supabase quand connecté, ou device ID généré en offline).
 * Cela évite le mélange de données quand plusieurs personnes utilisent le même
 * appareil ou navigateur.
 */

// ── Clé non-scopée pour stocker le device ID (mode offline uniquement) ──
const DEVICE_ID_KEY = 'shift180:device-id'

// ── Génère ou récupère un device ID stable pour l'offline ──
function getDeviceId(): string {
  if (typeof localStorage === 'undefined') return 'offline-default'
  let id = localStorage.getItem(DEVICE_ID_KEY)
  if (!id) {
    id = 'dev-' + crypto.randomUUID()
    try { localStorage.setItem(DEVICE_ID_KEY, id) } catch { /* ignore */ }
  }
  return id
}

// ── Détermine le scope actuel : user.id (compte) ou device ID (offline) ──
// Cette fonction doit être appelée après chaque changement d'état d'authentification.
export function getUserScope(userId: string | null | undefined): string {
  if (userId) return 'user:' + userId
  return 'device:' + getDeviceId()
}

// ── Génère une clé scopée ──
export function scopeKey(suffix: string, userId: string | null | undefined): string {
  return 'shift180:' + getUserScope(userId) + ':' + suffix
}

// ── localStorage wrappers scopés ──
export function localGet(key: string, userId: string | null | undefined): string | null {
  try { return localStorage.getItem(scopeKey(key, userId)) } catch { return null }
}

export function localSet(key: string, value: string, userId: string | null | undefined): void {
  try { localStorage.setItem(scopeKey(key, userId), value) } catch { /* ignore */ }
}

export function localRemove(key: string, userId: string | null | undefined): void {
  try { localStorage.removeItem(scopeKey(key, userId)) } catch { /* ignore */ }
}

// ── sessionStorage wrappers scopés ──
export function sessionGet(key: string, userId: string | null | undefined): string | null {
  try { return sessionStorage.getItem(scopeKey(key, userId)) } catch { return null }
}

export function sessionSet(key: string, value: string, userId: string | null | undefined): void {
  try { sessionStorage.setItem(scopeKey(key, userId), value) } catch { /* ignore */ }
}

export function sessionRemove(key: string, userId: string | null | undefined): void {
  try { sessionStorage.removeItem(scopeKey(key, userId)) } catch { /* ignore */ }
}

// ── Migration : si on passe d'offline à compte, on peut choisir de garder
// ou non les données offline. Ici on ne fusionne pas automatiquement pour
// éviter d'écraser des données serveur par des données locales obsolètes. ──
export function hasOfflineData(): boolean {
  try {
    const keys = Object.keys(localStorage)
    return keys.some(k => k.startsWith('shift180:') && !k.startsWith('shift180:user:') && !k.startsWith('shift180:device:'))
  } catch {
    return false
  }
}

// ── Monitoring du quota de stockage ──
export async function getStorageQuota(): Promise<{ usage: number; quota: number; percentage: number } | null> {
  if (!navigator.storage || !navigator.storage.estimate) return null
  try {
    const estimate = await navigator.storage.estimate()
    const usage = estimate.usage ?? 0
    const quota = estimate.quota ?? 0
    const percentage = quota > 0 ? (usage / quota) * 100 : 0
    return { usage, quota, percentage }
  } catch {
    return null
  }
}
