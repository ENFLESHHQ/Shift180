import { createElement, useEffect, useRef, useState } from 'react'
import type { ChangeEvent, FormEvent, ReactNode } from 'react'
import { ArrowRight, BookOpen, CalendarIcon, Check, ChevronLeft, Design, Download, FileIcon, Globe, GridIcon, Home, Info, Layers, Notes, School, Settings, TrendingUp, UserRound, LogOut, Github, ExternalLink, Sun, Moon, Play, LockKeyhole, Maximize2, Minimize2, Monitor, Download as DownloadIcon } from './lib/icons'
import type { User } from '@supabase/supabase-js'
import { supabase, publicContentClient, supabaseConfigured } from './lib/supabase'
import { cacheLesson, getCachedLesson, enqueueSync, getPendingSync, markSyncStatus, getFailedSyncCount, checkAndEvictIfNeeded, listCachedLessonDays, removeCachedLesson, clearAllCachedLessons } from './lib/lessonCache'
import type { CachedLesson } from './lib/lessonCache'
import { localGet, localSet, localRemove, sessionGet, sessionSet, sessionRemove, getUserScope } from './lib/storage'
import { buildProgressGraph, localDateStamp } from './lib/progressGraph'
import lessonVideoCatalog from './lib/lessonVideos.json'

function getAppScrollTop(): number {
  const shell = document.querySelector<HTMLElement>('.shell')
  return shell ? shell.scrollTop : window.scrollY
}

function scrollAppTo(top: number): void {
  const shell = document.querySelector<HTMLElement>('.shell')
  if (shell) shell.scrollTop = top
  else window.scrollTo(0, top)
}

type View = 'landing' | 'home' | 'lesson' | 'progress' | 'settings' | 'profile' | 'auth' | 'credits' | 'report' | 'downloads'
type AuthMode = 'login' | 'signup'
type GlossaryTerm = { term: string; definition: string }
type LessonBlock = { type?: string; text?: string; terms?: GlossaryTerm[]; items?: string[]; term?: string; definition?: string }
type LessonVideo = { channel: 'g' | 'v'; title: string; videoId: string }
type InstallPromptEvent = Event & { prompt: () => Promise<void>; userChoice: Promise<{ outcome: 'accepted' | 'dismissed' }> }
declare global {
  interface Window { __shift180InstallPrompt?: InstallPromptEvent | null }
}
const monthDescriptions = [
  'Découvrir le web, HTML, CSS, le responsive et les bases de Git.',
  'Approfondir JavaScript : fonctions, données, asynchrone et DOM.',
  'Construire des interfaces React et des projets frontend.',
  'Créer des serveurs, routes et API avec Node.js et Express.',
  'Structurer les données et relier les applications full stack.',
  'Sécuriser, déployer tes projets et préparer ton entrée dans le métier.'
]
function getLessonHtml(content: unknown): string | null { return content && typeof content === 'object' && 'html' in content && typeof (content as { html?: unknown }).html === 'string' ? (content as { html: string }).html : null }
function getLessonGlossary(content: unknown): GlossaryTerm[] { return content && typeof content === 'object' && 'glossary' in content && Array.isArray((content as { glossary?: unknown }).glossary) ? (content as { glossary: GlossaryTerm[] }).glossary : [] }
const safeLessonTags = new Set('div p h1 h2 h3 h4 h5 h6 small strong b em i u s sup br hr ul ol li table thead tbody tfoot tr th td pre code blockquote figure figcaption details summary a svg rect circle ellipse line polyline polygon path text tspan g article aside main nav header footer section form label button input textarea select option audio source img carte magnet title'.split(' '))
const safeLessonAttrs = new Set('class id role aria-label aria-hidden viewBox xmlns width height fill stroke stroke-width stroke-linecap stroke-linejoin stroke-dasharray marker-end opacity transform x y x1 y1 x2 y2 cx cy r rx ry d points text-anchor font-size font-weight colspan rowspan scope align alt src type name value placeholder rows cols min max step checked disabled controls selected loading title data-tab for'.split(' '))
function renderSafeLessonHtml(html: string, terms: GlossaryTerm[], open: (term: GlossaryTerm) => void): ReactNode {
  const parsed = new DOMParser().parseFromString(html, 'text/html')
  const renderNode = (node: Node, key: string, allowGlossary = true): ReactNode => {
    if (node.nodeType === Node.TEXT_NODE) {
      const text = node.textContent || ''
      const parentTag = node.parentElement?.tagName.toLowerCase()
      if (!text.trim() && ['table', 'thead', 'tbody', 'tfoot', 'tr'].includes(parentTag || '')) return null
      return allowGlossary && terms.length ? renderGlossaryText(text, terms, open) : text
    }
    if (node.nodeType !== Node.ELEMENT_NODE) return null
    const el = node as Element, tag = el.tagName.toLowerCase()
    if (tag === 'script' || tag === 'style') return el.parentElement && (el.parentElement.tagName.toLowerCase() === 'pre' || el.parentElement.tagName.toLowerCase() === 'code') ? el.outerHTML : createElement('pre', { key, className: 'lesson-source' }, createElement('code', null, el.outerHTML))
    const skipGlossary = !allowGlossary || ['a', 'button', 'code', 'pre', 'textarea', 'svg', 'script', 'style'].includes(tag)
    const children = Array.from(el.childNodes).map((child, i) => renderNode(child, key + '-' + i, !skipGlossary))
    if (!safeLessonTags.has(tag)) return children
    const renderTag = tag === 'form' || tag === 'carte' || tag === 'magnet' ? 'div' : tag === 'lineargradient' ? 'linearGradient' : tag === 'clippath' ? 'clipPath' : tag
    const props: Record<string, unknown> = { key }
    if (tag === 'button') props.type = 'button'
    if (tag === 'input') props.disabled = true
    if (tag === 'form') props.role = 'group'
    for (const attr of Array.from(el.attributes)) {
      const name = attr.name.toLowerCase(), value = attr.value
      if (name.startsWith('on') || name === 'style') continue
      if (name === 'href') { if (/^(https?:|mailto:|#)/i.test(value)) { props.href = value; props.target = '_blank'; props.rel = 'noreferrer noopener' }; continue }
      if (name === 'src') { if (/^(https?:|data:image\/(png|jpeg|gif|webp|svg\+xml);)/i.test(value)) props.src = value; continue }
      if (name === 'checked' || name === 'controls' || name === 'selected' || name === 'disabled') { if (tag === 'input' || tag === 'audio' || tag === 'option') props[name] = true; continue }
      if (!safeLessonAttrs.has(name)) continue
      const propName = name === 'class' ? 'className' : name === 'for' ? 'htmlFor' : name === 'stroke-width' ? 'strokeWidth' : name === 'stroke-linecap' ? 'strokeLinecap' : name === 'stroke-linejoin' ? 'strokeLinejoin' : name === 'text-anchor' ? 'textAnchor' : name === 'font-size' ? 'fontSize' : name === 'font-weight' ? 'fontWeight' : name === 'colspan' ? 'colSpan' : name === 'rowspan' ? 'rowSpan' : name
      props[propName] = value
    }
    if (tag === 'td') {
      const row = el.parentElement
      const table = el.closest('table')
      const headerRow = table?.querySelector('tr')
      const cellIndex = row ? Array.from(row.children).indexOf(el) : -1
      const label = headerRow?.children[cellIndex]?.textContent?.trim()
      if (label) props['data-label'] = label
    }
    return createElement(renderTag, props as any, ...children)
  }
  return Array.from(parsed.body.childNodes).map((node, i) => renderNode(node, String(i)))
}
const completionDatesKey = 'completed-at'
function readCompletionDates(userId: string | null): Record<string, string> { try { return JSON.parse(localGet(completionDatesKey, userId) || '{}') as Record<string, string> } catch { return {} } }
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
function getLessonBlocks(content: unknown): LessonBlock[] {
  if (Array.isArray(content)) return content as LessonBlock[]
  if (content && typeof content === 'object' && 'blocks' in content) {
    const blocks = (content as { blocks?: unknown }).blocks
    if (Array.isArray(blocks)) return blocks as LessonBlock[]
  }
  return []
}
function renderGlossaryText(text: string, terms: GlossaryTerm[], open: (term: GlossaryTerm) => void): ReactNode {
  if (!terms.length) return text
  // Sort terms by length (longest first) so longer terms match first (e.g., "HTML5" before "HTML")
  const sortedTerms = [...terms].sort((a, b) => b.term.length - a.term.length)
  const pattern = new RegExp('(?<![\\p{L}\\p{N}_])(' + sortedTerms.map(term => term.term.split(' ').join('\\s+')).join('|') + ')(?![\\p{L}\\p{N}_])', 'giu')
  return text.split(pattern).map((part, index) => {
    const found = terms.find(term => term.term.toLowerCase() === part.toLowerCase())
    return found ? <button type="button" key={index} className="glossary-word" onClick={() => open(found)}>{part}</button> : part
  })
}
function renderInlineMarkup(text: string, keyPrefix = ''): ReactNode[] {
  const normalized = text.replace(/`([^`]+)`/g, '<code>$1</code>')
  const pieces = normalized.split(/(<(?:code|kbd|b|strong|em|i)>[^<]*<\/(?:code|kbd|b|strong|em|i)>)/gi)
  return pieces.map((piece, index) => {
    const match = /^<(code|kbd|b|strong|em|i)>([\s\S]*?)<\/\1>$/i.exec(piece)
    if (!match) return piece
    const key = `${keyPrefix}-${index}`
    switch (match[1].toLowerCase()) {
      case 'code':
      case 'kbd': return createElement('code', { key }, match[2])
      case 'b':
      case 'strong': return createElement('strong', { key }, match[2])
      case 'em':
      case 'i': return createElement('em', { key }, match[2])
      default: return piece
    }
  })
}
const progressKey = 'completed'
const modeKey = 'mode'
const pendingKey = 'pending'
const checklistPendingKey = 'checklist-pending'
function readChecklistPending(userId: string | null): Record<string, Record<number, boolean>> { try { return JSON.parse(localGet(checklistPendingKey, userId) || '{}') as Record<string, Record<number, boolean>> } catch { return {} } }
function readChecklistState(userId: string | null, dayNumber: number): Record<number, boolean> { try { return JSON.parse(localGet('checklist:' + dayNumber, userId) || '{}') as Record<number, boolean> } catch { return {} } }
function readPending(userId: string | null): Record<string, boolean> { try { return JSON.parse(localGet(pendingKey, userId) || '{}') as Record<string, boolean> } catch { return {} } }
function readProgress(userId: string | null): number[] { try { return JSON.parse(localGet(progressKey, userId) || '[]') as number[] } catch { return [] } }
function readMode(userId: string | null): 'offline' | 'account' { return localGet(modeKey, userId) === 'account' ? 'account' : 'offline' }

function localizedAuthError(error: { message?: string; code?: string } | null | undefined, language: 'fr' | 'en'): string {
  const raw = (error?.message || '').toLowerCase()
  const code = (error?.code || '').toLowerCase()
  const fr = language === 'fr'
  if (raw.includes('manual linking is disabled') || code.includes('manual_linking')) return fr
    ? 'La liaison manuelle des comptes est désactivée dans Supabase. Active-la dans Auth > Settings > User Identity Linking, puis réessaie.'
    : 'Manual account linking is disabled in Supabase. Enable it in Auth > Settings > User Identity Linking, then try again.'
  if (raw.includes('email rate limit') || raw.includes('rate limit') || code.includes('rate_limit')) return fr
    ? 'Le service e-mail de test de Supabase est limité à 2 messages par heure pour tout le projet. Pour les inscriptions publiques, Enflesh doit configurer un serveur SMTP personnalisé. Réessaie plus tard ou utilise Google/GitHub.'
    : 'Supabase’s built-in test email service is limited to 2 messages per hour for the whole project. Public sign-ups require a custom SMTP provider. Try later or use Google/GitHub.'
  if (raw.includes('invalid email') || raw.includes('email address') && raw.includes('invalid') || code.includes('email_invalid')) return fr
    ? 'Cette adresse e-mail semble incorrecte. Vérifie-la, corrige-la dans le champ, puis réessaie.'
    : 'This email address looks invalid. Check it, edit the field, and try again.'
  if (raw.includes('invalid login credentials') || code.includes('invalid_credentials')) return fr
    ? 'Adresse e-mail ou mot de passe incorrect. Vérifie les deux champs et réessaie.'
    : 'Email or password is incorrect. Check both fields and try again.'
  if (raw.includes('email not confirmed') || code.includes('email_not_confirmed')) return fr
    ? 'Ton adresse e-mail n’a pas encore été confirmée. Consulte ta boîte de réception puis réessaie.'
    : 'Your email address has not been confirmed yet. Check your inbox, then try again.'
  if (raw.includes('already registered') || raw.includes('user already exists') || code.includes('user_already_exists')) return fr
    ? 'Cette adresse possède déjà un compte. Connecte-toi ou utilise une autre adresse.'
    : 'An account already exists with this email. Sign in or use another address.'
  if (raw.includes('password') && (raw.includes('weak') || raw.includes('short') || raw.includes('least'))) return fr
    ? 'Le mot de passe est trop court ou trop faible. Choisis un mot de passe plus solide puis réessaie.'
    : 'The password is too short or weak. Choose a stronger password and try again.'
  if (raw.includes('provider') && (raw.includes('disabled') || raw.includes('not enabled'))) return fr
    ? 'Ce mode de connexion n’est pas encore activé dans Supabase. Réessaie plus tard ou utilise l’e-mail.'
    : 'This sign-in provider is not enabled in Supabase yet. Try again later or use email.'
  if (raw.includes('identity') && raw.includes('already')) return fr
    ? 'Ce compte Google ou GitHub est déjà associé à un autre compte Shift180.'
    : 'This Google or GitHub identity is already linked to another Shift180 account.'
  if (raw.includes('network') || raw.includes('fetch')) return fr
    ? 'Connexion impossible au service. Vérifie ta connexion Internet puis réessaie.'
    : 'Could not reach the service. Check your internet connection and try again.'
  return fr
    ? 'Une erreur est survenue. Vérifie les informations saisies puis réessaie.'
    : 'Something went wrong. Check the information you entered and try again.'
}
function isValidEmail(value: string): boolean {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value.trim())
}
function formatBytes(bytes: number): string {
  if (!Number.isFinite(bytes) || bytes <= 0) return '0 Ko'
  if (bytes < 1024 * 1024) return Math.max(1, Math.round(bytes / 1024)) + ' Ko'
  if (bytes < 1024 * 1024 * 1024) return (bytes / (1024 * 1024)).toFixed(1).replace('.', ',') + ' Mo'
  return (bytes / (1024 * 1024 * 1024)).toFixed(1).replace('.', ',') + ' Go'
}

export default function App() {
  const [view, setView] = useState<View>(() => { const saved = localGet('last-view', null) || sessionGet('view', null); return saved && ['landing','home','lesson','progress','settings','profile','auth','credits','report','downloads'].includes(saved) ? saved as View : 'landing' })
  const popNavigation = useRef(false)
  const lastNavigation = useRef<string | null>(null)
  const [creditsFrom, setCreditsFrom] = useState<View>(() => {
    const saved = localGet('credits-from', null)
    return saved && ['landing','home','lesson','progress','settings','profile','auth','report','downloads'].includes(saved) ? saved as View : 'landing'
  })
  const [reportFrom, setReportFrom] = useState<View>(() => {
    const saved = localGet('report-from', null)
    return saved && ['landing','home','lesson','progress','settings','profile','auth','credits','downloads'].includes(saved) ? saved as View : 'settings'
  })
  const [downloadsFrom, setDownloadsFrom] = useState<View>(() => {
    const saved = localGet('downloads-from', null)
    return saved && ['landing','home','lesson','progress','settings','profile','auth','credits','report'].includes(saved) ? saved as View : 'home'
  })
  const [authFrom, setAuthFrom] = useState<View>('landing')
  const [reportName, setReportName] = useState('')
  const [reportEmail, setReportEmail] = useState('')
  const [reportText, setReportText] = useState('')
  const [reportImage, setReportImage] = useState<File | null>(null)
  const [reportStatus, setReportStatus] = useState('')
  const [reportWebsite, setReportWebsite] = useState('')
  const [done, setDone] = useState<number[]>(() => readProgress(null))
  const [completionDatesState, setCompletionDatesState] = useState<Record<string, string>>(() => readCompletionDates(null))
  const [mode, setMode] = useState<'offline' | 'account'>(() => readMode(null))
  const [month, setMonth] = useState(1)
  const [monthView, setMonthView] = useState(false)
  const [lockedDayNotice, setLockedDayNotice] = useState<number | null>(null)
  const [day, setDay] = useState(() => Number(localGet('last-day', null) || sessionGet('day', null)) || 1)
  const [courseDate, setCourseDate] = useState(() => localDateStamp(new Date()))
  const [courseMode, setCourseMode] = useState<'reading' | 'ide'>(() => sessionGet('course-mode', null) === 'ide' ? 'ide' : 'reading')
  const [previewFullscreen, setPreviewFullscreen] = useState(false)
  const [previewContent, setPreviewContent] = useState<string>('')
  const [validatedNotice, setValidatedNotice] = useState<number | null>(null)
  const [glossaryTerm, setGlossaryTerm] = useState<GlossaryTerm | null>(null)
  const [globalGlossary, setGlobalGlossary] = useState<Record<string, string>>({})
  const [offlineInfo, setOfflineInfo] = useState(false)
  const [githubChoice, setGithubChoice] = useState(false)
  const [syncInfo, setSyncInfo] = useState(false)
  const [storageQuota, setStorageQuota] = useState<{ usage: number; quota: number; percentage: number } | null>(null)
  const [cachedDays, setCachedDays] = useState<Set<number>>(new Set())
  const [allPublishedDays, setAllPublishedDays] = useState<Array<{ day_number: number; title: string; month_number: number }>>([])
  const [downloadingDays, setDownloadingDays] = useState<Set<number>>(new Set())
  const [settingsCategory, setSettingsCategory] = useState<'general' | 'appearance' | 'connections' | 'about'>('general')
  const [apiLinkCode, setApiLinkCode] = useState<{ code: string; expiresAt: number } | null>(null)
  const [enfleshLinkTicket, setEnfleshLinkTicket] = useState<{ code: string; expiresAt: number } | null>(null)
  const [apiLinks, setApiLinks] = useState<{ client_id: string; label: string; key_prefix: string; external_user_id: string; linked_at: string }[]>([])
  const [connectionsBusy, setConnectionsBusy] = useState(false)
  const [connectionsMessage, setConnectionsMessage] = useState('')
  const [profileFrom, setProfileFrom] = useState<View>(() => {
    const saved = localGet('profile-from', null)
    return saved && ['landing','home','lesson','progress','settings','auth','credits','report','downloads'].includes(saved) ? saved as View : 'home'
  })
  const [theme, setTheme] = useState<'light' | 'dark' | 'system'>(() => { const saved = localGet('theme', null); return saved === 'light' || saved === 'dark' || saved === 'system' ? saved : 'system' })
  const [systemDark, setSystemDark] = useState(() => window.matchMedia('(prefers-color-scheme: dark)').matches)
  const [showThemePicker, setShowThemePicker] = useState(false)
  const [lessonTextSize, setLessonTextSize] = useState(() => { const saved = Number(localGet('lesson-text-size', null)); return Number.isInteger(saved) && saved >= 0 && saved <= 4 ? saved : 2 })
  useEffect(() => { localSet('lesson-text-size', String(lessonTextSize), null) }, [lessonTextSize])
  const dark = theme === 'dark' || (theme === 'system' && systemDark)
  // Messages et erreurs en français uniquement (plus de sélecteur de langue).
  const language: 'fr' | 'en' = 'fr'
  const [cropFile, setCropFile] = useState<File | null>(null)
  const [cropPreview, setCropPreview] = useState<string | null>(null)
  const [cropX, setCropX] = useState(50)
  const [cropY, setCropY] = useState(50)
  const [user, setUser] = useState<User | null>(null)
  const [avatarUrl, setAvatarUrl] = useState<string | null>(null)
  const [authMode, setAuthMode] = useState<AuthMode>('login')
  const [authStep, setAuthStep] = useState(1)
  const [fullName, setFullName] = useState('')
  const [profileEdit, setProfileEdit] = useState(false)
  const [profileName, setProfileName] = useState('')
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [confirmPassword, setConfirmPassword] = useState('')
  const [authMessage, setAuthMessage] = useState('')
  const [busy, setBusy] = useState(false)
  const [code, setCode] = useState(() => sessionGet('editor-code:' + 1, null) || '// Ton espace de pratique\n')
  const [lessonData, setLessonData] = useState<CachedLesson | null>(null)
  const [selectedVideoId, setSelectedVideoId] = useState<string | null>(null)
  const [lessonLoading, setLessonLoading] = useState(false)
  const [lessonNavOpen, setLessonNavOpen] = useState(false)
  const [checkedChecklist, setCheckedChecklist] = useState<Record<number, boolean>>({})
  const [consoleMessage, setConsoleMessage] = useState('En attente d’une action.')
  const [consoleLogs, setConsoleLogs] = useState<{ level: 'log' | 'error' | 'warn'; message: string }[]>([])

  async function syncProgress(userId: string, localDays = readProgress(userId)) {
    if (!supabase) return
    const dayRows = ((await supabase.from('learning_day_index').select('id, day_number')).data ?? []) as unknown as { id: string; day_number: number }[]
    const idByDay = new Map(dayRows.map(row => [row.day_number, row.id]))
    const dayById = new Map(dayRows.map(row => [row.id, row.day_number]))
    const serverRows = ((await supabase.from('user_day_progress').select('learning_day_id, completed_at, checklist_state').eq('user_id', userId)).data ?? []) as unknown as { learning_day_id: string; completed_at: string | null; checklist_state: unknown }[]
    const serverDays = serverRows.flatMap(row => { const n = row.completed_at ? dayById.get(row.learning_day_id) : undefined; return n ? [n] : [] })
    const serverChecklistByDay = new Map<number, Record<number, boolean>>()
    for (const row of serverRows) { const n = dayById.get(row.learning_day_id); if (n && row.checklist_state && typeof row.checklist_state === 'object') serverChecklistByDay.set(n, row.checklist_state as Record<number, boolean>) }
    const serverCompletedAtByDay = new Map<number, string>()
    for (const row of serverRows) { const n = dayById.get(row.learning_day_id); if (n && row.completed_at) serverCompletedAtByDay.set(n, row.completed_at) }
    const nextCompletionDates = readCompletionDates(userId)
    for (const [dayNumber, completedAt] of serverCompletedAtByDay) nextCompletionDates[String(dayNumber)] = completedAt
    localSet(completionDatesKey, JSON.stringify(nextCompletionDates), userId)
    setCompletionDatesState({ ...nextCompletionDates })
    const pendingChecklist = readChecklistPending(userId)
    for (const [dayNumber, state] of serverChecklistByDay) if (!pendingChecklist[String(dayNumber)]) localSet('checklist:' + dayNumber, JSON.stringify(state), userId)
    const pending = readPending(userId)
    const mergedSet = new Set([...localDays, ...serverDays])
    for (const [dayNumber, completed] of Object.entries(pending)) { const n = Number(dayNumber); if (completed) mergedSet.add(n); else mergedSet.delete(n) }
    const merged = [...mergedSet].sort((a, b): number => a - b)
    setDone(merged); localSet(progressKey, JSON.stringify(merged), userId)
    const payload = merged.flatMap(n => { const id = idByDay.get(n); const checklist_state = pendingChecklist[String(n)] ?? serverChecklistByDay.get(n) ?? readChecklistState(userId, n); return id ? [{ user_id: userId, learning_day_id: id, completed_at: readCompletionDates(userId)[String(n)] ?? serverCompletedAtByDay.get(n) ?? new Date(Date.now() - 86400000).toISOString(), checklist_state: checklist_state as any, updated_at: new Date().toISOString() }] : [] })
    const checklistPayload = Object.entries(pendingChecklist).flatMap(([dayNumber, state]) => { const n = Number(dayNumber); if (mergedSet.has(n)) return []; const id = idByDay.get(n); return id ? [{ user_id: userId, learning_day_id: id, completed_at: null, checklist_state: state as any, updated_at: new Date().toISOString() }] : [] })
    const incompleteIds = Object.entries(pending).flatMap(([dayNumber, completed]) => { if (completed) return []; const id = idByDay.get(Number(dayNumber)); return id ? [id] : [] })
    let syncFailed = false
    if (payload.length) { const { error } = await supabase.from('user_day_progress').upsert(payload, { onConflict: 'user_id,learning_day_id' }); if (error) syncFailed = true }
    if (checklistPayload.length) { const { error } = await supabase.from('user_day_progress').upsert(checklistPayload, { onConflict: 'user_id,learning_day_id' }); if (error) syncFailed = true }
    if (incompleteIds.length) { const { error } = await supabase.from('user_day_progress').update({ completed_at: null, updated_at: new Date().toISOString() }).eq('user_id', userId).in('learning_day_id', incompleteIds); if (error) syncFailed = true }
    if (!syncFailed) { localRemove(pendingKey, userId); localRemove(checklistPendingKey, userId) } else {
      // Enqueue failed sync for retry
      if (payload.length) await enqueueSync({ type: 'progress', payload: payload, max_retries: 5 })
      if (checklistPayload.length) await enqueueSync({ type: 'checklist', payload: checklistPayload, max_retries: 5 })
    }
  }

  useEffect(() => { setSelectedVideoId(null); setConsoleLogs([]); setConsoleMessage('En attente d’une action.') }, [day])

  useEffect(() => {
    const timer = window.setInterval(() => setCourseDate(localDateStamp(new Date())), 60_000)
    return () => window.clearInterval(timer)
  }, [])

  useEffect(() => {
    const media = window.matchMedia('(prefers-color-scheme: dark)')
    const update = () => setSystemDark(media.matches)
    media.addEventListener('change', update)
    update()
    return () => media.removeEventListener('change', update)
  }, [])

  useEffect(() => {
    sessionSet('view', view, user?.id ?? null)
    localSet('last-view', view, user?.id ?? null)
    if (popNavigation.current) { popNavigation.current = false; return }
    window.history.pushState({ shift180View: view }, '', window.location.href)
  }, [view, user?.id])
  useEffect(() => {
    if (!window.history.state?.shift180View) window.history.replaceState({ shift180View: view }, '', window.location.href)
    const handleBack = (event: PopStateEvent) => {
      const previous = event.state?.shift180View as View | undefined
      popNavigation.current = true
      setView(previous && ['landing','home','lesson','settings','profile','auth','credits','report','downloads'].includes(previous) ? previous : 'home')
    }
    window.addEventListener('popstate', handleBack)
    return () => window.removeEventListener('popstate', handleBack)
  }, [])
  useEffect(() => { sessionSet('day', String(day), user?.id ?? null); localSet('last-day', String(day), user?.id ?? null) }, [day, user?.id])
  useEffect(() => { sessionSet('course-mode', courseMode, user?.id ?? null) }, [courseMode, user?.id])
  // Persist unfinished editor work so an automatic PWA update does not discard it.
  useEffect(() => { sessionSet('editor-code:' + day, code, user?.id ?? null) }, [day, code, user?.id])

  // Preserve the current screen and reading/editor position across automatic PWA updates.
  useEffect(() => {
    const savePosition = () => {
      sessionSet('scroll-y', String(getAppScrollTop()), user?.id ?? null)
      sessionSet('resume-state', '1', user?.id ?? null)
      const editor = document.querySelector<HTMLTextAreaElement>('.editor textarea')
      if (editor) {
        sessionSet('editor-selection-start', String(editor.selectionStart), user?.id ?? null)
        sessionSet('editor-selection-end', String(editor.selectionEnd), user?.id ?? null)
      }
    }
    const onVisibilityChange = () => { if (document.visibilityState === 'hidden') savePosition() }
    const onPageShow = () => {
      sessionSet('resume-state', '1', user?.id ?? null)
      const saved = sessionGet('view', user?.id ?? null)
      if (saved && ['home','lesson','settings','profile','auth','credits','report','downloads'].includes(saved)) setView(saved as View)
    }
    window.addEventListener('pagehide', savePosition)
    document.addEventListener('visibilitychange', onVisibilityChange)
    window.addEventListener('pageshow', onPageShow)
    return () => {
      window.removeEventListener('pagehide', savePosition)
      document.removeEventListener('visibilitychange', onVisibilityChange)
      window.removeEventListener('pageshow', onPageShow)
    }
  }, [user?.id])
  // Load global glossary at startup
  useEffect(() => {
    const loadGlobalGlossary = async () => {
      try {
        const response = await fetch('/content/shift180-source/glossary.json')
        if (response.ok) {
          const glossary = await response.json()
          // Convert array format to record for fast lookup
          const glossaryRecord: Record<string, string> = {}
          for (const [term, data] of Object.entries(glossary)) {
            if (data && typeof data === 'object' && 'definition' in data) {
              glossaryRecord[term.toLowerCase()] = data.definition as string
            }
          }
          setGlobalGlossary(glossaryRecord)
        }
      } catch (error) {
        console.warn('Failed to load global glossary:', error)
      }
    }
    loadGlobalGlossary()
  }, [])
  // Wait until the restored lesson is rendered before returning to its exact position.
  useEffect(() => {
    if (sessionGet('resume-state', user?.id ?? null) !== '1') return
    if (view === 'lesson' && !lessonData) return
    requestAnimationFrame(() => {
      const y = Number(sessionGet('scroll-y', user?.id ?? null))
      if (Number.isFinite(y)) scrollAppTo(y)
      const editor = document.querySelector<HTMLTextAreaElement>('.editor textarea')
      if (editor) {
        const start = Number(sessionGet('editor-selection-start', user?.id ?? null))
        const end = Number(sessionGet('editor-selection-end', user?.id ?? null))
        if (Number.isFinite(start) && Number.isFinite(end)) editor.setSelectionRange(start, end)
      }
      sessionRemove('resume-state', user?.id ?? null)
    })
  }, [view, lessonData, user?.id])
  // Chaque changement de page ou de jour repart en haut de l'écran.
  useEffect(() => {
    const key = `${view}:${day}`
    if (lastNavigation.current === null) { lastNavigation.current = key; return }
    if (lastNavigation.current === key) return
    lastNavigation.current = key
    if (sessionGet('resume-state', user?.id ?? null) === '1') return
    scrollAppTo(0)
    requestAnimationFrame(() => scrollAppTo(0))
  }, [view, day, user?.id])
  useEffect(() => { return () => { if (cropPreview) URL.revokeObjectURL(cropPreview) } }, [cropPreview])

  // Capture des messages console.log/console.error/console.warn envoyés depuis l'iframe IDE
  useEffect(() => {
    const handleMessage = (event: MessageEvent) => {
      if (event.data?.type === 'ide-console') {
        setConsoleLogs(prev => [...prev, event.data])
        const { level, message } = event.data
        setConsoleMessage(`${level.toUpperCase()}: ${message}`)
      }
    }
    window.addEventListener('message', handleMessage)
    return () => window.removeEventListener('message', handleMessage)
  }, [])

  useEffect(() => {
    const client = supabase
    if (!client) return
    client.auth.getSession().then(({ data }) => {
      const sessionUser = data.session?.user ?? null
      setUser(sessionUser)
      const pendingLink = localGet('pending-link', sessionUser?.id ?? null)
      if (pendingLink === 'google' || pendingLink === 'github') {
        localSet('oauth-link-return', pendingLink, sessionUser?.id ?? null)
        localRemove('pending-link', sessionUser?.id ?? null)
      }
      const linkReturn = localGet('oauth-link-return', sessionUser?.id ?? null)
      if (sessionUser) {
        setMode('account'); localSet(modeKey, 'account', sessionUser.id)
        const savedProfileFrom = localGet('profile-from', sessionUser.id)
        if (savedProfileFrom && ['landing','home','lesson','settings','auth','credits','report','downloads'].includes(savedProfileFrom)) setProfileFrom(savedProfileFrom as View)
        const savedDownloadsFrom = localGet('downloads-from', sessionUser.id)
        if (savedDownloadsFrom && ['landing','home','lesson','settings','profile','auth','credits','report'].includes(savedDownloadsFrom)) setDownloadsFrom(savedDownloadsFrom as View)
        const savedCreditsFrom = localGet('credits-from', sessionUser.id)
        if (savedCreditsFrom && ['landing','home','lesson','settings','profile','auth','report','downloads'].includes(savedCreditsFrom)) setCreditsFrom(savedCreditsFrom as View)
        const savedReportFrom = localGet('report-from', sessionUser.id)
        if (savedReportFrom && ['landing','home','lesson','settings','profile','auth','credits','downloads'].includes(savedReportFrom)) setReportFrom(savedReportFrom as View)
        if (linkReturn === 'google' || linkReturn === 'github') {
          setView('profile')
          setAuthMessage(language === 'fr' ? (linkReturn === 'google' ? 'Compte Google associé.' : 'Compte GitHub associé.') : (linkReturn === 'google' ? 'Google account linked.' : 'GitHub account linked.'))
          window.setTimeout(() => localRemove('oauth-link-return', sessionUser.id), 1800)
        } else {
          const restored = localGet('last-view', sessionUser.id) || sessionGet('view', sessionUser.id)
          if (!restored || restored === 'landing') setView('home')
          else if (['home','lesson','settings','profile','auth','credits','report','downloads'].includes(restored)) setView(restored as View)
        }
        void syncProgress(sessionUser.id)
      }
    })
    const handleOnline = () => { void client.auth.getSession().then(({ data }) => { if (data.session?.user) void syncProgress(data.session.user.id, readProgress(data.session.user.id)) }) }
    window.addEventListener('online', handleOnline)
    const { data: listener } = client.auth.onAuthStateChange((event, session) => {
      const uid = session?.user?.id ?? null
      setUser(session?.user ?? null)
      if (event === 'SIGNED_OUT') {
        setUser(null); setMode('offline'); localSet(modeKey, 'offline', null); setAuthMode('login'); setAuthStep(1); setPassword(''); setConfirmPassword(''); setAuthMessage(language === 'fr' ? 'Tu es déconnecté. Le mode hors ligne est activé.' : 'You are signed out. Offline mode is now active.'); setView('settings')
      }
      if (event === 'SIGNED_IN') {
        setMode('account'); localSet(modeKey, 'account', uid)
        const savedProfileFrom = localGet('profile-from', uid)
        if (savedProfileFrom && ['landing','home','lesson','settings','auth','credits','report','downloads'].includes(savedProfileFrom)) setProfileFrom(savedProfileFrom as View)
        const savedDownloadsFrom = localGet('downloads-from', uid)
        if (savedDownloadsFrom && ['landing','home','lesson','settings','profile','auth','credits','report'].includes(savedDownloadsFrom)) setDownloadsFrom(savedDownloadsFrom as View)
        const savedCreditsFrom = localGet('credits-from', uid)
        if (savedCreditsFrom && ['landing','home','lesson','settings','profile','auth','report','downloads'].includes(savedCreditsFrom)) setCreditsFrom(savedCreditsFrom as View)
        const savedReportFrom = localGet('report-from', uid)
        if (savedReportFrom && ['landing','home','lesson','settings','profile','auth','credits','downloads'].includes(savedReportFrom)) setReportFrom(savedReportFrom as View)
        const pendingLink = localGet('pending-link', uid)
        if (pendingLink === 'google' || pendingLink === 'github') {
          localSet('oauth-link-return', pendingLink, uid)
          localRemove('pending-link', uid)
        }
        const linkReturn = localGet('oauth-link-return', uid)
        if (linkReturn === 'google' || linkReturn === 'github') {
          setView('profile')
          setAuthMessage(language === 'fr' ? (linkReturn === 'google' ? 'Compte Google associé.' : 'Compte GitHub associé.') : (linkReturn === 'google' ? 'Google account linked.' : 'GitHub account linked.'))
          window.setTimeout(() => localRemove('oauth-link-return', uid), 1800)
        } else {
          const saved = localGet('last-view', uid) || sessionGet('view', uid)
          if (saved === 'auth' || saved === 'landing' || !saved) setView('home')
          else if (['home','lesson','settings','profile','credits','report','downloads'].includes(saved)) setView(saved as View)
        }
      }
      if (session?.user) setTimeout(() => void syncProgress(session.user.id, readProgress(session.user.id)), 0)
    })
    return () => { listener.subscription.unsubscribe(); window.removeEventListener('online', handleOnline) }
  }, [])

  useEffect(() => {
    const client = supabase
    if (!client || !user) { setAvatarUrl(null); return }
    let active = true
    void client.from('profiles').select('avatar_url').eq('id', user.id).maybeSingle().then(async ({ data }) => {
      if (!data?.avatar_url) { if (active) setAvatarUrl(null); return }
      const { data: signed } = await client.storage.from('avatars').createSignedUrl(data.avatar_url, 3600)
      if (active) setAvatarUrl(signed?.signedUrl ?? null)
    })
    return () => { active = false }
  }, [user?.id])

  // Migration des données quand l'utilisateur se connecte/déconnecte :
  // recharge les préférences et la progression avec le scope approprié (user ou device).
  useEffect(() => {
    const uid = user?.id ?? null
    // Recharger la progression si un utilisateur est connecté
    if (uid) {
      setDone(readProgress(uid))
      setCompletionDatesState(readCompletionDates(uid))
      setMode(readMode(uid))
      setDay(Number(localGet('last-day', uid)) || 1)
      const savedTheme = localGet('theme', uid)
      if (savedTheme === 'light' || savedTheme === 'dark' || savedTheme === 'system') setTheme(savedTheme)
      const savedSize = Number(localGet('lesson-text-size', uid))
      if (Number.isInteger(savedSize) && savedSize >= 0 && savedSize <= 4) setLessonTextSize(savedSize)
      setReportName(prev => prev || user?.user_metadata?.full_name || '')
      setReportEmail(prev => prev || user?.email || '')
    }
  }, [user?.id])

  // Surveillance du quota de stockage IndexedDB / localStorage
  useEffect(() => {
    let timer: ReturnType<typeof setInterval>
    async function checkQuota() {
      const q = await checkAndEvictIfNeeded()
      if (q) setStorageQuota(q)
    }
    checkQuota()
    timer = setInterval(checkQuota, 5 * 60 * 1000) // toutes les 5 minutes
    return () => { if (timer) clearInterval(timer) }
  }, [])

  // Charger la liste des leçons publiées et celles déjà en cache hors-ligne
  useEffect(() => {
    let cancelled = false
    async function loadOfflineCourses() {
      if (!publicContentClient) return
      try {
        const { data: days, error } = await publicContentClient
          .from('learning_days')
          .select('day_number, title, month_number')
          .eq('published', true)
          .order('day_number')
        if (error || !days) return
        if (!cancelled) setAllPublishedDays(days)

        const cached = await listCachedLessonDays()
        if (!cancelled) setCachedDays(new Set(cached))
      } catch {
        // Ignorer les erreurs de chargement
      }
    }
    loadOfflineCourses()
    return () => { cancelled = true }
  }, [publicContentClient])

  // Traitement automatique de la file d'attente de sync (retry des opérations échouées)
  useEffect(() => {
    let timer: ReturnType<typeof setInterval>
    async function processSyncQueue() {
      const pending = await getPendingSync()
      for (const item of pending) {
        if (item.retry_count >= (item.max_retries || 5)) continue
        try {
          await markSyncStatus(item.id!, 'processing')
          if (item.type === 'progress' || item.type === 'checklist') {
            const payload = item.payload as any[]
            const { error } = await supabase!.from('user_day_progress').upsert(payload, { onConflict: 'user_id,learning_day_id' })
            if (error) throw error
          }
          await markSyncStatus(item.id!, 'synced')
        } catch (err) {
          await markSyncStatus(item.id!, 'failed', err instanceof Error ? err.message : String(err))
        }
      }
    }
    processSyncQueue()
    timer = setInterval(processSyncQueue, 30 * 1000) // toutes les 30 secondes
    return () => { if (timer) clearInterval(timer) }
  }, [user?.id, supabase])

  // Download published lessons into IndexedDB while online so the course can be
  // continued without a connection after the first successful app visit.
  useEffect(() => {
    if (!publicContentClient) return
    let cancelled = false
    async function prefetchPublishedLessons() {
      try {
        const { data: days, error } = await publicContentClient!
          .from('learning_days')
          .select('id, day_number, title, summary, lesson_content, video_url, video_resources, code_language, starter_code, expected_output')
          .eq('published', true)
          .order('day_number')
        if (error || !days?.length) return
        for (let start = 0; start < days.length; start += 30) {
          if (cancelled || !navigator.onLine) return
          const batch = days.slice(start, start + 30)
          const ids = batch.map(item => item.id)
          const { data: checklist, error: checklistError } = await publicContentClient!
            .from('learning_checklist_items')
            .select('learning_day_id, position, label, required')
            .in('learning_day_id', ids)
            .order('position')
          if (checklistError) return
          const byDay = new Map<string, CachedLesson['checklist']>()
          for (const item of checklist ?? []) {
            const current = byDay.get(item.learning_day_id) ?? []
            current.push({ position: item.position, label: item.label, required: item.required })
            byDay.set(item.learning_day_id, current)
          }
          await Promise.all(batch.map(item => cacheLesson({
            ...item,
            video_resources: item.video_resources ?? [],
            checklist: byDay.get(item.id) ?? []
          } as CachedLesson)))
        }
      } catch {
        // Offline mode keeps any already downloaded lesson in IndexedDB.
      }
    }
    if (navigator.onLine) void prefetchPublishedLessons()
    const handleOnlinePrefetch = () => { void prefetchPublishedLessons() }
    window.addEventListener('online', handleOnlinePrefetch)
    return () => { cancelled = true; window.removeEventListener('online', handleOnlinePrefetch) }
  }, [])

  useEffect(() => {
    if (view !== 'lesson') return
    let cancelled = false
    async function loadLesson() {
      setLessonLoading(true)
      setLessonData(null)
      try { setCheckedChecklist(JSON.parse(localGet('checklist:' + day, user?.id ?? null) || '{}') as Record<number, boolean>) } catch { setCheckedChecklist({}) }
      if (!canAccessCourseDay(day, readProgress(user?.id ?? null), readCompletionDates(user?.id ?? null), courseDate)) {
        if (!cancelled) setLessonLoading(false)
        return
      }
      const cached = await getCachedLesson(day)
      if (cached && !cancelled) { setLessonData(cached); setCode(sessionGet('editor-code:' + day, user?.id ?? null) ?? cached.starter_code ?? '// Ton espace de pratique\n') }
      if (supabase && navigator.onLine) {
        try {
          const { data } = await supabase.from('learning_days').select('id, day_number, title, summary, lesson_content, video_url, video_resources, code_language, starter_code, expected_output').eq('day_number', day).eq('published', true).maybeSingle()
          if (data) {
            const { data: checklist } = await supabase.from('learning_checklist_items').select('position, label, required').eq('learning_day_id', data.id).order('position')
            const lesson = { ...data, checklist: checklist ?? [] } as CachedLesson
            await cacheLesson(lesson)
            if (!cancelled) { setLessonData(lesson); setCode(sessionGet('editor-code:' + day, user?.id ?? null) ?? lesson.starter_code ?? '// Ton espace de pratique\n') }
          }
        } catch { /* If the network is unavailable, keep the IndexedDB copy. */ }
      }
      if (!cancelled) setLessonLoading(false)
    }
    void loadLesson()
    return () => { cancelled = true }
  }, [view, day, courseDate, user?.id])

  function toggleChecklistItem(position: number) { const next = { ...checkedChecklist, [position]: !checkedChecklist[position] }; setCheckedChecklist(next); localSet('checklist:' + day, JSON.stringify(next), user?.id ?? null); const pending = readChecklistPending(user?.id ?? null); pending[String(day)] = next; localSet(checklistPendingKey, JSON.stringify(pending), user?.id ?? null); if (user && supabase) void syncProgress(user.id, done) }

  function runCode() {
    try {
      setConsoleLogs([])
      setConsoleMessage('Exécution…')

      const html = `<!DOCTYPE html>
<html lang="fr">
<head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Aperçu IDE</title><style>body{font-family:'Space Grotesk',sans-serif;margin:0;padding:20px;background:#FFFFFF;color:#222023}</style></head>
<body>
${code}
<script>
(function(){
  const origLog = console.log.bind(console)
  const origError = console.error.bind(console)
  const origWarn = console.warn.bind(console)
  function send(level, args){
    const message = args.map(a => (typeof a === 'object' ? JSON.stringify(a) : String(a))).join(' ')
    window.parent.postMessage({ type: 'ide-console', level, message }, '*')
  }
  console.log = function(...args){ origLog(...args); send('log', args) }
  console.error = function(...args){ origError(...args); send('error', args) }
  console.warn = function(...args){ origWarn(...args); send('warn', args) }
  window.onerror = function(msg, url, line, col){ send('error', [String(msg) + ' (ligne ' + String(line) + ')']); return false }
})();
</script>
</body>
</html>`

      setPreviewContent(html)
      setConsoleMessage('Exécuté — voir la console ci-dessous')
    } catch (err) {
      setConsoleMessage('Erreur : ' + (err instanceof Error ? err.message : String(err)))
      setConsoleLogs([{ level: 'error', message: err instanceof Error ? err.message : String(err) }])
    }
  }

  function mark(n: number) {
    const currentDates = readCompletionDates(user?.id ?? null)
    if (done.includes(n) || !canAccessCourseDay(n, done, currentDates)) return
    const required = lessonData?.checklist.filter(item => item.required) ?? []
    if (required.some(item => !checkedChecklist[item.position])) return
    const nextCompletionDates = { ...currentDates, [String(n)]: new Date().toISOString() }
    localSet(completionDatesKey, JSON.stringify(nextCompletionDates), user?.id ?? null)
    setCompletionDatesState(nextCompletionDates)
    const next = [...done, n].sort((a, b) => a - b)
    setDone(next); localSet(progressKey, JSON.stringify(next), user?.id ?? null)
    const pending = readPending(user?.id ?? null); pending[String(n)] = next.includes(n); localSet(pendingKey, JSON.stringify(pending), user?.id ?? null)
    if (user && supabase) void syncProgress(user.id, next)
    setValidatedNotice(n)
  }

  async function submitReport(e: FormEvent) {
    e.preventDefault(); setReportStatus('')
    const fr = language === 'fr'
    if (!reportName.trim() || !isValidEmail(reportEmail) || reportText.trim().length < 10) {
      setReportStatus(fr ? 'Vérifie ton nom, ton adresse e-mail et décris le problème en au moins 10 caractères.' : 'Check your name and email, and describe the issue in at least 10 characters.')
      return
    }
    if (reportImage && (!['image/png','image/jpeg','image/webp'].includes(reportImage.type) || reportImage.size > 4 * 1024 * 1024)) {
      setReportStatus(fr ? 'La capture doit être une image JPG, PNG ou WebP de 4 Mo maximum.' : 'The screenshot must be a JPG, PNG, or WebP image no larger than 4 MB.')
      return
    }
    if (!supabase) { setReportStatus(fr ? 'Le service de signalement est indisponible. Réessaie plus tard.' : 'The reporting service is unavailable. Please try again.'); return }
    setBusy(true)
    try {
      let screenshot: { filename: string; contentType: string; content: string } | null = null
      if (reportImage) {
        const dataUrl = await new Promise<string>((resolve, reject) => { const reader = new FileReader(); reader.onload = () => typeof reader.result === 'string' ? resolve(reader.result) : reject(new Error('read')); reader.onerror = () => reject(new Error('read')); reader.readAsDataURL(reportImage) })
        screenshot = { filename: reportImage.name.replace(/[^a-zA-Z0-9._-]/g, '_').slice(-100) || 'capture.png', contentType: reportImage.type, content: dataUrl.split(',')[1] || '' }
      }
      const { error } = await supabase.functions.invoke('send-report', { body: { name: reportName.trim(), email: reportEmail.trim(), message: reportText.trim(), screenshot, website: reportWebsite } })
      if (error) throw error
      setReportStatus(fr ? 'Signalement envoyé. Merci de nous avoir aidés à améliorer Shift180.' : 'Report sent. Thank you for helping us improve Shift180.')
      setReportText(''); setReportImage(null)
    } catch (error) {
      const response = (error as { context?: Response } | null)?.context
      const status = response?.status
      let serverError = ''
      if (response) {
        try {
          const payload = await response.clone().json() as { error?: string }
          serverError = payload?.error ?? ''
        } catch {
          serverError = ''
        }
      }
      if (status === 429 || serverError === 'rate_limited') {
        setReportStatus(fr ? 'Trop de signalements envoyés. Réessaie dans une heure.' : 'Too many reports sent. Please try again in an hour.')
      } else if (status === 503 || serverError === 'mail_service_not_configured') {
        setReportStatus(fr ? 'Le service d’envoi des signalements n’est pas encore configuré. Réessaie plus tard.' : 'The report email service is not configured yet. Please try again later.')
      } else if (status === 400 && serverError === 'invalid_attachment') {
        setReportStatus(fr ? 'La capture d’écran est invalide ou trop volumineuse.' : 'The screenshot attachment is invalid or too large.')
      } else if (status === 400 && serverError === 'invalid_fields') {
        setReportStatus(fr ? 'Vérifie ton nom, ton adresse e-mail et décris le problème en au moins 10 caractères.' : 'Check your name and email, and describe the issue in at least 10 characters.')
      } else if (status === 502 || serverError === 'email_delivery_failed') {
        setReportStatus(fr ? 'Le fournisseur d’e-mail a refusé l’envoi du signalement. Réessaie plus tard.' : 'The email provider rejected delivery of the report. Please try again later.')
      } else {
        setReportStatus(fr ? 'Le signalement n’a pas pu être envoyé. Réessaie dans un instant.' : 'The report could not be sent. Please try again in a moment.')
      }
    } finally { setBusy(false) }
  }

  function openCredits(from: View) {
    setCreditsFrom(from)
    localSet('credits-from', from, user?.id ?? null)
    setView('credits')
  }
  function returnFromCredits() {
    localRemove('credits-from', user?.id ?? null)
    setCreditsFrom('landing')
    setView(creditsFrom)
  }
  function openDownloads(from: View) {
    const origin = from === 'downloads' ? downloadsFrom : from
    setDownloadsFrom(origin)
    localSet('downloads-from', origin, user?.id ?? null)
    setView('downloads')
  }
  function returnFromDownloads() {
    const origin = downloadsFrom
    localRemove('downloads-from', user?.id ?? null)
    setDownloadsFrom('home')
    setView(origin)
  }
  function openReport(from: View = view) {
    setReportFrom(from)
    localSet('report-from', from, user?.id ?? null)
    setReportName(user?.user_metadata?.full_name || '')
    setReportEmail(user?.email || '')
    setReportText('')
    setReportImage(null)
    setReportStatus('')
    setReportWebsite('')
    setView('report')
  }
  function returnFromReport() {
    localRemove('report-from', user?.id ?? null)
    setReportFrom('settings')
    setView(reportFrom)
  }
  function openProfile(from: View = view) {
    setProfileFrom(from)
    localSet('profile-from', from, user?.id ?? null)
    setView('profile')
  }
  function returnFromProfile() {
    localRemove('profile-from', user?.id ?? null)
    setProfileFrom('home')
    setView(profileFrom)
  }
  function chooseOffline() { setMode('offline'); localSet(modeKey, 'offline', user?.id ?? null); setOfflineInfo(false); setView('home') }
  function chooseAccount() { setAuthFrom(view); setAuthMode('login'); setAuthStep(1); setAuthMessage(''); setView('auth') }
  async function submitAuth(e: FormEvent) {
    e.preventDefault()
    setAuthMessage('')
    if (authMode === 'signup' && authStep < 4) {
      if (authStep === 1 && !fullName.trim()) { setAuthMessage(language === 'fr' ? 'Indique ton nom et prénom.' : 'Enter your first and last name.'); return }
      if (authStep === 2 && !isValidEmail(email)) { setAuthMessage(language === 'fr' ? 'Cette adresse e-mail semble incorrecte. Corrige-la avant de continuer.' : 'This email address looks invalid. Correct it before continuing.'); return }
      if (authStep === 3 && password.length < 6) { setAuthMessage(language === 'fr' ? 'Le mot de passe doit contenir au moins 6 caractères.' : 'The password must contain at least 6 characters.'); return }
      if (authStep === 3 && password !== confirmPassword) { setAuthMessage(language === 'fr' ? 'Les deux mots de passe ne correspondent pas.' : 'The passwords do not match.'); return }
      setAuthStep(step => step + 1); return
    }
    if (!password) { setAuthMessage(language === 'fr' ? 'Saisis ton mot de passe pour continuer.' : 'Enter your password to continue.'); return }
    if (!isValidEmail(email)) {
      setAuthMessage(language === 'fr' ? 'Cette adresse e-mail semble incorrecte. Vérifie-la puis réessaie.' : 'This email address looks invalid. Check it and try again.')
      if (authMode === 'signup') setAuthStep(2)
      return
    }
    if (!supabase) { setAuthMessage(language === 'fr' ? 'Le service de compte n’est pas configuré. Réessaie plus tard.' : 'The account service is not configured. Please try again later.'); if (authMode === 'signup') setAuthStep(2); return }
    setBusy(true)
    try {
      const result = authMode === 'signup'
        ? await supabase.auth.signUp({ email: email.trim(), password, options: { data: { full_name: fullName.trim() }, emailRedirectTo: window.location.origin } })
        : await supabase.auth.signInWithPassword({ email: email.trim(), password })
      if (result.error) {
        setAuthMessage(localizedAuthError(result.error, language))
        if (authMode === 'signup') setAuthStep(2)
        return
      }
      if (authMode === 'signup' && !result.data.session) {
        setAuthMessage(language === 'fr' ? 'Compte créé. Vérifie ta boîte mail pour confirmer ton adresse, puis connecte-toi.' : 'Account created. Check your inbox to confirm your email, then sign in.')
        setAuthMode('login')
        return
      }
      const sessionUser = result.data.user
      if (sessionUser) {
        setUser(sessionUser); setMode('account'); localSet(modeKey, 'account', sessionUser.id)
        void syncProgress(sessionUser.id)
      }
    } catch (error) {
      setAuthMessage(localizedAuthError(error as { message?: string; code?: string }, language))
      if (authMode === 'signup') setAuthStep(2)
    } finally { setBusy(false) }
  }
  function hasProvider(provider: 'google' | 'github') { return user?.app_metadata?.provider === provider || !!user?.identities?.some(identity => identity.provider === provider) }
  async function providerLogin(provider: 'google' | 'github', link = false) {
    setAuthMessage('')
    if (!supabase) { setAuthMessage(language === 'fr' ? 'Le service de compte n’est pas configuré.' : 'The account service is not configured.'); return }
    const redirectTo = window.location.hostname === 'localhost' || window.location.hostname === '127.0.0.1'
      ? window.location.origin
      : 'https://shift180.pages.dev'
    setBusy(true)
    try {
      if (link && user) localSet('pending-link', provider, user.id)
      const result = link && user
        ? await supabase.auth.linkIdentity({ provider, options: { redirectTo } })
        : await supabase.auth.signInWithOAuth({ provider, options: { redirectTo } })
      if (result.error) {
        localRemove('pending-link', user?.id ?? null)
        setAuthMessage(localizedAuthError(result.error, language))
      }
    } catch (error) {
      localRemove('pending-link', user?.id ?? null)
      setAuthMessage(localizedAuthError(error as { message?: string; code?: string }, language))
    } finally { setBusy(false) }
  }
  function toggleTheme() { setShowThemePicker(true) }
  function chooseTheme(next: 'light' | 'dark' | 'system') { setTheme(next); localSet('theme', next, user?.id ?? null); setShowThemePicker(false) }

  async function refreshMyApiLinks() {
    if (!supabase || !user) { setApiLinks([]); return }
    const { data, error } = await supabase.rpc('list_my_api_links', {})
    if (!error && data) setApiLinks(data)
  }

  async function createEnfleshLinkTicket() {
    if (!supabase || !user) { setConnectionsMessage('Connecte-toi à un compte Shift180 pour générer un code.'); return }
    setConnectionsBusy(true)
    setConnectionsMessage('')
    try {
      const { data, error } = await supabase.functions.invoke('enflesh-summary', { body: { action: 'create_link_ticket' } })
      const payload = data as { ok?: boolean; data?: { ticket?: string; expiresAt?: string }; error?: { message?: string } } | null
      if (error || !payload?.ok || !payload.data?.ticket) {
        setConnectionsMessage(payload?.error?.message || 'Impossible de générer un code Enflesh pour le moment. Réessaie.')
      } else {
        const expiresAt = payload.data.expiresAt ? Date.parse(payload.data.expiresAt) : Date.now() + 15 * 60 * 1000
        setEnfleshLinkTicket({ code: payload.data.ticket, expiresAt })
        setApiLinkCode(null)
      }
    } catch {
      setConnectionsMessage('Impossible de générer un code Enflesh pour le moment. Réessaie.')
    } finally {
      setConnectionsBusy(false)
    }
  }

  async function createApiLinkCode() {
    if (!supabase || !user) { setConnectionsMessage('Connecte-toi à un compte Shift180 pour générer un code.'); return }
    setConnectionsBusy(true)
    setConnectionsMessage('')
    const { data, error } = await supabase.rpc('create_api_link_code', { p_ttl_seconds: 600 })
    if (error || !data) {
      setConnectionsMessage('Impossible de générer un code pour le moment. Réessaie.')
    } else {
      setApiLinkCode({ code: data, expiresAt: Date.now() + 10 * 60 * 1000 })
      setEnfleshLinkTicket(null)
    }
    setConnectionsBusy(false)
  }

  async function revokeMyApiLink(clientId: string) {
    if (!supabase || !user) return
    setConnectionsBusy(true)
    setConnectionsMessage('')
    const { error } = await supabase.rpc('revoke_my_api_link', { p_client_id: clientId })
    if (error) {
      setConnectionsMessage('Impossible de supprimer ce lien pour le moment.')
    } else {
      setConnectionsMessage('Service déconnecté.')
      await refreshMyApiLinks()
    }
    setConnectionsBusy(false)
  }

  useEffect(() => {
    if (view !== 'settings' || !user || !supabase) { setApiLinks([]); return }
    let cancelled = false
    void supabase.rpc('list_my_api_links', {}).then(({ data, error }) => {
      if (!cancelled && !error && data) setApiLinks(data)
    })
    return () => { cancelled = true }
  }, [view, user?.id])
  async function uploadAvatar(e: ChangeEvent<HTMLInputElement>) {
    const file = e.target.files?.[0]
    e.target.value = ''
    if (!file || !supabase || !user) return
    if (!['image/jpeg', 'image/png', 'image/webp'].includes(file.type)) { setAuthMessage(language === 'fr' ? 'Utilise une image JPG, PNG ou WebP.' : 'Use a JPG, PNG, or WebP image.'); return }
    if (file.size > 5 * 1024 * 1024) { setAuthMessage(language === 'fr' ? 'La photo doit faire 5 Mo maximum.' : 'The image must be 5 MB or smaller.'); return }
    setAuthMessage('')
    setCropFile(file)
    setCropX(50); setCropY(50)
    setCropPreview(URL.createObjectURL(file))
  }
  async function saveCroppedAvatar() {
    if (!cropFile || !cropPreview || !supabase || !user) return
    setBusy(true); setAuthMessage('')
    try {
      const image = new Image()
      image.src = cropPreview
      await image.decode()
      const side = Math.min(image.naturalWidth, image.naturalHeight)
      const sx = (image.naturalWidth - side) * cropX / 100
      const sy = (image.naturalHeight - side) * cropY / 100
      const canvas = document.createElement('canvas')
      canvas.width = 512; canvas.height = 512
      const context = canvas.getContext('2d')
      if (!context) throw new Error('canvas')
      context.drawImage(image, sx, sy, side, side, 0, 0, 512, 512)
      const blob = await new Promise<Blob>((resolve, reject) => canvas.toBlob(value => value ? resolve(value) : reject(new Error('canvas')), cropFile.type, 0.92))
      const cropped = new File([blob], 'shift180-avatar.' + (cropFile.type === 'image/png' ? 'png' : cropFile.type === 'image/webp' ? 'webp' : 'jpg'), { type: cropFile.type })
      const extension = cropFile.type === 'image/png' ? 'png' : cropFile.type === 'image/webp' ? 'webp' : 'jpg'
      const path = user.id + '/' + Date.now() + '.' + extension
      const { error: uploadError } = await supabase.storage.from('avatars').upload(path, cropped, { upsert: true, contentType: cropped.type })
      if (uploadError) { setAuthMessage(localizedAuthError(uploadError, language)); return }
      const { error: profileError } = await supabase.from('profiles').update({ avatar_url: path, updated_at: new Date().toISOString() }).eq('id', user.id)
      if (profileError) { await supabase.storage.from('avatars').remove([path]); setAuthMessage(localizedAuthError(profileError, language)); return }
      const { data: signed } = await supabase.storage.from('avatars').createSignedUrl(path, 3600)
      setAvatarUrl(signed?.signedUrl ?? null)
      setAuthMessage(language === 'fr' ? 'Photo de profil mise à jour.' : 'Profile photo updated.')
      setCropFile(null); setCropPreview(null)
    } catch (error) {
      setAuthMessage(localizedAuthError(error as { message?: string; code?: string }, language))
    } finally { setBusy(false) }
  }
  async function saveProfile(e: FormEvent) { e.preventDefault(); if (!profileName.trim()) { setAuthMessage(language === 'fr' ? 'Saisis ton nom complet avant d’enregistrer.' : 'Enter your full name before saving.'); return } if (!supabase || !user) return; setBusy(true); try { const result = await supabase.auth.updateUser({ data: { full_name: profileName.trim() } }); if (result.error) { setAuthMessage(localizedAuthError(result.error, language)); return } if (result.data.user) { setUser(result.data.user); const profileResult = await supabase.from('profiles').update({ full_name: profileName.trim(), updated_at: new Date().toISOString() }).eq('id', user.id); if (profileResult.error) { setAuthMessage(localizedAuthError(profileResult.error, language)); return } } setProfileEdit(false); setAuthMessage(language === 'fr' ? 'Profil mis à jour.' : 'Profile updated.') } catch (error) { setAuthMessage(localizedAuthError(error as { message?: string; code?: string }, language)) } finally { setBusy(false) } }
  async function switchOffline() {
    if (supabase && user) await supabase.auth.signOut()
    setUser(null); setMode('offline'); localSet(modeKey, 'offline', null); setView('settings')
  }

  // Télécharger une leçon pour la rendre disponible hors-ligne
  async function downloadLesson(dayNumber: number) {
    if (!publicContentClient || !supabase) return
    setDownloadingDays(prev => new Set(prev).add(dayNumber))
    try {
      const { data, error } = await publicContentClient
        .from('learning_days')
        .select('id, day_number, title, summary, lesson_content, video_url, video_resources, code_language, starter_code, expected_output')
        .eq('day_number', dayNumber)
        .eq('published', true)
        .maybeSingle()
      if (error || !data) return

      const { data: checklist } = await publicContentClient
        .from('learning_checklist_items')
        .select('position, label, required')
        .eq('learning_day_id', data.id)
        .order('position')

      await cacheLesson({
        ...data,
        checklist: checklist ?? [],
        accessed_at: Date.now(),
      } as CachedLesson)

      setCachedDays(prev => new Set(prev).add(dayNumber))
    } catch {
      // Ignorer
    } finally {
      setDownloadingDays(prev => { const next = new Set(prev); next.delete(dayNumber); return next })
    }
  }

  // Retirer une leçon du cache hors-ligne
  async function removeLesson(dayNumber: number) {
    await removeCachedLesson(dayNumber)
    setCachedDays(prev => { const next = new Set(prev); next.delete(dayNumber); return next })
    await checkAndEvictIfNeeded().then(q => { if (q) setStorageQuota(q) })
  }

  // Télécharger tous les cours publiés
  async function downloadAllLessons() {
    if (!publicContentClient) return
    const toDownload = allPublishedDays.filter(d => !cachedDays.has(d.day_number))
    for (const d of toDownload) {
      await downloadLesson(d.day_number)
    }
  }

  // Vider tout le cache hors-ligne
  async function clearAllLessons() {
    const count = await clearAllCachedLessons()
    setCachedDays(new Set())
    await checkAndEvictIfNeeded().then(q => { if (q) setStorageQuota(q) })
  }

  const total = done.length
  const ringCircumference = 2 * Math.PI * 50
  const ringOffset = ringCircumference * (1 - Math.min(1, total / 180))
  let currentDay = 1; while (currentDay <= 180 && done.includes(currentDay)) currentDay++; currentDay = Math.min(180, currentDay)
  const doneSet = new Set(done)
  let consecutive = 0
  for (let n = Math.max(0, ...done); n > 0 && doneSet.has(n); n--) consecutive++
  const completionDates = Object.keys(completionDatesState).length ? completionDatesState : readCompletionDates(user?.id ?? null)
  const miniGraph = buildProgressGraph(done, completionDates, 520, 150, courseDate)
  const detailGraph = buildProgressGraph(done, completionDates, 520, 160, courseDate)
  const detailLastPoint = detailGraph.points[detailGraph.points.length - 1]
  const activeDetailPoints = detailGraph.points.filter(pt => pt.added > 0)
  const lessonBlocks = getLessonBlocks(lessonData?.lesson_content)
  const lessonHtml = getLessonHtml(lessonData?.lesson_content)
  const lessonSpecificGlossary = getLessonGlossary(lessonData?.lesson_content)
  // Merge global glossary with lesson-specific glossary (lesson-specific takes precedence)
  const lessonGlossary = [
    ...Object.entries(globalGlossary).map(([term, definition]) => ({ term, definition })),
    ...lessonSpecificGlossary
  ].reduce((acc, item) => {
    if (!acc.some(existing => existing.term.toLowerCase() === item.term.toLowerCase())) {
      acc.push(item)
    }
    return acc
  }, [] as GlossaryTerm[])
  const localVideos = (lessonVideoCatalog as Record<string, LessonVideo[]>)[String(day)] ?? []
  const remoteVideos = Array.isArray(lessonData?.video_resources) ? lessonData.video_resources as LessonVideo[] : []
  const lessonVideos = [...localVideos, ...remoteVideos]
    .filter(video => video && typeof video.videoId === 'string' && /^[A-Za-z0-9_-]{6,}$/.test(video.videoId))
    .filter((video, index, list) => list.findIndex(item => item.videoId === video.videoId) === index)
  const activeVideo = lessonVideos.find(video => video.videoId === selectedVideoId) ?? lessonVideos[0]
  const videoChannelLabel = (video: LessonVideo) => video.channel === 'g' ? 'GRAFIKART.FR' : 'GRAVEN — DÉVELOPPEMENT'
  const lessonVideoSection = lessonVideos.length > 0 ? (
    <section className="lesson-videos" aria-labelledby="lesson-videos-title">
      <div className="lesson-videos-head">
        <div>
          <small>Vidéos complémentaires</small>
          <h3 id="lesson-videos-title">Aller plus loin en vidéo</h3>
        </div>
        <span className="lesson-videos-count">{String(lessonVideos.length).padStart(2, '0')} vidéo{lessonVideos.length > 1 ? 's' : ''}</span>
      </div>
      {activeVideo && <div className="lesson-video-selected">
        <div className="lesson-video-frame"><iframe key={activeVideo.videoId} src={'https://www.youtube-nocookie.com/embed/' + activeVideo.videoId} title={activeVideo.title} loading="lazy" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowFullScreen /></div>
        <div className="lesson-video-meta">
          <div><small>{videoChannelLabel(activeVideo)}</small><p><strong>{activeVideo.title}</strong></p></div>
          <a className="youtube-button" href={'https://www.youtube.com/watch?v=' + activeVideo.videoId} target="_blank" rel="noreferrer"><ExternalLink size={16}/><span>Ouvrir sur YouTube</span></a>
        </div>
      </div>}
      {lessonVideos.length > 1 && <div className="lesson-video-chips">
        {lessonVideos.map((video, index) => <button type="button" key={video.videoId} className={'lesson-video-chip ' + (activeVideo?.videoId === video.videoId ? 'selected' : '')} aria-pressed={activeVideo?.videoId === video.videoId} onClick={() => setSelectedVideoId(video.videoId)}>
          <span className="lesson-video-index">{String(index + 1).padStart(2, '0')}</span>
          <span className="lesson-video-copy"><small>{videoChannelLabel(video)}</small><strong>{video.title}</strong></span>
          <ArrowRight size={16}/>
        </button>)}
      </div>}
    </section>
  ) : null
  const dayAccessible = canAccessCourseDay(day, done, completionDates, courseDate)
  const requiredChecklist = lessonData?.checklist.filter(item => item.required) ?? []
  const checklistComplete = requiredChecklist.every(item => !!checkedChecklist[item.position])
  const weekStart = Math.floor((currentDay - 1) / 7) * 7 + 1
  const visibleDays = monthView ? Array.from({ length: 30 }, (_, i) => (month - 1) * 30 + i + 1) : Array.from({ length: 7 }, (_, i) => Math.min(180, weekStart + i)).filter(n => n <= 180)
  const [viewportWidth, setViewportWidth] = useState(() => typeof window !== 'undefined' ? window.innerWidth : 1280)
  useEffect(() => {
    if (!previewFullscreen) return
    const closeOnEscape = (event: KeyboardEvent) => { if (event.key === 'Escape') setPreviewFullscreen(false) }
    window.addEventListener('keydown', closeOnEscape)
    return () => window.removeEventListener('keydown', closeOnEscape)
  }, [previewFullscreen])

  useEffect(() => {
    const updateViewport = () => setViewportWidth(window.innerWidth)
    window.addEventListener('resize', updateViewport)
    return () => window.removeEventListener('resize', updateViewport)
  }, [])
  const isDesktop = viewportWidth >= 1024
  const isTablet = viewportWidth >= 760 && viewportWidth < 1024
  const [sidebarOpen, setSidebarOpen] = useState(true)

  // --- Installation PWA (bouton dans Paramètres + popup tutoriel iOS) ---
  const [deferredPrompt, setDeferredPrompt] = useState<InstallPromptEvent | null>(null)
  const [installState, setInstallState] = useState<'available' | 'installed' | 'unsupported'>('unsupported')
  const [showInstallTuto, setShowInstallTuto] = useState(false)
  const [showInstallInvite, setShowInstallInvite] = useState(false)
  // Choix du guide d'installation selon la plateforme réelle.
  // Chrome/Edge émettent beforeinstallprompt ; Safari (iOS/macOS) et Firefox non.
  const ua = typeof navigator !== 'undefined' ? navigator.userAgent : ''
  const isIOSStandalone = typeof window !== 'undefined' && ('standalone' in navigator ? (navigator as any).standalone === true : false)
  // iPadOS 13+ se présente comme « Macintosh » : on le repère grâce à l'écran tactile.
  const isIPadOS = /Macintosh/.test(ua) && typeof navigator !== 'undefined' && navigator.maxTouchPoints > 1
  const isIOSBrowser = typeof window !== 'undefined' && (/iPad|iPhone|iPod/.test(ua) || isIPadOS) && !isIOSStandalone
  const isMacDesktop = /Macintosh/.test(ua) && !isIPadOS
  // Safari = aucun moteur tiers (Chrome, Chromium, Edge, Firefox…) dans l'UA.
  const isSafariBrowser = /^((?!chrome|chromium|crios|fxios|edg|android|firefox).)*safari/i.test(ua)
  const isMacSafari = isMacDesktop && isSafariBrowser
  const isFirefoxBrowser = /firefox|fxios/i.test(ua)
  const isAndroid = /Android/i.test(ua)
  // 'ios' : iPhone/iPad · 'mac' : Safari macOS · 'firefox' : pas d'installation desktop · 'android' : Chrome Android · 'desktop' : Chrome/Edge/Brave.
  const installGuide: 'ios' | 'mac' | 'firefox' | 'android' | 'desktop' = isIOSBrowser ? 'ios' : isMacSafari ? 'mac' : isFirefoxBrowser ? 'firefox' : isAndroid ? 'android' : 'desktop'
  useEffect(() => {
    if (typeof window === 'undefined') return
    const standalone = 'standalone' in navigator ? (navigator as any).standalone === true : false
    const mqStandalone = window.matchMedia('(display-mode: standalone)').matches
    if (standalone || mqStandalone) { setInstallState('installed'); return }
    const adoptPrompt = () => {
      const promptEvent = window.__shift180InstallPrompt
      if (promptEvent) { setDeferredPrompt(promptEvent); setInstallState('available') }
    }
    const onBeforeInstall = (e: Event) => {
      e.preventDefault()
      const promptEvent = e as InstallPromptEvent
      window.__shift180InstallPrompt = promptEvent
      setDeferredPrompt(promptEvent)
      setInstallState('available')
    }
    const onInstalled = () => {
      setInstallState('installed')
      setDeferredPrompt(null)
      window.__shift180InstallPrompt = null
    }
    adoptPrompt()
    window.addEventListener('beforeinstallprompt', onBeforeInstall)
    window.addEventListener('shift180-installprompt', adoptPrompt)
    window.addEventListener('appinstalled', onInstalled)
    window.addEventListener('shift180-appinstalled', onInstalled)
    // Sur iOS / iPadOS, beforeinstallprompt n'existe jamais : l'install reste possible via le guide.
    if (/iPad|iPhone|iPod/.test(navigator.userAgent) || (/Macintosh/.test(navigator.userAgent) && navigator.maxTouchPoints > 1)) setInstallState('available')
    return () => {
      window.removeEventListener('beforeinstallprompt', onBeforeInstall)
      window.removeEventListener('shift180-installprompt', adoptPrompt)
      window.removeEventListener('appinstalled', onInstalled)
      window.removeEventListener('shift180-appinstalled', onInstalled)
    }
  }, [])
  const runInstall = async () => {
    const promptEvent = deferredPrompt ?? window.__shift180InstallPrompt ?? null
    if (promptEvent) {
      try {
        await promptEvent.prompt()
        const choice = await promptEvent.userChoice
        if (choice.outcome === 'accepted') setInstallState('installed')
      } catch {
        // L'invite native a expiré ou n'est plus utilisable : on guide l'utilisateur.
        setShowInstallTuto(true)
      }
      setDeferredPrompt(null)
      window.__shift180InstallPrompt = null
      return
    }
    // iOS / iPadOS, Safari, Firefox ou navigateur sans invite native : guide adapté à la plateforme.
    setShowInstallTuto(true)
  }
  const installRowLabel = language === 'fr' ? 'Installer l’application' : 'Install the app'
  const installRowDesc =
    installState === 'installed'
      ? (language === 'fr' ? 'Shift180 est déjà sur cet appareil.' : 'Shift180 is already on this device.')
      : (language === 'fr'
        ? 'Ajoute Shift180 à ton écran d’accueil ou ton bureau pour y accéder hors connexion.'
        : 'Add Shift180 to your home screen or desktop for offline access.')
  const installButtonLabel =
    installState === 'installed'
      ? (language === 'fr' ? 'DÉJÀ INSTALLÉE' : 'INSTALLED')
      : (language === 'fr' ? 'INSTALLER' : 'INSTALL')

  // Contenu du guide d'installation, adapté à la plateforme détectée.
  const isFr = language === 'fr'
  const installTutoContent = (() => {
    if (installGuide === 'ios') return {
      title: isFr ? 'Ajouter sur l’écran d’accueil (iOS)' : 'Add to Home Screen (iOS)',
      intro: isFr
        ? 'Sur iPhone / iPad, Shift180 s’installe via Safari, pas l’App Store. Voici les étapes :'
        : 'On iPhone / iPad, install Shift180 via Safari, not the App Store. Follow these steps:',
      steps: [
        { img: '/_tuto/step1.png', pos: 'top', strong: isFr ? '1. Ouvre le menu' : '1. Open the menu', text: isFr ? 'Appuie sur l’icône de partage (la flèche qui monte) en bas de Safari.' : 'Tap the share icon (upward arrow) at the bottom of Safari.' },
        { img: '/_tuto/step2.png', pos: 'center', strong: isFr ? '2. Choisis l’écran d’accueil' : '2. Choose Home Screen', text: isFr ? 'Dans le menu qui s’affiche, sélectionne “Sur l’écran d’accueil”.' : 'In the menu that appears, select “Add to Home Screen”.' },
        { img: '/_tuto/step3.png', pos: 'center', strong: isFr ? '3. Valide le nom' : '3. Confirm the name', text: isFr ? 'L’app s’appellera “Shift180”. Appuie sur “Ajouter” (bleu) en haut à droite.' : 'The app will be named “Shift180”. Tap “Add” (blue) at the top right.' },
        { img: '/_tuto/step4.png', pos: 'bottom', strong: isFr ? '4. Retrouve l’icône' : '4. Find the icon', text: isFr ? 'L’icône Shift180 apparaît sur ton écran d’accueil, comme une vraie app.' : 'The Shift180 icon appears on your Home Screen, like a real app.' },
      ],
    } as { title: string; intro: string; steps: { img?: string; pos?: string; strong: string; text: string }[] }
    if (installGuide === 'mac') return {
      title: isFr ? 'Ajouter au Dock (macOS)' : 'Add to Dock (macOS)',
      intro: isFr
        ? 'Sur Mac, Safari installe Shift180 dans le Dock. Voici les étapes :'
        : 'On Mac, Safari installs Shift180 in the Dock. Follow these steps:',
      steps: [
        { strong: isFr ? 'Ouvre Shift180 dans Safari' : 'Open Shift180 in Safari', text: isFr ? 'Utilise bien Safari : Chrome et Firefox sur Mac ne proposent pas l’ajout au Dock.' : 'Use Safari: Chrome and Firefox on Mac do not offer Add to Dock.' },
        { strong: isFr ? 'Menu Fichier' : 'File menu', text: isFr ? 'Dans la barre de menus, clique sur “Fichier”.' : 'In the menu bar, click “File”.' },
        { strong: isFr ? 'Ajouter au Dock' : 'Add to Dock', text: isFr ? 'Choisis “Ajouter au Dock”, puis confirme : l’icône Shift180 rejoint ton Dock.' : 'Choose “Add to Dock”, then confirm: the Shift180 icon joins your Dock.' },
      ],
    }
    if (installGuide === 'android') return {
      title: isFr ? 'Installer sur Android' : 'Install on Android',
      intro: isFr
        ? 'Chrome installe Shift180 comme une application. Voici comment :'
        : 'Chrome installs Shift180 as an app. Here is how:',
      steps: [
        { strong: isFr ? '1. Ouvre le menu' : '1. Open the menu', text: isFr ? 'Appuie sur les trois points ⋮ en haut à droite de Chrome.' : 'Tap the three dots ⋮ at the top right of Chrome.' },
        { strong: isFr ? '2. Installe l’application' : '2. Install the app', text: isFr ? 'Choisis « Installer l’application » (ou « Ajouter à l’écran d’accueil »).' : 'Choose “Install app” (or “Add to Home screen”).' },
        { strong: isFr ? '3. Retrouve l’icône' : '3. Find the icon', text: isFr ? 'L’icône Shift180 apparaît sur ton écran d’accueil ou dans tes applications.' : 'The Shift180 icon appears on your Home screen or in your apps.' },
      ],
    }
    if (installGuide === 'firefox') return {
      title: isFr ? 'Installer Shift180 sur cet ordinateur' : 'Install Shift180 on this computer',
      intro: isFr
        ? 'Firefox sur ordinateur n’installe pas encore les applications web. Utilise Chrome ou Edge pour installer Shift180.'
        : 'Firefox on desktop does not install web apps yet. Use Chrome or Edge to install Shift180.',
      steps: [
        { strong: isFr ? 'Ouvre Shift180 dans Chrome ou Edge' : 'Open Shift180 in Chrome or Edge', text: isFr ? 'Copie l’adresse de cette page et ouvre-la dans Chrome ou Edge.' : 'Copy this page’s address and open it in Chrome or Edge.' },
        { strong: isFr ? 'Relance l’installation' : 'Start the install again', text: isFr ? 'Reviens ici puis clique à nouveau sur “Installer l’application”.' : 'Come back here and click “Install the app” again.' },
      ],
    }
    return {
      title: isFr ? 'Installer sur cet ordinateur' : 'Install on this computer',
      intro: isFr
        ? 'Chrome et Edge installent Shift180 comme une vraie application. Voici comment :'
        : 'Chrome and Edge install Shift180 as a real app. Here is how:',
      steps: [
        { strong: isFr ? '1. Ouvre le menu du navigateur' : '1. Open the browser menu', text: isFr ? 'Clique sur les trois points ⋮ en haut à droite de Chrome ou Edge.' : 'Click the three dots ⋮ at the top right of Chrome or Edge.' },
        { strong: isFr ? '2. Installe l’application' : '2. Install the app', text: isFr ? 'Choisis « Installer Shift180… » (ou « Installer l’application »), puis confirme.' : 'Choose “Install Shift180…” (or “Install app”), then confirm.' },
        { strong: isFr ? '3. Épingle l’icône' : '3. Pin the icon', text: isFr ? 'L’icône apparaît dans ton menu Démarrer, ton bureau ou ta barre des tâches.' : 'The icon appears in your Start menu, desktop, or taskbar.' },
      ],
    }
  })()
  const installTutoNote = installGuide === 'firefox'
    ? (isFr ? 'Astuce : une fois dans Chrome ou Edge, une icône d’installation apparaît aussi à droite de la barre d’adresse.' : 'Tip: once in Chrome or Edge, an install icon also appears at the right of the address bar.')
    : (isFr ? 'Une fois installée, Shift180 s’ouvre sans barre d’adresse et fonctionne hors connexion (tes leçons téléchargées restent disponibles).' : 'Once installed, Shift180 opens without the address bar and works offline (your downloaded lessons stay available).')

  // Invitation unique sur l'accueil, après connexion ou passage en mode hors ligne.
  // Mémorisée par appareil pour ne pas relancer la pop-up à chaque visite.
  useEffect(() => {
    if (view !== 'home' || installState !== 'available') return
    const scope = user?.id ?? null
    if (localGet('install-invite-dismissed', scope)) return
    if (sessionGet('install-invite-shown', scope)) return
    const timer = window.setTimeout(() => {
      if (sessionGet('install-invite-shown', scope)) return
      sessionSet('install-invite-shown', '1', scope)
      setShowInstallInvite(true)
    }, 900)
    return () => window.clearTimeout(timer)
  }, [view, installState, user?.id])
  const closeInstallInvite = (never = false) => {
    const scope = user?.id ?? null
    sessionSet('install-invite-shown', '1', scope)
    if (never) localSet('install-invite-dismissed', '1', scope)
    setShowInstallInvite(false)
  }
  const openSettingsForInstall = () => {
    closeInstallInvite()
    setSettingsCategory('general')
    setView('settings')
  }

  // Settings components (macOS-style sidebar layout)
  const SettingsGeneral = () => (
    <div className="settings-section">
      <h2>Général</h2>
      <div className="setting-row">
        <div><strong>Mode d'utilisation</strong><p>{user ? 'Compte synchronisé' : 'Progression conservée sur cet appareil'}</p></div>
        <div className="switch"><button className={mode === 'offline' ? 'selected' : ''} onClick={() => void switchOffline()}>OFFLINE</button><button className={mode === 'account' ? 'selected' : ''} onClick={chooseAccount}>COMPTE</button></div>
      </div>
      <div className="setting-row">
        <div>
          <strong>Stockage hors-ligne</strong>
          <p>{storageQuota ? `${Math.round(storageQuota.percentage)} % utilisé · ${formatBytes(storageQuota.usage)} sur ${formatBytes(storageQuota.quota)}` : 'Information de stockage indisponible.'}</p>
        </div>
        <div className="switch"><button onClick={() => openDownloads('settings')}>Gérer</button></div>
      </div>
      <div className="setting-row">
        <div><strong>{installRowLabel}</strong><p>{installRowDesc}</p></div>
        <div className="switch">
          <button
            className={installState === 'installed' ? 'selected' : 'install-pwa-btn'}
            onClick={() => { if (installState !== 'installed') void runInstall() }}
            disabled={installState === 'installed'}
            aria-label={installRowLabel}
          >
            {installState === 'installed' ? null : <DownloadIcon size={14}/>} {installButtonLabel}
          </button>
        </div>
      </div>
    </div>
  )

  const SettingsAppearance = () => (
    <div className="settings-section">
      <h2>Apparence</h2>
      <div className="setting-row theme-setting">
        <div><strong>Thème</strong><p>Choisis clair, sombre ou selon ton appareil.</p></div>
        <div className="theme-options"><button className={theme === 'light' ? 'selected' : ''} onClick={() => chooseTheme('light')}>CLAIR</button><button className={theme === 'dark' ? 'selected' : ''} onClick={() => chooseTheme('dark')}>SOMBRE</button><button className={theme === 'system' ? 'selected' : ''} onClick={() => chooseTheme('system')}>SYSTÈME</button></div>
      </div>
    </div>
  )

  const SettingsConnections = () => (
    <div className="settings-section">
      <h2>Connexions</h2>
      {!user ? (
        <div className="setting-row">
          <div><strong>Connexion requise</strong><p>Connecte-toi à un compte Shift180 pour générer un code de liaison.</p></div>
          <div className="switch"><button onClick={chooseAccount}>SE CONNECTER</button></div>
        </div>
      ) : (
        <>
          <div className="setting-row">
            <div>
              <strong>Lier mon compte à Enflesh Account (facultatif)</strong>
              <p>Ton compte Shift180 est un compte local : tu n’as pas besoin d’un compte Enflesh pour utiliser Shift180. La liaison rapproche simplement ta progression de ton compte Enflesh pour les applications utilisant l’API Enflesh. Génère un code valable 15 minutes, puis saisis-le dans Enflesh Account, rubrique « Lier mon compte Shift180 ».</p>
            </div>
            <div className="switch">
              <button className="primary" onClick={() => void createEnfleshLinkTicket()} disabled={connectionsBusy}>
                {connectionsBusy ? 'GÉNÉRATION…' : enfleshLinkTicket ? 'NOUVEAU CODE' : 'GÉNÉRER UN CODE'}
              </button>
            </div>
          </div>
          {enfleshLinkTicket && (
            <div className="link-code-panel">
              <small>Code Enflesh Account · valable 15 minutes</small>
              <strong className="link-code-value link-code-value--ticket">{enfleshLinkTicket.code}</strong>
              <p>Copie ce code et saisis-le dans Enflesh Account, rubrique « Lier mon compte Shift180 ». Il ne peut être utilisé qu’une seule fois.</p>
            </div>
          )}
          <div className="setting-row">
            <div>
              <strong>Applications tierces avec clé API Shift180 (ancien code)</strong>
              <p>Pour une application qui utilise encore l’ancienne clé API Shift180 : génère un code à 6 caractères valable 10 minutes. Ce code n’est pas utilisé par Enflesh Account.</p>
            </div>
            <div className="switch">
              <button onClick={() => void createApiLinkCode()} disabled={connectionsBusy}>
                {connectionsBusy ? 'GÉNÉRATION…' : apiLinkCode ? 'NOUVEAU CODE' : 'GÉNÉRER UN CODE'}
              </button>
            </div>
          </div>
          {apiLinkCode && (
            <div className="link-code-panel">
              <small>Code API Shift180 · valable 10 minutes</small>
              <strong className="link-code-value">{apiLinkCode.code}</strong>
              <p>Saisis ce code dans l’application tierce. Il ne peut être utilisé qu’une seule fois.</p>
            </div>
          )}
          <div className="setting-row">
            <div>
              <strong>Services connectés</strong>
              <p>{apiLinks.length ? 'Applications autorisées à lire ou mettre à jour ta progression.' : 'Aucun service connecté pour le moment.'}</p>
            </div>
          </div>
          {apiLinks.map(link => (
            <div className="setting-row" key={link.client_id + link.external_user_id}>
              <div>
                <strong>{link.label}</strong>
                <p>{link.external_user_id} · connecté le {new Date(link.linked_at).toLocaleDateString('fr-FR')}</p>
              </div>
              <div className="switch">
                <button onClick={() => void revokeMyApiLink(link.client_id)} disabled={connectionsBusy}>DÉCONNECTER</button>
              </div>
            </div>
          ))}
        </>
      )}
      {connectionsMessage && <p className="auth-message" role="status">{connectionsMessage}</p>}
    </div>
  )

  // Section « Profil » de la vue mobile : un seul point d'entrée vers la page Profil.
  const SettingsProfile = () => (
    <div className="settings-section">
      <h2>Profil</h2>
      <button type="button" className="setting-row setting-row-action" onClick={() => openProfile('settings')}>
        <div><strong>Mon profil</strong><p>Nom, statut de sauvegarde et providers.</p></div>
        <span className="setting-action">OUVRIR</span>
      </button>
    </div>
  )

  const SettingsAbout = () => (
    <div className="settings-section">
      <h2>À propos</h2>
      <button type="button" className="setting-row setting-row-action" onClick={() => openReport()}>
        <div><strong>Contact / Signalement</strong><p>Signaler un problème ou un dysfonctionnement.</p></div>
        <span className="setting-action">SIGNALER</span>
      </button>
      <button type="button" className="setting-row setting-row-action" onClick={() => openCredits('settings')}>
        <div><strong>Crédits</strong><p>Projet, développeur et ressources.</p></div>
        <span className="setting-action">CONSULTER</span>
      </button>
      <button type="button" className="setting-row setting-row-action" onClick={() => window.open('https://enflesh.pages.dev', '_blank', 'noopener,noreferrer')}>
        <div><strong>À propos</strong><p>Shift180 appartient à Enflesh.</p></div>
        <span className="setting-action">ENFLESH</span>
      </button>
    </div>
  )

  const hasDesktopSidebar = isDesktop && ['home', 'lesson', 'progress', 'settings', 'downloads'].includes(view)
  const displayName = user?.user_metadata?.full_name || user?.email || 'Utilisateur hors ligne'
  const displayInitial = displayName.trim().slice(0, 1).toUpperCase() || 'S'
  const avatarSrc = avatarUrl || user?.user_metadata?.avatar_url || user?.user_metadata?.picture || ''
  const streakCount = Math.max(consecutive, miniGraph.calendarStreak)
  const streakDays = Array.from({ length: 7 }, (_, i) => i < Math.min(7, streakCount))
  const nextDayAccessible = canAccessCourseDay(currentDay, done, completionDates, courseDate)
  const todayLessonDay = nextDayAccessible ? currentDay : Math.max(1, currentDay - 1)
  const todayLessonLocked = !nextDayAccessible && total > 0
  // Le header pleine largeur porte la marque : sur PC avec sidebar, elle occupe la colonne de la sidebar.
  const headerShowsBrand = hasDesktopSidebar || ['home', 'settings'].includes(view)
  const headerShowsBack = !['home', 'settings'].includes(view)
  const shellClass = (dark ? 'shell dark' : 'shell') + (hasDesktopSidebar ? ' has-sidebar' : '')
  const sidebarCollapsedClass = hasDesktopSidebar && !sidebarOpen ? ' sidebar-collapsed' : ''
  const anyModalOpen = showThemePicker || lockedDayNotice !== null || offlineInfo || validatedNotice !== null || !!glossaryTerm || githubChoice || !!cropPreview || showInstallInvite || showInstallTuto || previewFullscreen
  return <main className={shellClass + sidebarCollapsedClass}>
    {hasDesktopSidebar && (
      <aside className={`app-sidebar ${sidebarOpen ? 'open' : 'collapsed'}`} role="navigation" aria-label="Navigation principale">
        <nav className="sidebar-nav">
          <button className={view === 'home' ? 'active' : ''} onClick={() => setView('home')} title="Accueil">
            <Home size={20} /><span>Accueil</span>
          </button>
          <button className={view === 'lesson' ? 'active' : ''} onClick={() => setView('lesson')} title="Cours">
            <BookOpen size={20} /><span>Cours</span>
          </button>
          <button className={view === 'downloads' ? 'active' : ''} onClick={() => openDownloads(view)} title="Téléchargements hors-ligne">
            <Download size={20} /><span>Hors-ligne</span>
          </button>
          <button className={view === 'progress' ? 'active' : ''} onClick={() => setView('progress')} title="Progrès">
            <TrendingUp size={20} /><span>Progrès</span>
          </button>
          <button className={view === 'settings' ? 'active' : ''} onClick={() => setView('settings')} title="Paramètres">
            <Settings size={20} /><span>Paramètres</span>
          </button>
        </nav>
        <div className="sidebar-footer">
          <div className="sidebar-streak">
            <span className="eyebrow">Série active</span>
            <strong>{streakCount} jours</strong>
            <div className="streak-dots" aria-hidden="true">
              {streakDays.map((on, i) => <i key={i} className={on ? 'on' : ''} />)}
            </div>
          </div>
          <button className="sidebar-profile" onClick={() => openProfile(view)}>
            <span className="avatar">{avatarSrc ? <img src={avatarSrc} alt="" /> : displayInitial}</span>
            <span>
              <strong>{displayName}</strong>
              <small>{user ? 'Compte synchronisé' : 'Mode hors ligne'}</small>
            </span>
          </button>
          <button className="sidebar-toggle" onClick={() => setSidebarOpen(v => !v)} aria-label={sidebarOpen ? 'Réduire la barre latérale' : 'Étendre la barre latérale'}>
            <ChevronLeft size={16} />
            <span>{sidebarOpen ? 'Réduire' : 'Étendre'}</span>
          </button>
        </div>
      </aside>
    )}
    {view !== 'landing' && !previewFullscreen && (
      <header className={'app-header' + (hasDesktopSidebar ? ' with-sidebar' : '') + (hasDesktopSidebar && !sidebarOpen ? ' sidebar-collapsed' : '')} role="banner">
        {hasDesktopSidebar && (
          <div className="app-header-brand">
            {sidebarOpen ? (
              <img className="brand-lockup" src={dark ? '/brand/shift180-identite/shift180-logo-horizontal-white.svg' : '/brand/shift180-identite/shift180-logo-horizontal-dark.svg'} alt="Shift180" />
            ) : (
              <img className="brand-symbol" src={dark ? '/brand/shift180-identite/shift180-symbole-v3-white.svg' : '/brand/shift180-identite/shift180-symbole-v3-dark.svg'} alt="Shift180 — monogramme" />
            )}
          </div>
        )}
        <div className="app-header-side app-header-left">
          {!hasDesktopSidebar && headerShowsBrand ? (
            <div className="app-brand">
              <img className="brand-lockup" src={dark ? '/brand/shift180-identite/shift180-logo-horizontal-white.svg' : '/brand/shift180-identite/shift180-logo-horizontal-dark.svg'} alt="Shift180" />
            </div>
          ) : !hasDesktopSidebar && headerShowsBack ? (
            <button className="app-back" onClick={() => {
              if (view === 'lesson') setView('home')
              else if (view === 'progress') setView('home')
              else if (view === 'profile') returnFromProfile()
              else if (view === 'auth') setView(authFrom)
              else if (view === 'credits') returnFromCredits()
              else if (view === 'report') returnFromReport()
              else if (view === 'downloads') returnFromDownloads()
              else setView('home')
            }}><ChevronLeft size={16}/> RETOUR</button>
          ) : null}
        </div>
        <div className={`app-header-title${view === 'home' ? ' title-home' : ''}`}>
          {view === 'lesson' ? <>JOUR {String(day).padStart(3, '0')}<span> / 180</span></>
            : view === 'progress' ? 'PROGRÈS'
            : view === 'settings' ? 'PARAMÈTRES'
              : view === 'downloads' ? 'HORS-LIGNE'
                : view === 'profile' ? 'PROFIL'
                  : view === 'auth' ? (authMode === 'signup' ? 'INSCRIPTION' : 'CONNEXION')
                    : view === 'credits' ? 'CRÉDITS'
                      : view === 'report' ? 'SIGNALEMENT'
                        : 'SHIFT180'}
        </div>
        <div className="app-header-side app-header-right">
          {view === 'home' ? (
            <>
              <button className="profile-pill" onClick={() => setView('profile')}>{user ? <>{(avatarUrl || user.user_metadata?.avatar_url || user.user_metadata?.picture) ? <img className="profile-avatar" src={avatarUrl || user.user_metadata?.avatar_url || user.user_metadata?.picture || ''} alt="" /> : <UserRound size={15}/>}<span>{user.user_metadata?.full_name || user.email}</span></> : <><span className="offline-dot"/> OFFLINE</>}</button>
            </>
          ) : view === 'lesson' ? (
            <div className="lesson-tools" aria-label="Options de lecture">
              {isDesktop && courseMode === 'reading' && <button className="lesson-nav-toggle" onClick={() => setLessonNavOpen(v => !v)} aria-label={lessonNavOpen ? 'Masquer la navigation' : 'Afficher la navigation'} title={lessonNavOpen ? 'Masquer la navigation' : 'Afficher la navigation'}><BookOpen size={16}/><span>{lessonNavOpen ? 'Masquer' : 'Navigation'}</span></button>}
              <button className="theme-fixed" onClick={toggleTheme} aria-label="Changer le thème" title="Changer le thème">{dark ? <Sun size={17}/> : <Moon size={17}/>}</button><button className="text-size-button" onClick={() => setLessonTextSize(size => Math.max(0, size - 1))} disabled={lessonTextSize === 0} aria-label="Diminuer la taille du texte" title="Diminuer le texte"><Minimize2 size={16}/></button><button className="text-size-button" onClick={() => setLessonTextSize(size => Math.min(4, size + 1))} disabled={lessonTextSize === 4} aria-label="Augmenter la taille du texte" title="Agrandir le texte"><Maximize2 size={16}/></button>
            </div>
          ) : (
            <button className="app-theme" onClick={toggleTheme} aria-label="Changer le thème" title="Changer le thème">{dark ? <Sun size={16}/> : <Moon size={16}/>}</button>
          )}
        </div>
      </header>
    )}
    {view === 'landing' && <section className="landing">
      <header className="top"><a className="brand global-brand" href="https://enflesh.pages.dev" target="_blank" rel="noreferrer"><img src={dark ? '/brand/shift180-identite/shift180-logo-horizontal-white.svg' : '/brand/shift180-identite/shift180-logo-horizontal-dark.svg'} alt="Shift180" /></a><span>PROJET 001 · 2026—</span></header>
      <div className="landing-grid"><div><h1>180 jours.<br/><em>Un changement.</em></h1><p className="eyebrow">SYSTÈME D’APPRENTISSAGE</p><p className="landing-copy">Un jour / Une leçon / Un aimant.<br/>Un parcours d’apprentissage construit par Enflesh.</p><div className="landing-links"><a href="https://github.com/ENFLESHHQ/Shift180" target="_blank" rel="noreferrer"><Github size={16}/> DÉPÔT DU PROJET</a><a href="https://github.com/ENFLESHHQ" target="_blank" rel="noreferrer">GITHUB ENFLESH </a><a href="https://enflesh.pages.dev" target="_blank" rel="noreferrer">ENFLESH </a><button onClick={() => openCredits('landing')}>CRÉDITS </button></div></div><div className="entry-panel"><small>CHOISIR UN MODE</small><button className="entry" onClick={() => setOfflineInfo(true)}><span>01</span><strong>Continuer hors ligne</strong><ChevronLeft className="entry-arrow" size={18}/></button><button className="entry" onClick={chooseAccount}><span>02</span><strong>Synchroniser avec un compte</strong><ChevronLeft className="entry-arrow" size={18}/></button><p>Ta progression locale peut être conservée lors du passage au compte.</p></div></div>
      <footer><span>Shift180 par Enflesh</span><span>Un jour / Une leçon / Un aimant</span><span>180</span></footer>
    </section>}
    {view === 'home' && <>
      <section className="home-today">
        <article className="home-today-main">
          <h1>{total === 0 ? <>Commence par une <em>leçon.</em></> : todayLessonLocked ? <>Reviens <em>demain.</em></> : <>On avance <em>?</em></>}</h1>
          <span className="pill accent">{todayLessonLocked ? <>Dernière leçon · Jour {String(todayLessonDay).padStart(3, '0')}</> : <>Aujourd'hui · Jour {String(todayLessonDay).padStart(3, '0')}</>}</span>
          <p>{todayLessonLocked ? <>Le jour {String(currentDay).padStart(3, '0')} s'ouvrira demain. En attendant, tu peux revoir le jour {String(todayLessonDay).padStart(3, '0')}.</> : <>Le jour {String(todayLessonDay).padStart(3, '0')} t'attend. Une notion claire, un exemple, puis tu pratiques. Tu peux revenir en arrière à tout moment.</>}</p>
          <div className="home-today-meta">
            <span>25 min environ</span>
            <span><CalendarIcon size={14} /> Mois {String(Math.min(6, Math.ceil(todayLessonDay / 30))).padStart(2, '0')}</span>
            <span><Check size={14} /> {total} / 180 validés</span>
          </div>
          <div className="home-today-actions">
            <button className="primary" onClick={() => { setDay(todayLessonDay); setView('lesson') }}>
              {total === 0 ? 'Commencer le jour 1' : todayLessonLocked ? `Revoir le jour ${String(todayLessonDay).padStart(3, '0')}` : 'Continuer la leçon'} <ArrowRight size={16} />
            </button>
            <button className="text-button" onClick={() => setMonthView(true)}>Voir le programme</button>
          </div>
        </article>
        <aside className="home-today-visual">
          <div className="progress-ring" role="img" aria-label={`${total} jours validés sur 180`}>
            <svg viewBox="0 0 120 120" aria-hidden="true">
              <circle className="ring-track" cx="60" cy="60" r="50" />
              {total > 0 && <circle className="ring-value" cx="60" cy="60" r="50" style={{ strokeDasharray: ringCircumference, strokeDashoffset: ringOffset }} />}
            </svg>
            <div className="ring-label">
              <strong>{String(total).padStart(3, '0')}</strong>
              <small>jours validés</small>
            </div>
          </div>
          <div className="meta">
            <strong>{streakCount > 0 ? `${streakCount} jours de suite` : 'Ta première série commence ici'}</strong>
            <span>{miniGraph.calendarStreak > 0 ? `${miniGraph.calendarStreak} jours calendaires actifs` : 'Un jour à la fois'}</span>
          </div>
        </aside>
      </section>
      <div className="section"><h2>Parcours</h2><small>06 MOIS / 180 JOURS</small></div><div className="months">{Array.from({ length: 6 }, (_, i) => { const m = i + 1, count = done.filter(n => Math.ceil(n / 30) === m).length; return <button className={month === m ? 'month active' : 'month'} key={m} onClick={() => { setMonth(m); setMonthView(true) }}><span className="number">0{m}</span><span>Mois {m}</span><small className="month-description">{monthDescriptions[m - 1]}</small><small className="month-count">{String(count).padStart(2, '0')} / 30</small><div className="bar"><i style={{ width: count / 30 * 100 + '%' }}/></div></button> })}</div>
      <div className="section days"><h2>{monthView ? 'Mois ' + month : 'Semaine en cours'}</h2><div className="view-switch"><button className={!monthView ? 'selected' : ''} onClick={() => setMonthView(false)}>SEMAINE</button><button className={monthView ? 'selected' : ''} onClick={() => setMonthView(true)}>TOUT LE MOIS</button></div></div><div className="days">{visibleDays.map(n => <button key={n} className={'day ' + (done.includes(n) ? 'done ' : '') + (canAccessCourseDay(n, done, completionDates) ? 'unlocked ' : '') + (n === currentDay ? 'current' : '')} aria-disabled={!canAccessCourseDay(n, done, completionDates, courseDate)} onClick={() => { if (canAccessCourseDay(n, done, completionDates, courseDate)) { setDay(n); setView('lesson') } else { setLockedDayNotice(n) } }}><span>{String(n).padStart(3, '0')}</span><small>{done.includes(n) ? 'VALIDÉ' : canAccessCourseDay(n, done, completionDates) ? 'JOUR' : 'VERROUILLÉ'}</small>{done.includes(n) ? <Check size={14}/> : !canAccessCourseDay(n, done, completionDates) ? <LockKeyhole size={14}/> : null}</button>)}</div>
    </>}
    {view === 'progress' && (
      <section className="lesson progress-page">
        <h1>Progrès<em>.</em></h1>
        <p className="eyebrow">ENFLESH / PARCOURS</p>
        <div className="progress-layout">
          <article className="progress-card">
            <div className="progress-card-head">
              <span className="pill accent">Courbe d’évolution</span>
              <strong>{total} / 180 jours validés</strong>
            </div>
            <svg viewBox="0 0 520 160" role="img" aria-label="Courbe d’évolution détaillée">
              <defs>
                <linearGradient id="detail-graph-fill" x1="0" y1="0" x2="0" y2="1">
                  <stop offset="0%" stopColor="var(--ef-text)" stopOpacity=".45"/>
                  <stop offset="100%" stopColor="var(--ef-text)" stopOpacity="0"/>
                </linearGradient>
              </defs>
              <g stroke="currentColor" strokeOpacity=".12" strokeWidth="1" strokeDasharray="3 5">
                <line x1="6" y1="50" x2="514" y2="50"/>
                <line x1="6" y1="80" x2="514" y2="80"/>
                <line x1="6" y1="110" x2="514" y2="110"/>
              </g>
              <line x1="6" y1="141" x2="514" y2="141" stroke="currentColor" strokeOpacity=".3"/>
              <path d={detailGraph.areaPath} fill="url(#detail-graph-fill)"/>
              <path d={detailGraph.path} fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinejoin="round" strokeLinecap="round"/>
              {activeDetailPoints.map((pt, idx) => <circle key={idx} cx={pt.x} cy={pt.y} r="4" fill="currentColor" opacity=".9"><title>{`${pt.label} : ${pt.total} validé(s) (+${pt.added})`}</title></circle>)}
              {detailLastPoint && total > 0 && <>
                <circle cx={detailLastPoint.x} cy={detailLastPoint.y} r="12" fill="var(--ef-text)" opacity=".22"/>
                <circle cx={detailLastPoint.x} cy={detailLastPoint.y} r="5.5" fill="var(--ef-text)" stroke="currentColor" strokeWidth="1.6"/>
              </>}
            </svg>
            <div className="graph-modal-axis"><span>{detailGraph.startLabel}</span><span>{detailGraph.endLabel}</span></div>
          </article>
          <aside className="progress-side">
            <div className="progress-stat-card"><small>Série active</small><strong>{detailGraph.calendarStreak} j</strong><span>jours calendaires actifs</span></div>
            <div className="progress-stat-card"><small>Aujourd’hui</small><strong>+{detailGraph.todayCount}</strong><span>jour(s) validé(s)</span></div>
            <div className="progress-stat-card"><small>Parcours</small><strong>{consecutive} / 180</strong><span>jours consécutifs</span><div className="bar"><i style={{ width: total / 180 * 100 + '%' }}/></div></div>
            <button className="primary progress-home-btn" onClick={() => setView('home')}>Retour à l’accueil</button>
          </aside>
        </div>
      </section>
    )}
    {view === 'lesson' && (
    <section className={`lesson lesson-text-size-${lessonTextSize} ${previewFullscreen ? 'preview-fullscreen' : ''} ${courseMode === 'ide' ? 'ide-mode' : ''}`}>
      {isDesktop ? (
        <div className={'lesson-content-wrapper' + (lessonNavOpen ? ' with-aside' : '')}>
          <main className="lesson-main">
            <div className="course-switch"><button className={courseMode === 'reading' ? 'selected' : ''} onClick={() => setCourseMode('reading')}>LECTURE</button><button className={courseMode === 'ide' ? 'selected' : ''} onClick={() => setCourseMode('ide')}>IDE</button></div>
            <h1>Leçon <em>{String(day).padStart(3, '0')}</em></h1>
            {!dayAccessible ? <div className="lesson-locked"><LockKeyhole size={22}/><h2>Leçon verrouillée</h2><p>Valide le jour précédent pour ouvrir immédiatement la leçon suivante.</p></div> : courseMode === 'reading' ? (
              <article>
                <small>LECTURE / 01</small>
                {lessonLoading && (
                  <div className="lesson-loading" role="status" aria-live="polite">
                    <span className="ef-loader" aria-hidden="true"><span /><span /></span>
                    <p>Chargement de la leçon…</p>
                  </div>
                )}
                {!lessonLoading && lessonData && (
                  <>
                    <h2>{lessonData.title}</h2>
                    {lessonData.summary && !/^Cours détaillé du jour \d+, importé depuis Shift180 personnel\.$/.test(lessonData.summary) && <p>{lessonData.summary}</p>}
                    {lessonHtml ? <div className="lesson-rich-content">{renderSafeLessonHtml(lessonHtml, lessonGlossary, setGlossaryTerm)}</div> : lessonBlocks.map((block, index) => {
                      if (block.type === 'heading' && block.text) return <h3 key={index}>{block.text}</h3>;
                      if (block.type === 'list' && block.items) return <ul key={index}>{block.items.map((item, itemIndex) => <li key={itemIndex}>{renderInlineMarkup(item, `${index}-${itemIndex}`)}</li>)}</ul>;
                      if (block.type === 'definition' && block.term && block.definition) return <p key={index}><button className="glossary-word" onClick={() => setGlossaryTerm({ term: block.term!, definition: block.definition! })}>{block.term}</button></p>;
                      if (block.text) return <p key={index}>{renderGlossaryText(block.text, block.terms || [], setGlossaryTerm)}</p>;
                      return null;
                    })}
                    
                    {lessonVideoSection}
                    {lessonVideos.length === 0 && lessonData.video_url && <p className="lesson-video-fallback"><a className="youtube-button" href={lessonData.video_url} target="_blank" rel="noreferrer"><ExternalLink size={16}/><span>Ouvrir la vidéo</span></a></p>}
                    {lessonData.checklist.length > 0 && (
                      <div className="lesson-checklist">
                        <small>POINTS DE VALIDATION</small>
                        {lessonData.checklist.map(item => (
                          <label className="lesson-check-item" key={item.position}>
                            <input type="checkbox" checked={!!checkedChecklist[item.position]} onChange={() => toggleChecklistItem(item.position)}/>
                            <span>{renderInlineMarkup(item.label, String(item.position))}</span>
                          </label>
                        ))}
                      </div>
                    )}
                    <div className="lesson-completion">
                      {!dayAccessible && <p>Le jour {String(day).padStart(3, '0')} se débloquera le lendemain de la validation du jour précédent.</p>}
                      <button type="button" disabled={done.includes(day) || !dayAccessible || !checklistComplete} onClick={() => mark(day)}>{done.includes(day) ? 'JOUR VALIDÉ' : 'VALIDER LE JOUR'}</button>
                    </div>
                  </>
                )}
              </article>
            ) : (
              <div className="ide-grid">
                <div className="editor">
                  <div className="editor-bar"><span>ÉDITEUR</span><button className="run-btn" onClick={() => runCode()} aria-label="Exécuter le code"><Play size={14}/><span>Exécuter</span></button></div>
                  <textarea value={code} onChange={e => setCode(e.target.value)} placeholder="// Ton espace de pratique" spellCheck="false" />
                </div>
                <div className="preview">
                  <div className="preview-body">
                    {previewContent ? (
                      <>
                        <iframe 
                          srcDoc={previewContent}
                          style={{ width: '100%', height: '100%', border: 'none', background: 'white' }}
                          title="Aperçu du code"
                        />
                        <div className="preview-toolbar">
                          {previewFullscreen ? (
                            <button onClick={() => setPreviewFullscreen(false)} className="preview-expand preview-fullscreen-close"><Minimize2 size={14}/><span>Quitter le plein écran</span></button>
                          ) : (
                            <button onClick={() => setPreviewFullscreen(true)} className="preview-expand preview-fullscreen-btn"><Maximize2 size={14}/><span>Plein écran</span></button>
                          )}
                        </div>
                      </>
                    ) : (
                      <>
                        <div className="preview-toolbar">
                          <div className="preview-toolbar">
                    {previewFullscreen ? <button onClick={() => setPreviewFullscreen(false)} className="preview-expand preview-fullscreen-close"><Minimize2 size={14}/><span>Quitter le plein écran</span></button> : <button onClick={() => setPreviewFullscreen(true)} className="preview-expand preview-fullscreen-btn"><Maximize2 size={14}/><span>Plein écran</span></button>}
                  </div>
                        </div>
                        {lessonData && lessonData.starter_code && !code.trim() ? <p>{lessonData.starter_code}</p> : <p>Résultat de l'exécution…</p>}
                      </>
                    )}
                  </div>
                  <div className="console"><small>CONSOLE</small>{consoleLogs.length > 0 ? consoleLogs.map((log, i) => <p key={i}>{log.level.toUpperCase()}: {log.message}</p>) : <p>{consoleMessage}</p>}</div>
                </div>
              </div>
            )}
          </main>
          {courseMode === 'reading' && lessonNavOpen && (
            <aside className="lesson-aside" aria-label="Navigation du cours">
              <nav className="lesson-nav" aria-label="Jours du mois">
                <h3>Navigation</h3>
                <div className="lesson-nav-list">
                  {visibleDays.map(n => (
                    <button key={n} className={'lesson-nav-item ' + (done.includes(n) ? 'done ' : '') + (n === day ? 'active' : '')} aria-disabled={!canAccessCourseDay(n, done, completionDates, courseDate)} onClick={() => { if (canAccessCourseDay(n, done, completionDates, courseDate)) setDay(n); else setLockedDayNotice(n) }}>
                      <span className="day-num">{String(n).padStart(3, '0')}</span>
                      <span className="day-status">{done.includes(n) ? '✓ Validé' : canAccessCourseDay(n, done, completionDates, courseDate) ? 'Jour' : 'Verrouillé'}</span>
                    </button>
                  ))}
                </div>
              </nav>
              <div className="lesson-progress-card">
                <h3>Progression</h3>
                <div className="lesson-progress-stat"><span>Jours validés</span><strong>{String(total).padStart(3, '0')}</strong></div>
                <div className="lesson-progress-stat"><span>Mois actuel</span><strong>{String(Math.min(6, Math.floor(total / 30) + 1)).padStart(2, '0')} / 06</strong></div>
                <div className="lesson-progress-stat"><span>Série</span><strong>{consecutive} jours</strong></div>
              </div>
            </aside>
          )}
        </div>
      ) : (
    <div className="lesson-mobile">
      <div className="course-switch"><button className={courseMode === 'reading' ? 'selected' : ''} onClick={() => setCourseMode('reading')}>LECTURE</button><button className={courseMode === 'ide' ? 'selected' : ''} onClick={() => setCourseMode('ide')}>IDE</button></div>
      <h1>Leçon <em>{String(day).padStart(3, '0')}</em></h1>
      {!dayAccessible ? <div className="lesson-locked"><LockKeyhole size={22}/><h2>Leçon verrouillée</h2><p>Valide le jour précédent. Le jour suivant se débloque le lendemain.</p></div> : courseMode === 'reading' ? (
        <article>
          <small>LECTURE / 01</small>
          {lessonLoading && (
            <div className="lesson-loading" role="status" aria-live="polite">
              <span className="ef-loader" aria-hidden="true"><span /><span /></span>
              <p>Chargement de la leçon…</p>
            </div>
          )}
          {!lessonLoading && lessonData && (
            <>
              <h2>{lessonData.title}</h2>
              {lessonData.summary && !/^Cours détaillé du jour \d+, importé depuis Shift180 personnel\.$/.test(lessonData.summary) && <p>{lessonData.summary}</p>}
              {lessonHtml ? <div className="lesson-rich-content">{renderSafeLessonHtml(lessonHtml, lessonGlossary, setGlossaryTerm)}</div> : lessonBlocks.map((block, index) => {
                if (block.type === 'heading' && block.text) return <h3 key={index}>{block.text}</h3>;
                if (block.type === 'list' && block.items) return <ul key={index}>{block.items.map((item, itemIndex) => <li key={itemIndex}>{renderInlineMarkup(item, `${index}-${itemIndex}`)}</li>)}</ul>;
                if (block.type === 'definition' && block.term && block.definition) return <p key={index}><button className="glossary-word" onClick={() => setGlossaryTerm({ term: block.term!, definition: block.definition! })}>{block.term}</button></p>;
                if (block.text) return <p key={index}>{renderGlossaryText(block.text, block.terms || [], setGlossaryTerm)}</p>;
                return null;
              })}
              
              {lessonVideoSection}
              {lessonVideos.length === 0 && lessonData.video_url && <p className="lesson-video-fallback"><a className="youtube-button" href={lessonData.video_url} target="_blank" rel="noreferrer"><ExternalLink size={16}/><span>Ouvrir la vidéo</span></a></p>}
              {lessonData.checklist.length > 0 && (
                <div className="lesson-checklist">
                  <small>POINTS DE VALIDATION</small>
                  {lessonData.checklist.map(item => (
                    <label className="lesson-check-item" key={item.position}>
                      <input type="checkbox" checked={!!checkedChecklist[item.position]} onChange={() => toggleChecklistItem(item.position)}/>
                      <span>{renderInlineMarkup(item.label, String(item.position))}</span>
                    </label>
                  ))}
                </div>
              )}
              <div className="lesson-completion">
                {!dayAccessible && <p>Le jour {String(day).padStart(3, '0')} se débloquera le lendemain de la validation du jour précédent.</p>}
                <button type="button" disabled={done.includes(day) || !dayAccessible || !checklistComplete} onClick={() => mark(day)}>{done.includes(day) ? 'JOUR VALIDÉ' : 'VALIDER LE JOUR'}</button>
              </div>
            </>
          )}
        </article>
      ) : (
        <div className="ide-grid">
          <div className="editor">
            <div className="editor-bar"><span>ÉDITEUR</span><button className="run-btn" onClick={() => runCode()} aria-label="Exécuter le code"><Play size={14}/><span>Exécuter</span></button></div>
            <textarea value={code} onChange={e => setCode(e.target.value)} placeholder="// Ton espace de pratique" spellCheck="false" />
          </div>
          <div className="preview">
            <div className="preview-body">
              {previewContent ? (
                <>
                  <iframe srcDoc={previewContent} title="Aperçu du code" />
                  <div className="preview-toolbar">
                    {previewFullscreen ? (
                      <button onClick={() => setPreviewFullscreen(false)} className="preview-expand preview-fullscreen-close"><Minimize2 size={14}/><span>Quitter le plein écran</span></button>
                    ) : (
                      <button onClick={() => setPreviewFullscreen(true)} className="preview-expand preview-fullscreen-btn"><Maximize2 size={14}/><span>Plein écran</span></button>
                    )}
                  </div>
                </>
              ) : (
                <>
                  {previewFullscreen ? <button onClick={() => setPreviewFullscreen(false)} className="preview-expand preview-fullscreen-close"><Minimize2 size={14}/><span>Quitter le plein écran</span></button> : <button onClick={() => setPreviewFullscreen(true)} className="preview-expand preview-fullscreen-btn"><Maximize2 size={14}/><span>Plein écran</span></button>}
                  {lessonData && lessonData.starter_code && !code.trim() ? <p>{lessonData.starter_code}</p> : <p>Résultat de l'exécution…</p>}
                </>
              )}
            </div>
            <div className="console"><small>CONSOLE</small>{consoleLogs.length > 0 ? consoleLogs.map((log, i) => <p key={i}>{log.level.toUpperCase()}: {log.message}</p>) : <p>{consoleMessage}</p>}</div>
          </div>
        </div>
      )}
    </div>
  )}
</section>)}
    {view === 'auth' && <section className="lesson"><h1>{authMode === 'signup' ? 'Créer un compte' : 'Connexion'}<em>.</em></h1><p className="eyebrow">COMPTE ENFLESH</p><article className="auth-card">{authMode === 'signup' && <div className="email-start">PARCOURS E-MAIL · ÉTAPE {authStep} / 4</div>}{authMode === 'signup' ? <form className="auth-form" noValidate onSubmit={submitAuth}><small>ÉTAPE {authStep} / 4</small>{authStep === 1 && <label>Nom et prénom<input required autoComplete="name" value={fullName} onChange={e => { setFullName(e.target.value); setAuthMessage('') }}/></label>}{authStep === 2 && <label>Adresse e-mail<input type="text" inputMode="email" autoComplete="email" value={email} onChange={e => { setEmail(e.target.value); setAuthMessage('') }}/></label>}{authStep === 3 && <><label>Mot de passe<input type="password" required minLength={6} autoComplete="new-password" value={password} onChange={e => { setPassword(e.target.value); setAuthMessage('') }}/></label><label>Confirmer le mot de passe<input type="password" required minLength={6} value={confirmPassword} onChange={e => { setConfirmPassword(e.target.value); setAuthMessage('') }}/></label></>}{authStep === 4 && <p>Tout y est, accéder. Ton compte conservera ta progression et la synchronisera entre tes appareils.</p>}<button className="primary" disabled={busy}>{busy ? 'EN COURS…' : authStep < 4 ? 'CONTINUER' : 'TOUT Y EST, ACCÉDER'}</button></form> : <form className="auth-form" noValidate onSubmit={submitAuth}><label>Adresse e-mail<input type="text" inputMode="email" autoComplete="email" value={email} onChange={e => { setEmail(e.target.value); setAuthMessage('') }}/></label><label>Mot de passe<input type="password" required autoComplete="current-password" value={password} onChange={e => setPassword(e.target.value)}/></label><button className="primary" disabled={busy}>{busy ? 'EN COURS…' : 'SE CONNECTER'}</button></form>}{authMessage && <p role="status" className="auth-message">{authMessage}</p>}<div className="provider-list"><small>OU CONTINUER AVEC</small><button onClick={() => void providerLogin('google')}><ExternalLink size={15}/> GOOGLE</button><button onClick={() => void providerLogin('github')}><Github size={15}/> GITHUB</button></div><button className="text-button" onClick={() => { setAuthMode(authMode === 'login' ? 'signup' : 'login'); setAuthStep(1); setAuthMessage('') }}>{authMode === 'login' ? 'Créer un compte par e-mail' : 'Déjà un compte ? Se connecter'}</button></article></section>}
    {view === 'profile' && <section className="lesson"><h1>Profil<em>.</em></h1><p className="eyebrow">ESPACE PERSONNEL</p><article className="profile-card"><div className="avatar">{(avatarUrl || user?.user_metadata?.avatar_url || user?.user_metadata?.picture) ? <img src={avatarUrl || user?.user_metadata?.avatar_url || user?.user_metadata?.picture || ''} alt="" /> : user?.user_metadata?.full_name?.slice(0,1) || user?.email?.slice(0,1) || 'S'}</div><h2>{user?.user_metadata?.full_name || user?.email || 'Utilisateur hors ligne'}</h2>{user && <label className="avatar-upload">CHANGER LA PHOTO<input type="file" accept="image/jpeg,image/png,image/webp" onChange={uploadAvatar} disabled={busy}/></label>}{user && <><button className="text-button" onClick={() => { setProfileName(user.user_metadata?.full_name || ''); setProfileEdit(v => !v); setAuthMessage('') }}>{profileEdit ? 'ANNULER' : 'MODIFIER LE PROFIL'}</button>{profileEdit && <form className="auth-form profile-edit" noValidate onSubmit={saveProfile}><label>Nom complet<input required value={profileName} onChange={e => { setProfileName(e.target.value); setAuthMessage('') }}/></label><button className="primary" disabled={busy}>{busy ? 'EN COURS…' : 'ENREGISTRER'}</button></form>}</>}<p>Statut de sauvegarde : <strong>{user ? 'Synchronisation par compte' : 'Cache local / Offline'}</strong></p>{!user && <button className="primary profile-signin" onClick={chooseAccount}>SE CONNECTER À UN COMPTE</button>}{user && <><p>Adresse : {user.email}</p><p>Authentification : {user.app_metadata?.provider || 'Compte Enflesh'}</p><button className={'primary link-provider ' + (hasProvider('google') ? 'provider-linked' : '')} disabled={busy || hasProvider('google')} onClick={() => void providerLogin('google', true)}>{hasProvider('google') ? 'GOOGLE LIÉ' : 'LIER GOOGLE'}</button><button className={'primary link-provider ' + (hasProvider('github') ? 'provider-linked' : '')} disabled={busy || hasProvider('github')} onClick={() => void providerLogin('github', true)}>{hasProvider('github') ? 'GITHUB LIÉ' : 'LIER GITHUB'}</button>{authMessage && <p className="auth-message">{authMessage}</p>}</>}{user && <button className="primary profile-signout" onClick={() => void supabase?.auth.signOut()}><LogOut size={16}/> SE DÉCONNECTER</button>}<button className="text-button" onClick={() => setView('settings')}>PARAMÈTRES DU COMPTE</button></article></section>}
    {view === 'settings' && <section className="settings-view">
  {(isDesktop || isTablet) ? (
    <div className="settings-container">
      <nav className="settings-sidebar" aria-label="Catégories de paramètres">
        <button className={settingsCategory === 'general' ? 'active' : ''} onClick={() => setSettingsCategory('general')}>
          <span>Général</span>
        </button>
        <button className={settingsCategory === 'appearance' ? 'active' : ''} onClick={() => setSettingsCategory('appearance')}>
          <span>Apparence</span>
        </button>
        <button className={settingsCategory === 'connections' ? 'active' : ''} onClick={() => setSettingsCategory('connections')}>
          <span>Connexions</span>
        </button>
        <button className="settings-nav-exit" onClick={() => openProfile('settings')}>
          <span>Profil</span>
        </button>
        <button className={settingsCategory === 'about' ? 'active' : ''} onClick={() => setSettingsCategory('about')}>
          <span>À propos</span>
        </button>
      </nav>
      <div className="settings-content">
        <header className="settings-header"><h1>Paramètres</h1></header>
        {settingsCategory === 'general' && <SettingsGeneral />}
        {settingsCategory === 'appearance' && <SettingsAppearance />}
        {settingsCategory === 'connections' && <SettingsConnections />}
        {settingsCategory === 'about' && <SettingsAbout />}
      </div>
    </div>
  ) : (
    <article className="settings-mobile">
      <h1>Paramètres<em>.</em></h1>
      <SettingsGeneral />
      <SettingsAppearance />
      <SettingsConnections />
      <SettingsProfile />
      <SettingsAbout />
    </article>
  )}
</section>}{view === 'report' && <section className="lesson report-page"><h1>{language === 'fr' ? 'Signaler un problème' : 'Report a problem'}<em>.</em></h1><p className="eyebrow">ENFLESH / CONTACT</p><article><p>{language === 'fr' ? 'Décris le problème rencontré. Tu peux joindre une capture d’écran ; elle sera envoyée directement par e-mail et ne sera pas enregistrée dans Shift180.' : 'Describe the issue. You can attach a screenshot; it will be sent directly by email and will not be stored in Shift180.'}</p><form className="auth-form" noValidate onSubmit={submitReport}><label className="report-honeypot" aria-hidden="true">Website<input tabIndex={-1} autoComplete="off" value={reportWebsite} onChange={e => setReportWebsite(e.target.value)}/></label><label>{language === 'fr' ? 'Nom' : 'Name'}<input required type="text" autoComplete="name" placeholder={language === 'fr' ? 'Ton nom' : 'Your name'} value={reportName} onChange={e => { setReportName(e.target.value); setReportStatus('') }}/></label><label>{language === 'fr' ? 'Adresse e-mail' : 'Email address'}<input required type="email" inputMode="email" autoComplete="email" placeholder={language === 'fr' ? 'ton@email.com' : 'you@email.com'} value={reportEmail} onChange={e => { setReportEmail(e.target.value); setReportStatus('') }}/></label><label>{language === 'fr' ? 'Description du problème' : 'Issue description'}<textarea required rows={6} placeholder={language === 'fr' ? 'Explique ce qui ne fonctionne pas…' : 'Describe what went wrong…'} value={reportText} onChange={e => { setReportText(e.target.value); setReportStatus('') }}/></label><div className="report-upload"><span className="report-upload-label">{language === 'fr' ? 'CAPTURE D’ÉCRAN (FACULTATIF)' : 'SCREENSHOT (OPTIONAL)'}</span><label className="report-file-picker" htmlFor="report-screenshot"><span>{language === 'fr' ? 'AJOUTER UNE CAPTURE' : 'ADD SCREENSHOT'}</span><input key={reportImage?.name || 'empty'} id="report-screenshot" type="file" accept="image/png,image/jpeg,image/webp" onChange={e => { setReportImage(e.target.files?.[0] || null); setReportStatus('') }}/></label>{reportImage ? <div className="report-file"><span>{reportImage.name} · {Math.round(reportImage.size / 1024)} Ko</span><button type="button" className="text-button" onClick={() => setReportImage(null)}>{language === 'fr' ? 'RETIRER' : 'REMOVE'}</button></div> : <small className="report-file-empty">{language === 'fr' ? 'Aucune capture ajoutée' : 'No screenshot attached'}</small>}</div><button className="primary" disabled={busy}>{busy ? (language === 'fr' ? 'ENVOI…' : 'SENDING…') : (language === 'fr' ? 'ENVOYER LE SIGNALEMENT' : 'SEND REPORT')}</button></form>{reportStatus && <p role="status" className="auth-message">{reportStatus}</p>}</article></section>}
    {view === 'credits' && (
      <section className="lesson credits-page">
        <h1>Crédits &amp; remerciements<em>.</em></h1>
        <p className="eyebrow">ENFLESH / PROJET 001</p>
        <article className="credits-content">
          <section className="credits-section">
            <h2>
              <Design className="credits-icon" size={24} />
              Création &amp; conception
            </h2>
            <div className="credits-person">
              <div className="credits-avatar"><img src={dark ? '/bibliotheque/01-logos/enflesh-monogramme-negatif.svg' : '/bibliotheque/01-logos/enflesh-monogramme-positif.svg'} alt="Enflesh — monogramme" /></div>
              <div>
                <b>Enflesh / Shift180</b>
                <small>Design, contenu pédagogique et code de la plateforme, portés par la collective Enflesh.</small>
                <span className="credits-chip credits-chip-mint">Auteur &amp; développeur</span>
              </div>
            </div>
          </section>

          <section className="credits-section">
            <h2>
              <BookOpen className="credits-icon" size={24} />
              Auteurs des supports pédagogiques
            </h2>
            <div className="credits-person">
              <div className="credits-avatar credits-avatar-svg">
                <Layers size={32} />
              </div>
              <div>
                <b>KITOKO Roland</b>
                <small><b>Architecte solutions chez CIRAS</b> — ingénieur en génie technique et enseignant. Auteur du <b>module Merise</b> (fiche d’introduction à la méthode d’analyse et de conception des systèmes d’information + cas pratique de modélisation fonctionnelle des flux) : son approche « comprendre qui échange quoi avec qui avant de coder » structure les mini-projets de la plateforme (jours 7 et 41–45).</small>
                <span className="credits-chip credits-chip-butter">Module Merise · CFI-CIRAS</span>
              </div>
            </div>
            <div className="credits-person">
              <div className="credits-avatar credits-avatar-svg">
                <School size={32} />
              </div>
              <div>
                <b>ILOKI-NGATSONGO Alphonse</b>
                <small>Ingénieur informatique, professeur et membre de l’administration du CFI-CIRAS. Auteur du <b>module WEB</b> (« Chapitre I : les instructions de base du langage HTML ») — le socle qui a servi à bâtir les jours 1 à 7 de la plateforme.</small>
                <span className="credits-chip credits-chip-peach">Module WEB · CFI-CIRAS</span>
              </div>
            </div>
            <div className="credits-person">
              <div className="credits-avatar credits-avatar-svg">
                <GridIcon size={32} />
              </div>
              <div>
                <b>Morel Garvey OYERE</b>
                <small>CFI-CIRAS. Auteur des supports du <b>module Algorithmique</b> (récursivité, tableaux, structures &amp; énumérations, chaînes de caractères, fichiers) — identifié via les métadonnées des documents.</small>
                <span className="credits-chip credits-chip-sky">Module Algorithmique</span>
              </div>
            </div>
            <div className="credits-person">
              <div className="credits-avatar credits-avatar-svg">
                <FileIcon size={32} />
              </div>
              <div>
                <b>Wikibooks</b>
                <small>Support « Programmation C++ (débutant) / Les tableaux de char » — à l’origine des exercices de chaînes de caractères transposés en JavaScript au jour 34 (palindrome, validation de format, conjugaison…). Licence CC BY-SA.</small>
                <span className="credits-chip credits-chip-butter">CC BY-SA</span>
              </div>
            </div>
          </section>

          <section className="credits-section">
            <h2>
              <Globe className="credits-icon" size={24} />
              Sources académiques d’inspiration
            </h2>
            <div className="credits-refs">
              <div className="credits-ref"><b>MDN Web Docs</b><small>Référence citée dans la quasi-totalité des leçons — le standard des développeurs web.</small></div>
              <div className="credits-ref"><b>OpenClassrooms</b><small>Cours « Écrivez du HTML5 et du CSS3 » et démarche de design responsive.</small></div>
              <div className="credits-ref"><b>Cisco NetAcad</b><small>Parcours JavaScript Essentials 1/2 — la rigueur des exercices progressifs.</small></div>
              <div className="credits-ref"><b>Merise</b><small>Méthode française d’analyse des systèmes d’information (années 1970) — la « séparation des préoccupations » structure l’approche projet.</small></div>
            </div>
          </section>

          <section className="credits-section">
            <h2>
              <Settings className="credits-icon" size={24} />
              Outils &amp; bibliothèques
            </h2>
            <div className="credits-refs">
              <div className="credits-ref"><b>Supabase JS v2</b><small>Authentification (email + Google + GitHub) et synchronisation de progression.</small></div>
              <div className="credits-ref"><b>Playwright</b><small>Tests end-to-end et QA visuelle pendant le développement.</small></div>
              <div className="credits-ref"><b>Jeu d’icônes Enflesh</b><small>45 icônes d’interface de la charte Enflesh, utilisées pour toute l’application.</small></div>
              <div className="credits-ref"><b>Outils F12</b><small>Le « professeur quotidien » des 180 jours — inspecteur, réseau, console.</small></div>
            </div>
            <div className="credits-note">
              <Info className="credits-icon" size={24} />
              Shift180 est publié sous licence <b>source-available non commerciale</b> — copie et usage personnel ou pédagogique autorisés avec attribution à Enflesh / Shift180. Les modifications doivent être proposées au dépôt d’origine. Le texte complet vit dans <a href="https://github.com/ENFLESHHQ/Shift180/blob/main/LICENSE" target="_blank" rel="noopener">LICENSE ↗</a>.
            </div>
          </section>

          <div className="credits-footer">
            <button className="credits-back-btn" onClick={returnFromCredits}><ChevronLeft size={14}/> {creditsFrom === 'settings' ? 'RETOUR AUX PARAMÈTRES' : 'RETOUR'}</button>
            <a href="https://github.com/ENFLESHHQ" target="_blank" rel="noopener noreferrer" className="credits-link">GITHUB ENFLESH →</a>
          </div>
        </article>
      </section>
    )}
    {view === 'downloads' && (
      <section className="lesson downloads-page">
        <h1>Téléchargements hors-ligne<em>.</em></h1>
        <p className="eyebrow">ENFLESH / PROJET 001</p>
        <article className="downloads-content">
          {storageQuota && (
            <div className="setting-row storage-row">
              <div className="storage-summary">
                <strong>Stockage utilisé</strong>
                <p>{Math.round(storageQuota.percentage)} % utilisé · {formatBytes(storageQuota.usage)} sur {formatBytes(storageQuota.quota)}</p>
                <div className="bar storage-bar"><i style={{ width: Math.min(100, storageQuota.percentage) + '%' }}/></div>
              </div>
              {storageQuota.percentage > 80
                ? <div className="switch"><button onClick={() => { void checkAndEvictIfNeeded().then(q => { if (q) setStorageQuota(q) }) }}>Nettoyer le cache</button></div>
                : <span className="storage-ok">Espace suffisant</span>}
            </div>
          )}
          <div className="setting-row">
            <div><strong>Cours disponibles hors-ligne</strong><p>{cachedDays.size} sur {allPublishedDays.length} leçon{allPublishedDays.length > 1 ? 's' : ''} téléchargé{allPublishedDays.length > 1 ? 's' : ''}.</p></div>
            <div className="switch">
              <button className="download-all-btn" onClick={() => void downloadAllLessons()} disabled={allPublishedDays.length === cachedDays.size || downloadingDays.size > 0}>
                {allPublishedDays.length === cachedDays.size ? 'Tout est téléchargé' : 'Tout télécharger'}
              </button>
              <button className="clear-all-btn" onClick={() => void clearAllLessons()} disabled={cachedDays.size === 0}>
                Tout supprimer
              </button>
            </div>
          </div>
          <div className="downloads-list">
            {allPublishedDays.map(day => {
              const isCached = cachedDays.has(day.day_number)
              const isDownloading = downloadingDays.has(day.day_number)
              return (
                <div key={day.day_number} className="download-item">
                  <span className="download-day">{String(day.day_number).padStart(3, '0')}</span>
                  <span className="download-title">{day.title}</span>
                  <span className="download-status">{isCached ? '✓ Hors-ligne' : isDownloading ? 'Téléchargement…' : 'Non téléchargé'}</span>
                  <button
                    className={`download-btn ${isCached ? 'remove' : 'add'} ${isDownloading ? 'busy' : ''}`}
                    onClick={isCached ? () => void removeLesson(day.day_number) : () => void downloadLesson(day.day_number)}
                    disabled={isDownloading}
                  >
                    {isCached ? 'Supprimer' : isDownloading ? '…' : 'Télécharger'}
                  </button>
                </div>
              )
            })}
          </div>
        </article>
      </section>
    )}
    {!isDesktop && !anyModalOpen && ['home','lesson','progress','settings','downloads'].includes(view) && (
      <nav className="dock" aria-label="Navigation mobile">
        <div className="dock-switch">
          <button className={view === 'home' ? 'selected' : ''} onClick={() => setView('home')} aria-label="Accueil"><Home size={18}/><span className="dock-label">Accueil</span></button>
          <button className={view === 'lesson' ? 'selected' : ''} onClick={() => setView('lesson')} aria-label="Cours"><BookOpen size={18}/><span className="dock-label">Cours</span></button>
          <button className={'dock-downloads ' + (view === 'downloads' ? 'selected' : '')} onClick={() => openDownloads(view)} aria-label="Téléchargements hors-ligne"><Download size={18}/><span className="dock-label">Hors-ligne</span></button>
          <button className={'dock-progress ' + (view === 'progress' ? 'selected' : '')} onClick={() => setView('progress')} aria-label="Progrès"><TrendingUp size={18}/><span className="dock-label">Progrès</span></button>
          <button className={'dock-settings ' + (view === 'settings' ? 'selected' : '')} onClick={() => setView('settings')} aria-label="Paramètres"><Settings size={18}/><span className="dock-label">Paramètres</span></button>
        </div>
      </nav>
    )}
    {showThemePicker && <div className="modal-backdrop" onClick={() => setShowThemePicker(false)}><section className="modal theme-picker-modal" role="dialog" aria-modal="true" aria-label="Choisir un thème" onClick={e => e.stopPropagation()}><small>APPARENCE / THÈME</small><h2>Choisir un thème</h2><div className="theme-picker-options"><button className={theme === 'light' ? 'selected' : ''} onClick={() => chooseTheme('light')}><Sun size={18}/> CLAIR</button><button className={theme === 'dark' ? 'selected' : ''} onClick={() => chooseTheme('dark')}><Moon size={18}/> SOMBRE</button><button className={theme === 'system' ? 'selected' : ''} onClick={() => chooseTheme('system')}><Settings size={18}/> SYSTÈME</button></div><button className="text-button" onClick={() => setShowThemePicker(false)}>FERMER</button></section></div>}
    {lockedDayNotice !== null && <div className="modal-backdrop" onClick={() => setLockedDayNotice(null)}><section className="modal locked-day-modal" role="dialog" aria-modal="true" aria-labelledby="locked-day-title" onClick={e => e.stopPropagation()}><small>PARCOURS / JOUR {String(lockedDayNotice).padStart(3, '0')}</small><h2 id="locked-day-title">Ce jour est encore verrouillé.</h2><p>Pour accéder au jour {lockedDayNotice}, termine d’abord le jour {Math.max(1, lockedDayNotice - 1)}. Dès qu’il est validé, le jour suivant se débloque immédiatement.</p><button className="primary" onClick={() => { const previous = Math.max(1, lockedDayNotice - 1); setDay(previous); setView('lesson'); setLockedDayNotice(null) }}>ALLER AU JOUR {String(Math.max(1, lockedDayNotice - 1)).padStart(3, '0')}</button><button className="text-button" onClick={() => setLockedDayNotice(null)}>FERMER</button></section></div>}
    {offlineInfo && <div className="modal-backdrop" onClick={() => setOfflineInfo(false)}><section className="modal" onClick={e => e.stopPropagation()}><small>MODE OFFLINE</small><h2>Ta progression, sur cet appareil.</h2><p>Quand tu es connecté, Shift180 télécharge progressivement les leçons et les garde sur cet appareil. Les leçons téléchargées restent consultables hors connexion. Tes validations sont conservées localement et se synchronisent au retour du réseau.</p><button className="primary" onClick={chooseOffline}>ENTRER EN MODE OFFLINE <Check size={16}/></button></section></div>}
    
    {validatedNotice !== null && <div className="modal-backdrop" onClick={() => setValidatedNotice(null)}><section className="modal day-validated-modal" role="dialog" aria-modal="true" aria-labelledby="day-validated-title" onClick={e => e.stopPropagation()}><small>PROGRESSION / JOUR {String(validatedNotice).padStart(3, '0')}</small><h2 id="day-validated-title">Jour {validatedNotice} validé.</h2><p>Ta validation est enregistrée. Tes progrès sont à jour.</p><button className="primary" onClick={() => { setValidatedNotice(null); setView('progress') }}>VOIR MES PROGRÈS</button><button className="text-button" onClick={() => setValidatedNotice(null)}>FERMER</button></section></div>}
    {glossaryTerm && <div className="modal-backdrop" onClick={() => setGlossaryTerm(null)}><section className="modal glossary-modal" onClick={e => e.stopPropagation()}><small>GLOSSAIRE / LEÇON {String(day).padStart(3, '0')}</small><h2>{glossaryTerm.term}</h2><p>{renderInlineMarkup(glossaryTerm.definition, 'glossary')}</p><button className="primary" onClick={() => setGlossaryTerm(null)}>FERMER</button></section></div>}
    {githubChoice && <div className="modal-backdrop" onClick={() => setGithubChoice(false)}><section className="modal" onClick={e => e.stopPropagation()}><small>GITHUB</small><h2>Choisir une destination</h2><a className="entry" href="https://github.com/ENFLESHHQ" target="_blank" rel="noreferrer"><span>01</span><strong>Organisation Enflesh</strong><ExternalLink size={16}/></a><a className="entry" href="https://github.com/ENFLESHHQ/Shift180" target="_blank" rel="noreferrer"><span>02</span><strong>Dépôt Shift180</strong><ExternalLink size={16}/></a><button className="primary" onClick={() => setGithubChoice(false)}>FERMER</button></section></div>}
    {cropPreview && <div className="modal-backdrop" onClick={() => { setCropPreview(null); setCropFile(null) }}><section className="modal crop-modal" onClick={e => e.stopPropagation()}><small>{language === 'fr' ? 'PHOTO DE PROFIL / RECADRAGE' : 'PROFILE PHOTO / CROP'}</small><h2>{language === 'fr' ? 'Recadre au format carré.' : 'Crop to a square.'}</h2><div className="crop-square"><img src={cropPreview} alt="" style={{ objectPosition: cropX + '% ' + cropY + '%' }}/></div><label className="crop-range">{language === 'fr' ? 'Position horizontale' : 'Horizontal position'}<input type="range" min="0" max="100" value={cropX} onChange={e => setCropX(Number(e.target.value))}/></label><label className="crop-range">{language === 'fr' ? 'Position verticale' : 'Vertical position'}<input type="range" min="0" max="100" value={cropY} onChange={e => setCropY(Number(e.target.value))}/></label><div className="crop-actions"><button className="text-button" onClick={() => { setCropPreview(null); setCropFile(null) }}>{language === 'fr' ? 'ANNULER' : 'CANCEL'}</button><button className="primary" disabled={busy} onClick={() => void saveCroppedAvatar()}>{busy ? (language === 'fr' ? 'EN COURS…' : 'PROCESSING…') : (language === 'fr' ? 'UTILISER LA PHOTO' : 'USE PHOTO')}</button></div></section></div>}

    {/* Invitation d'installation, affichée une fois sur l'accueil (connexion / mode hors ligne) */}
    {showInstallInvite && <div className="modal-backdrop install-invite-backdrop" onClick={() => closeInstallInvite()}>
      <section className="modal install-invite-modal" role="dialog" aria-modal="true" aria-labelledby="install-invite-title" onClick={e => e.stopPropagation()}>
        <div className="install-invite-icon"><Monitor size={22}/></div>
        <small>{language === 'fr' ? 'APPLICATION SHIFT180' : 'SHIFT180 APP'}</small>
        <h2 id="install-invite-title">{language === 'fr' ? 'Garde Shift180 avec toi.' : 'Keep Shift180 with you.'}</h2>
        <p>{language === 'fr'
          ? 'Installe Shift180 sur ton écran d’accueil ou ton bureau : accès direct, sans barre d’adresse, et tes leçons téléchargées restent consultables hors connexion.'
          : 'Install Shift180 on your home screen or desktop: direct access, no address bar, and your downloaded lessons stay available offline.'}</p>
        <p className="install-invite-hint">{language === 'fr'
          ? 'Tu la retrouveras aussi dans Paramètres → Général → Installer l’application.'
          : 'You will also find it in Settings → General → Install the app.'}</p>
        <button className="primary" onClick={() => { closeInstallInvite(); void runInstall() }}>{language === 'fr' ? 'INSTALLER MAINTENANT' : 'INSTALL NOW'}</button>
        <button className="text-button install-invite-settings" onClick={openSettingsForInstall}>{language === 'fr' ? 'VOIR DANS LES PARAMÈTRES' : 'SEE IN SETTINGS'}</button>
        <div className="install-invite-footer">
          <button className="text-button" onClick={() => closeInstallInvite()}>{language === 'fr' ? 'PLUS TARD' : 'LATER'}</button>
          <button className="text-button install-invite-never" onClick={() => closeInstallInvite(true)}>{language === 'fr' ? 'NE PLUS AFFICHER' : 'DON’T SHOW AGAIN'}</button>
        </div>
      </section>
    </div>}

    {/* Guide d'installation PWA, adapté à la plateforme (iOS / macOS / Chrome-Edge / Firefox) */}
    {showInstallTuto && <div className="modal-backdrop install-tuto-backdrop" onClick={() => setShowInstallTuto(false)}>
      <section className="modal install-tuto-modal" onClick={e => e.stopPropagation()}>
        <small>{language === 'fr' ? 'INSTALLER SHIFT180' : 'INSTALL SHIFT180'}</small>
        <h2>{installTutoContent.title}</h2>
        <p>{installTutoContent.intro}</p>
        <div className="install-tuto-steps">
          {installTutoContent.steps.map((step, index) => (
            <div className="tuto-step" key={index}>
              {step.img && <div className={`tuto-step-img pos-${step.pos}`}><img src={step.img} alt={`Étape ${index + 1}`}/></div>}
              <div className="tuto-step-text"><strong>{step.strong}</strong><p>{step.text}</p></div>
            </div>
          ))}
        </div>
        <div className="tuto-note"><p>{installTutoNote}</p></div>
        <button className="primary" onClick={() => setShowInstallTuto(false)}>{language === 'fr' ? 'COMPRIS, MERCI' : 'GOT IT, THANKS'}</button>
      </section>
    </div>}
  </main>
}
