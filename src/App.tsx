import { useEffect, useState } from 'react'
import type { FormEvent } from 'react'
import { BookOpen, Check, ChevronLeft, Home, Settings, UserRound, LogOut } from 'lucide-react'
import type { User } from '@supabase/supabase-js'
import { supabase, supabaseConfigured } from './lib/supabase'

type View = 'home' | 'lesson' | 'settings' | 'auth'
const completedKey = 'shift180:completed'
function readProgress(): number[] {
  try { return JSON.parse(localStorage.getItem(completedKey) || '[]') as number[] } catch { return [] }
}

export default function App() {
  const [view, setView] = useState<View>('home')
  const [done, setDone] = useState<number[]>(readProgress)
  const [month, setMonth] = useState(1)
  const [day, setDay] = useState(1)
  const [user, setUser] = useState<User | null>(null)
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [authMode, setAuthMode] = useState<'login' | 'signup'>('login')
  const [authMessage, setAuthMessage] = useState('')
  const [busy, setBusy] = useState(false)

  async function syncProgress(userId: string, localDays = done) {
    if (!supabase) return
    const dayRows = ((await supabase.from('learning_day_index').select('id, day_number')).data ?? []) as unknown as { id: string; day_number: number }[]
    const dayIds = new Map(dayRows.map(row => [row.day_number, row.id]))
    const dayById = new Map(dayRows.map(row => [row.id, row.day_number]))
    const serverRows = ((await supabase.from('user_day_progress').select('learning_day_id, completed_at').eq('user_id', userId)).data ?? []) as unknown as { learning_day_id: string; completed_at: string | null }[]
    const serverDays = serverRows.flatMap(row => { const n = row.completed_at ? dayById.get(row.learning_day_id) : undefined; return n ? [n] : [] })
    const merged = [...new Set([...localDays, ...serverDays])].sort((a, b) => a - b)
    setDone(merged)
    localStorage.setItem(completedKey, JSON.stringify(merged))
    const payload = merged.flatMap(n => { const id = dayIds.get(n); return id ? [{ user_id: userId, learning_day_id: id, completed_at: new Date().toISOString(), updated_at: new Date().toISOString() }] : [] })
    if (payload.length) await supabase.from('user_day_progress').upsert(payload, { onConflict: 'user_id,learning_day_id' })
  }

  useEffect(() => {
    if (!supabase) return
    supabase.auth.getSession().then(({ data }) => {
      setUser(data.session?.user ?? null)
      if (data.session?.user) void syncProgress(data.session.user.id)
    })
    const handleOnline = () => { void supabase.auth.getSession().then(({ data }) => { if (data.session?.user) void syncProgress(data.session.user.id, readProgress()) }) }
    window.addEventListener('online', handleOnline)
    const { data: listener } = supabase.auth.onAuthStateChange((_event, session) => {
      setUser(session?.user ?? null)
      if (session?.user) setTimeout(() => void syncProgress(session.user.id), 0)
    })
    return () => { listener.subscription.unsubscribe(); window.removeEventListener('online', handleOnline) }
  }, [])

  function mark(n: number) {
    const next = done.includes(n) ? done.filter(x => x !== n) : [...done, n].sort((a, b) => a - b)
    setDone(next)
    localStorage.setItem(completedKey, JSON.stringify(next))
    if (user && supabase) {
      void supabase.from('learning_day_index').select('id').eq('day_number', n).maybeSingle().then(({ data }) => {
        if (data) return supabase!.from('user_day_progress').upsert({
          user_id: user.id, learning_day_id: data.id,
          completed_at: next.includes(n) ? new Date().toISOString() : null,
          updated_at: new Date().toISOString()
        }, { onConflict: 'user_id,learning_day_id' })
      })
    }
  }

  async function submitAuth(e: FormEvent) {
    e.preventDefault()
    if (!supabase) return
    setBusy(true); setAuthMessage('')
    const result = authMode === 'signup'
      ? await supabase.auth.signUp({ email, password })
      : await supabase.auth.signInWithPassword({ email, password })
    setBusy(false)
    if (result.error) setAuthMessage(result.error.message)
    else if (authMode === 'signup' && !result.data.session) setAuthMessage('Compte créé. Vérifie ta boîte mail pour confirmer ton adresse.')
    else { setAuthMessage('Connexion réussie.'); setView('home') }
  }

  const total = done.length
  return <main className="shell">
    <header className="top"><a className="brand" href="#" onClick={e => { e.preventDefault(); setView('home') }}>ENFLESH <span>/</span> SHIFT180</a><div>APPRENTISSAGE <b>001 — 180</b></div></header>
    {view === 'home' && <>
      <section className="hero"><div><p className="eyebrow">SYSTÈME D’APPRENTISSAGE</p><h1>Un jour.<br/><em>Une leçon.</em><br/>Un aimant.</h1></div>
        <aside className="stat"><small>PROGRESSION</small><strong>{String(total).padStart(3, '0')}<span> / 180</span></strong><div className="bar"><i style={{ width: total / 180 * 100 + '%' }}/></div><small>{total} JOURS VALIDÉS · {Math.min(6, Math.floor(total / 30) + 1)} MOIS</small></aside>
      </section>
      <div className="section"><h2>Parcours</h2><small>06 MOIS / 180 JOURS</small></div>
      <div className="months">{Array.from({ length: 6 }, (_, i) => { const m = i + 1, count = done.filter(n => Math.ceil(n / 30) === m).length; return <button className={month === m ? 'month active' : 'month'} key={m} onClick={() => setMonth(m)}><span className="number">0{m}</span><span>Mois {m}</span><small>{String(count).padStart(2, '0')} / 30</small><div className="bar"><i style={{ width: count / 30 * 100 + '%' }}/></div></button> })}</div>
      <div className="section days"><h2>Mois {month}</h2><small>JOUR / LEÇON</small></div>
      <div className="days">{Array.from({ length: 30 }, (_, i) => { const n = (month - 1) * 30 + i + 1; return <button key={n} className={'day ' + (done.includes(n) ? 'done ' : '') + (n === day ? 'current' : '')} onClick={() => { setDay(n); setView('lesson') }}><span>{String(n).padStart(3, '0')}</span><small>{done.includes(n) ? 'VALIDÉ' : 'JOUR'}</small>{done.includes(n) && <Check size={14}/>}</button> })}</div>
    </>}
    {view === 'lesson' && <section className="lesson"><button className="back" onClick={() => setView('home')}><ChevronLeft size={16}/> RETOUR</button><p className="eyebrow">JOUR {String(day).padStart(3, '0')} / 180</p><h1>Leçon <em>{String(day).padStart(3, '0')}</em></h1><article><small>LECTURE / 01</small><h2>Un pas après l’autre.</h2><p>Chaque jour est une unité d’apprentissage. L’objectif est de construire une progression régulière, mesurable et durable.</p><hr/><label><input type="checkbox" checked={done.includes(day)} onChange={() => mark(day)}/> J’ai compris l’idée essentielle de cette leçon.</label><button className="primary" onClick={() => { if (!done.includes(day)) mark(day); setView('home') }}>VALIDER L’AIMANT <Check size={16}/></button></article></section>}
    {view === 'auth' && <section className="lesson"><button className="back" onClick={() => setView('settings')}><ChevronLeft size={16}/> PARAMÈTRES</button><p className="eyebrow">COMPTE ENFLESH</p><h1>{authMode === 'login' ? 'Connexion' : 'Créer un compte'}<em>.</em></h1><article><form className="auth-form" onSubmit={submitAuth}><label>Adresse e-mail<input type="email" required autoComplete="email" value={email} onChange={e => setEmail(e.target.value)}/></label><label>Mot de passe<input type="password" required minLength={6} autoComplete={authMode === 'login' ? 'current-password' : 'new-password'} value={password} onChange={e => setPassword(e.target.value)}/></label><button className="primary" disabled={busy}>{busy ? 'EN COURS…' : authMode === 'login' ? 'SE CONNECTER' : 'CRÉER LE COMPTE'}</button></form>{authMessage && <p role="status">{authMessage}</p>}<button className="text-button" onClick={() => { setAuthMode(authMode === 'login' ? 'signup' : 'login'); setAuthMessage('') }}>{authMode === 'login' ? 'Nouveau ici ? Créer un compte' : 'Déjà un compte ? Se connecter'}</button></article></section>}
    {view === 'settings' && <section className="lesson"><p className="eyebrow">CONFIGURATION</p><h1>Paramètres<em>.</em></h1><article><h2>Compte</h2>{user ? <><p>Connecté : {user.email}</p><button className="primary" onClick={() => void supabase?.auth.signOut()}><LogOut size={16}/> SE DÉCONNECTER</button></> : <><p>{supabaseConfigured ? 'Connecte-toi pour synchroniser ta progression sur tes appareils.' : 'Le compte sera disponible après configuration des variables Supabase.'}</p><button className="primary" disabled={!supabaseConfigured} onClick={() => setView('auth')}><UserRound size={16}/> CONNEXION / INSCRIPTION</button></>}<hr/><h2>Identité</h2><p>Space Grotesk · Grille modulaire · Géométrie à angles droits.</p><p>La progression reste conservée localement et peut être synchronisée avec ton compte.</p><a href="https://github.com/ENFLESHHQ/Shift180">CODE SOURCE ↗</a></article></section>}
    <nav className="dock"><div><button className={view === 'home' ? 'selected' : ''} onClick={() => setView('home')}><Home size={17}/> ACCUEIL</button><button className={view === 'lesson' ? 'selected' : ''} onClick={() => setView('lesson')}><BookOpen size={17}/> COURS</button></div><button className={view === 'settings' ? 'selected' : ''} onClick={() => setView('settings')} aria-label="Paramètres"><Settings size={18}/></button></nav>
    <footer><span>SHIFT180 / ENFLESH</span><span>UN JOUR / UNE LEÇON / UN AIMANT</span><span>2026—</span></footer>
  </main>
}