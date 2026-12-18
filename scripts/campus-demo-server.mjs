#!/usr/bin/env node
/**
 * Backend de démonstration « Campus » — montre comment une application tierce
 * garde la clé API Shift180 côté serveur et expose un récap à son frontend.
 *
 * Démarrage :
 *   SHIFT180_API_KEY="sh180_live_..." node scripts/campus-demo-server.mjs
 *
 * Variables facultatives :
 *   CAMPUS_USER_ID (défaut : campus-demo-42)
 *   CAMPUS_PORT ou PORT (défaut : 4310)
 *   SHIFT180_API_BASE, SUPABASE_PUBLISHABLE_KEY
 *   SUPABASE_URL / VITE_SUPABASE_URL et VITE_SUPABASE_ANON_KEY lus dans .env.local
 */

import http from 'node:http'
import { randomUUID } from 'node:crypto'
import { existsSync, readFileSync } from 'node:fs'
import { readFile } from 'node:fs/promises'
import { dirname, resolve } from 'node:path'
import { fileURLToPath } from 'node:url'

const projectRoot = resolve(dirname(fileURLToPath(import.meta.url)), '..')
const campusHtmlPath = resolve(projectRoot, 'demo/campus/index.html')

function loadDotEnvLocal() {
  const envPath = resolve(projectRoot, '.env.local')
  if (!existsSync(envPath)) return {}
  const values = {}
  for (const line of readFileSync(envPath, 'utf8').split(/\r?\n/)) {
    const match = /^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*)\s*$/.exec(line)
    if (!match || line.trim().startsWith('#')) continue
    let value = match[2].trim()
    if ((value.startsWith('"') && value.endsWith('"')) || (value.startsWith("'") && value.endsWith("'"))) value = value.slice(1, -1)
    values[match[1]] = value
  }
  return values
}

const localEnv = loadDotEnvLocal()
const SUPABASE_URL = (process.env.SUPABASE_URL || localEnv.VITE_SUPABASE_URL || '').replace(/\/+$/, '')
const PUBLISHABLE_KEY = process.env.SUPABASE_PUBLISHABLE_KEY || localEnv.VITE_SUPABASE_ANON_KEY || ''
const API_BASE = (process.env.SHIFT180_API_BASE || `${SUPABASE_URL}/functions/v1/api/v1`).replace(/\/+$/, '')
const API_KEY = process.env.SHIFT180_API_KEY || ''
const CAMPUS_USER_ID = process.env.CAMPUS_USER_ID || 'campus-demo-42'
const PORT = Number(process.env.CAMPUS_PORT || process.env.PORT || 4310)

function sendJson(response, status, payload) {
  const body = JSON.stringify(payload)
  response.writeHead(status, {
    'Content-Type': 'application/json; charset=utf-8',
    'Cache-Control': 'no-store',
    'Content-Length': Buffer.byteLength(body),
  })
  response.end(body)
}

async function readJsonBody(request, maxBytes = 16 * 1024) {
  const chunks = []
  let size = 0
  for await (const chunk of request) {
    size += chunk.length
    if (size > maxBytes) throw new Error('payload_too_large')
    chunks.push(chunk)
  }
  if (!chunks.length) return {}
  return JSON.parse(Buffer.concat(chunks).toString('utf8'))
}

async function callShift180(path, init = {}) {
  if (!API_BASE || !PUBLISHABLE_KEY) {
    return { status: 500, body: { message: 'Configuration Supabase manquante (SUPABASE_URL / VITE_SUPABASE_ANON_KEY).' } }
  }
  if (!API_KEY) {
    return { status: 500, body: { message: 'SHIFT180_API_KEY manquante : lancez le serveur avec votre clé API Shift180.' } }
  }
  const headers = {
    apikey: PUBLISHABLE_KEY,
    Authorization: `Bearer ${API_KEY}`,
    Accept: 'application/json',
    ...(init.body ? { 'Content-Type': 'application/json' } : {}),
    ...(init.headers || {}),
  }
  try {
    const response = await fetch(`${API_BASE}${path}`, { ...init, headers })
    const text = await response.text()
    let body = {}
    if (text) {
      try { body = JSON.parse(text) } catch { body = { message: text.slice(0, 300) } }
    }
    return { status: response.status, body }
  } catch (error) {
    return { status: 502, body: { message: `API Shift180 injoignable : ${error instanceof Error ? error.message : 'erreur réseau'}` } }
  }
}

function shiftErrorMessage(result, fallback) {
  return result.body?.error?.message || result.body?.message || fallback
}

const server = http.createServer(async (request, response) => {
  try {
    const url = new URL(request.url || '/', 'http://localhost')

    if (request.method === 'GET' && (url.pathname === '/' || url.pathname === '/index.html')) {
      const html = await readFile(campusHtmlPath, 'utf8')
      response.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8', 'Cache-Control': 'no-store' })
      response.end(html)
      return
    }

    if (request.method === 'GET' && url.pathname === '/api/recap') {
      const result = await callShift180(`/users/${encodeURIComponent(CAMPUS_USER_ID)}/progress`)
      if (result.status === 404) return sendJson(response, 404, { linked: false, message: shiftErrorMessage(result, 'Compte Shift180 non lié.') })
      if (result.status < 200 || result.status >= 300) return sendJson(response, result.status, { message: shiftErrorMessage(result, 'Impossible de charger la progression Shift180.') })
      return sendJson(response, 200, result.body)
    }

    if (request.method === 'POST' && url.pathname === '/api/link') {
      let payload
      try { payload = await readJsonBody(request) } catch (error) {
        return sendJson(response, error instanceof Error && error.message === 'payload_too_large' ? 413 : 400, { message: 'Requête invalide.' })
      }
      const code = typeof payload.code === 'string' ? payload.code.trim() : ''
      if (!code) return sendJson(response, 400, { message: 'Code de liaison requis.' })
      const result = await callShift180('/links', {
        method: 'POST',
        headers: { 'Idempotency-Key': `campus-link-${randomUUID()}` },
        body: JSON.stringify({ externalUserId: CAMPUS_USER_ID, code }),
      })
      if (result.status < 200 || result.status >= 300) return sendJson(response, result.status, { message: shiftErrorMessage(result, 'Code invalide ou expiré.') })
      return sendJson(response, 200, result.body)
    }

    if (request.method === 'POST' && url.pathname === '/api/unlink') {
      const result = await callShift180(`/links/${encodeURIComponent(CAMPUS_USER_ID)}`, { method: 'DELETE' })
      if (result.status < 200 || result.status >= 300) return sendJson(response, result.status, { message: shiftErrorMessage(result, 'Déconnexion impossible.') })
      return sendJson(response, 200, result.body)
    }

    sendJson(response, 404, { message: 'Route introuvable.' })
  } catch (error) {
    console.error('campus-demo: erreur', error instanceof Error ? error.message : 'inconnue')
    if (!response.headersSent) sendJson(response, 500, { message: 'Erreur interne du serveur de démonstration.' })
    else response.end()
  }
})

server.listen(PORT, '127.0.0.1', () => {
  const keyState = API_KEY ? 'clé API fournie' : 'SHIFT180_API_KEY manquante'
  console.log(`Campus démo : http://127.0.0.1:${PORT}`)
  console.log(`Utilisateur externe : ${CAMPUS_USER_ID} · ${keyState}`)
  console.log(`API Shift180 : ${API_BASE || 'non configurée'}`)
})
