#!/usr/bin/env node
/**
 * Administration locale des clients de l'API Shift180.
 *
 * Script serveur uniquement : il utilise SUPABASE_SERVICE_ROLE_KEY et ne doit
 * jamais être embarqué dans l'application navigateur.
 *
 * Usage :
 *   node scripts/api-client-admin.mjs list
 *   node scripts/api-client-admin.mjs create --label "LMS campus" --scopes progress:read,progress:write --rate-limit 600
 *   node scripts/api-client-admin.mjs link --client <id-ou-prefix> --external-user lms-user-42 --user-id <uuid-shift180>
 *   node scripts/api-client-admin.mjs unlink --client <id-ou-prefix> --external-user lms-user-42
 *   node scripts/api-client-admin.mjs rotate --id <uuid-client>
 *   node scripts/api-client-admin.mjs revoke --id <uuid-client>
 */

import { createHash, randomBytes } from 'node:crypto'
import { existsSync, readFileSync } from 'node:fs'
import { resolve } from 'node:path'

const ALLOWED_SCOPES = ['content:read', 'progress:read', 'progress:write', 'links:write']
const WEBHOOK_EVENTS = ['progress.completed']
const UUID_PATTERN = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i
const EXTERNAL_USER_ID_PATTERN = /^[A-Za-z0-9._:@-]{1,200}$/

function loadDotEnvLocal() {
  const envPath = resolve(process.cwd(), '.env.local')
  if (!existsSync(envPath)) return {}
  const values = {}
  for (const line of readFileSync(envPath, 'utf8').split(/\r?\n/)) {
    const match = /^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*)\s*$/.exec(line)
    if (!match || line.trim().startsWith('#')) continue
    let value = match[2].trim()
    if ((value.startsWith('"') && value.endsWith('"')) || (value.startsWith("'") && value.endsWith("'"))) {
      value = value.slice(1, -1)
    }
    values[match[1]] = value
  }
  return values
}

const localEnv = loadDotEnvLocal()
const SUPABASE_URL = (process.env.SUPABASE_URL || localEnv.SUPABASE_URL || localEnv.VITE_SUPABASE_URL || '').replace(/\/+$/, '')
const SERVICE_ROLE_KEY = process.env.SUPABASE_SERVICE_ROLE_KEY || localEnv.SUPABASE_SERVICE_ROLE_KEY || ''

function requireSupabase() {
  if (!SUPABASE_URL || !SERVICE_ROLE_KEY) {
    fail('SUPABASE_URL et SUPABASE_SERVICE_ROLE_KEY sont requis (variables d’environnement ou .env.local côté serveur).')
  }
}

function fail(message) {
  console.error(`Erreur : ${message}`)
  process.exit(1)
}

function parseArgs(argv) {
  const [command, ...rest] = argv
  const options = {}
  for (let index = 0; index < rest.length; index++) {
    const token = rest[index]
    if (!token.startsWith('--')) fail(`Argument inattendu : ${token}`)
    const key = token.slice(2)
    const value = rest[index + 1]
    if (value === undefined || value.startsWith('--')) {
      options[key] = true
    } else {
      options[key] = value
      index++
    }
  }
  return { command, options }
}

function generateKey() {
  const prefix = `sh180_live_${randomBytes(4).toString('hex')}`
  const secret = randomBytes(24).toString('hex')
  const key = `${prefix}_${secret}`
  return { key, prefix, hash: hashKey(key) }
}

function hashKey(key) {
  return createHash('sha256').update(key).digest('hex')
}

async function rest(path, init = {}) {
  requireSupabase()
  const response = await fetch(`${SUPABASE_URL}${path}`, {
    ...init,
    headers: {
      apikey: SERVICE_ROLE_KEY,
      Authorization: `Bearer ${SERVICE_ROLE_KEY}`,
      ...(init.body ? { 'Content-Type': 'application/json' } : {}),
      ...(init.headers || {}),
    },
  })
  const text = await response.text()
  if (!response.ok) fail(`Supabase REST ${response.status} : ${text.slice(0, 400)}`)
  return text ? JSON.parse(text) : null
}

function encode(value) {
  return encodeURIComponent(value)
}

async function resolveClient(identifier) {
  if (!identifier || identifier === true) fail('--client ou --id est requis.')
  const filter = UUID_PATTERN.test(identifier) ? `id=eq.${encode(identifier)}` : `key_prefix=eq.${encode(identifier)}`
  const rows = await rest(`/rest/v1/api_clients?${filter}&select=id,label,key_prefix,active,revoked_at&limit=1`)
  if (!rows.length) fail('Client API introuvable.')
  return rows[0]
}

function printKeyOnce(key) {
  console.log('')
  console.log('Clé API générée (affichée UNE SEULE FOIS, conservez-la dans un coffre de secrets) :')
  console.log(`  ${key}`)
  console.log('')
}

async function main() {
  const { command, options } = parseArgs(process.argv.slice(2))

  if (!command || command === 'help' || command === '--help' || command === '-h' || options.help) {
    console.log(`Administration des clients API Shift180

Commandes :
  list
  create --label "Nom du client" [--scopes progress:read,progress:write,links:write] [--rate-limit 600]
  scopes --id <uuid-client> --scopes progress:read,progress:write,links:write
  link --client <id-ou-prefix> --external-user <identifiant> --user-id <uuid-shift180>
  unlink --client <id-ou-prefix> --external-user <identifiant>
  rotate --id <uuid-client>
  revoke --id <uuid-client>
  webhook-add --client <id-ou-prefix> --url https://... [--events progress.completed]
  webhook-list --client <id-ou-prefix>
  webhook-remove --id <uuid-webhook>

Les identifiants --client acceptent l'UUID du client ou son préfixe sh180_live_xxxxxxxx.`)
    return
  }

  if (command === 'list') {
    const rows = await rest('/rest/v1/api_clients?select=id,label,key_prefix,scopes,rate_limit_per_hour,active,revoked_at,last_used_at,created_at&order=created_at.desc')
    if (!rows.length) {
      console.log('Aucun client API.')
      return
    }
    for (const row of rows) {
      console.log(`${row.label} | ${row.key_prefix} | ${row.id}`)
      console.log(`  scopes=${row.scopes.join(',')} quota=${row.rate_limit_per_hour}/h actif=${row.active} révoqué=${row.revoked_at ?? 'non'}`)
      console.log(`  créé=${row.created_at} dernier usage=${row.last_used_at ?? 'jamais'}`)
    }
    return
  }

  if (command === 'create') {
    const label = typeof options.label === 'string' ? options.label.trim() : ''
    if (!label || label.length > 120) fail('--label est requis (120 caractères maximum).')
    const scopes = typeof options.scopes === 'string'
      ? options.scopes.split(',').map(scope => scope.trim()).filter(Boolean)
      : ['progress:read']
    if (!scopes.length || scopes.some(scope => !ALLOWED_SCOPES.includes(scope))) {
      fail(`Scopes autorisés : ${ALLOWED_SCOPES.join(', ')}.`)
    }
    const rateLimit = options['rate-limit'] === undefined ? 600 : Number(options['rate-limit'])
    if (!Number.isInteger(rateLimit) || rateLimit < 1 || rateLimit > 100000) {
      fail('--rate-limit doit être un entier entre 1 et 100000.')
    }
    const generated = generateKey()
    const rows = await rest('/rest/v1/api_clients?select=id,label,key_prefix,scopes,rate_limit_per_hour,created_at', {
      method: 'POST',
      headers: { Prefer: 'return=representation' },
      body: JSON.stringify([{
        label,
        key_prefix: generated.prefix,
        key_hash: generated.hash,
        scopes,
        rate_limit_per_hour: rateLimit,
      }]),
    })
    const client = rows[0]
    console.log(`Client créé : ${client.label} (${client.id})`)
    console.log(`Scopes : ${client.scopes.join(', ')} · quota ${client.rate_limit_per_hour}/h`)
    printKeyOnce(generated.key)
    return
  }

  if (command === 'rotate') {
    const client = await resolveClient(options.id || options.client)
    const generated = generateKey()
    await rest(`/rest/v1/api_clients?id=eq.${encode(client.id)}`, {
      method: 'PATCH',
      headers: { Prefer: 'return=minimal' },
      body: JSON.stringify({ key_prefix: generated.prefix, key_hash: generated.hash }),
    })
    console.log(`Clé renouvelée pour ${client.label} (${client.id}). L’ancienne clé est immédiatement invalide.`)
    printKeyOnce(generated.key)
    return
  }

  if (command === 'revoke') {
    const client = await resolveClient(options.id || options.client)
    await rest(`/rest/v1/api_clients?id=eq.${encode(client.id)}`, {
      method: 'PATCH',
      headers: { Prefer: 'return=minimal' },
      body: JSON.stringify({ active: false, revoked_at: new Date().toISOString() }),
    })
    console.log(`Client révoqué : ${client.label} (${client.id}).`)
    return
  }

  if (command === 'scopes') {
    const client = await resolveClient(options.id || options.client)
    const scopes = typeof options.scopes === 'string'
      ? options.scopes.split(',').map(scope => scope.trim()).filter(Boolean)
      : []
    if (!scopes.length || scopes.some(scope => !ALLOWED_SCOPES.includes(scope))) {
      fail(`Scopes autorisés : ${ALLOWED_SCOPES.join(', ')}.`)
    }
    await rest(`/rest/v1/api_clients?id=eq.${encode(client.id)}`, {
      method: 'PATCH',
      headers: { Prefer: 'return=minimal' },
      body: JSON.stringify({ scopes }),
    })
    console.log(`Scopes mis à jour pour ${client.label} (${client.id}) : ${scopes.join(', ')}`)
    return
  }

  if (command === 'link') {
    const client = await resolveClient(options.client || options.id)
    const externalUserId = typeof options['external-user'] === 'string' ? options['external-user'].trim() : ''
    const userId = typeof options['user-id'] === 'string' ? options['user-id'].trim() : ''
    if (!EXTERNAL_USER_ID_PATTERN.test(externalUserId)) {
      fail('--external-user doit contenir 1 à 200 caractères (lettres, chiffres, . _ : @ -).')
    }
    if (!UUID_PATTERN.test(userId)) fail('--user-id doit être l’UUID d’un utilisateur Shift180 (auth.users.id).')
    await rest('/rest/v1/api_client_user_links?on_conflict=client_id,external_user_id', {
      method: 'POST',
      headers: { Prefer: 'resolution=merge-duplicates,return=minimal' },
      body: JSON.stringify([{ client_id: client.id, external_user_id: externalUserId, user_id: userId }]),
    })
    console.log(`Lien enregistré : ${client.label} · ${externalUserId} → ${userId}`)
    return
  }

  if (command === 'unlink') {
    const client = await resolveClient(options.client || options.id)
    const externalUserId = typeof options['external-user'] === 'string' ? options['external-user'].trim() : ''
    if (!EXTERNAL_USER_ID_PATTERN.test(externalUserId)) fail('--external-user est requis.')
    await rest(`/rest/v1/api_client_user_links?client_id=eq.${encode(client.id)}&external_user_id=eq.${encode(externalUserId)}`, {
      method: 'DELETE',
      headers: { Prefer: 'return=minimal' },
    })
    console.log(`Lien supprimé : ${client.label} · ${externalUserId}`)
    return
  }

  if (command === 'webhook-add') {
    const client = await resolveClient(options.client || options.id)
    const url = typeof options.url === 'string' ? options.url.trim() : ''
    if (!/^https:\/\/[^\s]+$/i.test(url) || url.length > 500) fail('--url doit être une URL HTTPS valide (500 caractères maximum).')
    const events = typeof options.events === 'string'
      ? options.events.split(',').map(event => event.trim()).filter(Boolean)
      : ['progress.completed']
    if (!events.length || events.some(event => !WEBHOOK_EVENTS.includes(event))) {
      fail(`Événements autorisés : ${WEBHOOK_EVENTS.join(', ')}.`)
    }
    const secret = `whsec_${randomBytes(24).toString('hex')}`
    const rows = await rest('/rest/v1/api_webhooks?select=id,url,events,active,created_at', {
      method: 'POST',
      headers: { Prefer: 'return=representation' },
      body: JSON.stringify([{ client_id: client.id, url, secret, events }]),
    })
    const webhook = rows[0]
    console.log(`Webhook créé : ${webhook.url} (${webhook.id}) pour ${client.label}`)
    console.log('')
    console.log('Secret de signature (affiché UNE SEULE FOIS, à vérifier côté récepteur) :')
    console.log(`  ${secret}`)
    console.log('')
    return
  }

  if (command === 'webhook-list') {
    const client = await resolveClient(options.client || options.id)
    const rows = await rest(`/rest/v1/api_webhooks?client_id=eq.${encode(client.id)}&select=id,url,events,active,created_at,updated_at&order=created_at.desc`)
    if (!rows.length) {
      console.log('Aucun webhook pour ce client.')
      return
    }
    for (const row of rows) {
      console.log(`${row.id} | ${row.url} | ${row.events.join(',')} | actif=${row.active}`)
      console.log(`  créé=${row.created_at} mis à jour=${row.updated_at}`)
    }
    return
  }

  if (command === 'webhook-remove') {
    const id = typeof options.id === 'string' ? options.id.trim() : ''
    if (!UUID_PATTERN.test(id)) fail('--id doit être l’UUID du webhook.')
    await rest(`/rest/v1/api_webhooks?id=eq.${encode(id)}`, {
      method: 'DELETE',
      headers: { Prefer: 'return=minimal' },
    })
    console.log(`Webhook supprimé : ${id}`)
    return
  }

  fail(`Commande inconnue : ${command}. Utilisez --help.`)
}

main().catch(error => fail(error instanceof Error ? error.message : String(error)))
