import {
  computeRequestHash,
  isOriginAllowed,
  isValidExternalUserId,
  isValidIdempotencyKey,
  parseDayNumber,
  sha256Hex,
  validateBatchPayload,
  validateLinkPayload,
  validateProgressPayload,
} from '../_shared/api-core.ts'
import type { ApiErrorCode } from '../_shared/api-core.ts'
import {
  clientIp,
  corsHeaders,
  errorResponse,
  jsonResponse,
  newRequestId,
  readEnv,
  readJsonBody,
  writeAuditLog,
} from '../_shared/api-http.ts'
import type { ApiEnv } from '../_shared/api-http.ts'
import { authenticateApiKey, findLinkedUserId, hasScope } from '../_shared/api-auth.ts'
import {
  getBatchProgressSummaries,
  getCatalogDays,
  getDayProgress,
  getProgressSummary,
  removeDayProgress,
  updateDayProgress,
} from '../_shared/api-progress.ts'
import { consumeQuota, eq, restJson } from '../_shared/api-supabase.ts'

type AuditState = {
  clientId: string | null
  externalUserId: string | null
  userId: string | null
  errorCode: string | null
}

type IdempotencyRecord = {
  request_hash: string
  status_code: number
  response_body: unknown
  expires_at: string
}

type IdempotencyLookup =
  | { kind: 'miss' }
  | { kind: 'conflict' }
  | { kind: 'hit'; statusCode: number; body: unknown }

function normalizePath(pathname: string): string {
  if (pathname.startsWith('/functions/v1/api')) {
    const rest = pathname.slice('/functions/v1/api'.length)
    return rest || '/'
  }
  if (pathname === '/api') return '/'
  if (pathname.startsWith('/api/')) return pathname.slice(4)
  return pathname || '/'
}

function decodeSegments(path: string): string[] | null {
  try {
    return path.split('/').filter(Boolean).map(segment => decodeURIComponent(segment))
  } catch {
    return null
  }
}

async function lookupIdempotency(
  env: ApiEnv,
  clientId: string,
  key: string,
  requestHash: string
): Promise<IdempotencyLookup> {
  const rows = await restJson<IdempotencyRecord[]>(
    env,
    `/rest/v1/api_idempotency_keys?client_id=eq.${eq(clientId)}&idempotency_key=eq.${eq(key)}&select=request_hash,status_code,response_body,expires_at&limit=1`
  )
  const row = rows[0]
  if (!row) return { kind: 'miss' }
  if (Date.parse(row.expires_at) <= Date.now()) {
    try {
      await restJson<unknown>(
        env,
        `/rest/v1/api_idempotency_keys?client_id=eq.${eq(clientId)}&idempotency_key=eq.${eq(key)}`,
        { method: 'DELETE', headers: { Prefer: 'return=minimal' } }
      )
    } catch {
      // Une clé expirée peut être remplacée par le prochain enregistrement.
    }
    return { kind: 'miss' }
  }
  if (row.request_hash !== requestHash) return { kind: 'conflict' }
  return { kind: 'hit', statusCode: row.status_code, body: row.response_body }
}

async function storeIdempotency(
  env: ApiEnv,
  clientId: string,
  key: string,
  requestHash: string,
  statusCode: number,
  body: unknown
): Promise<void> {
  try {
    const expiresAt = new Date(Date.now() + 24 * 60 * 60 * 1000).toISOString()
    await restJson<unknown>(env, '/rest/v1/api_idempotency_keys', {
      method: 'POST',
      headers: { Prefer: 'return=minimal' },
      body: JSON.stringify([{
        client_id: clientId,
        idempotency_key: key,
        request_hash: requestHash,
        status_code: statusCode,
        response_body: body,
        expires_at: expiresAt,
      }]),
    })
  } catch {
    // L'écriture a réussi ; l'absence de cache d'idempotence ne doit pas la masquer.
  }
}

async function handleRequest(
  request: Request,
  env: ApiEnv,
  requestId: string,
  origin: string | null,
  audit: AuditState
): Promise<Response> {
  const fail = (
    code: ApiErrorCode,
    message: string,
    status: number,
    details?: unknown,
    extraHeaders: Record<string, string> = {}
  ) => {
    audit.errorCode = code
    return errorResponse(code, message, status, requestId, origin, env, details, extraHeaders)
  }
  const ok = (body: unknown, status = 200, extraHeaders: Record<string, string> = {}) => {
    audit.errorCode = null
    return jsonResponse(body, status, requestId, origin, env, extraHeaders)
  }

  const method = request.method.toUpperCase()
  if (origin && !isOriginAllowed(origin, env.allowedOrigins)) {
    return fail('origin_not_allowed', 'Origine navigateur non autorisée.', 403)
  }
  if (method === 'OPTIONS') {
    return new Response(null, { status: 204, headers: corsHeaders(origin, env) })
  }
  if (!env.supabaseUrl || !env.serviceRoleKey) {
    return fail('internal_error', 'Service API non configuré.', 503)
  }

  const path = normalizePath(new URL(request.url).pathname).replace(/\/+$/, '') || '/'
  const segments = decodeSegments(path)
  if (!segments) return fail('validation_error', 'Chemin invalide.', 400)
  if (segments[0] !== 'v1') return fail('not_found', 'Route introuvable.', 404)

  // Route publique de santé, protégée par le quota IP global.
  if (path === '/v1/health' && method === 'GET') {
    return ok({ status: 'ok', apiVersion: 'v1' })
  }

  const requireClient = async (scope: string) => {
    const auth = await authenticateApiKey(request, env)
    if (!auth.ok) {
      return { client: null, response: fail(auth.code, auth.message, auth.status) }
    }
    audit.clientId = auth.client.id
    if (!hasScope(auth.client, scope)) {
      return { client: null, response: fail('forbidden', `Scope requis : ${scope}.`, 403) }
    }
    return { client: auth.client, response: null }
  }

  // GET /v1/catalog/days
  if (path === '/v1/catalog/days') {
    if (method !== 'GET') return fail('method_not_allowed', 'Méthode non autorisée.', 405, undefined, { Allow: 'GET' })
    const auth = await requireClient('content:read')
    if (!auth.client) return auth.response!
    const days = await getCatalogDays(env)
    return ok({ days })
  }

  // POST /v1/progress/batch — plusieurs profils en une requête (max 50)
  if (path === '/v1/progress/batch') {
    if (method !== 'POST') return fail('method_not_allowed', 'Méthode non autorisée.', 405, undefined, { Allow: 'POST' })
    const auth = await requireClient('progress:read')
    if (!auth.client) return auth.response!
    const bodyResult = await readJsonBody(request)
    if (!bodyResult.ok) return fail(bodyResult.code, bodyResult.message, bodyResult.code === 'payload_too_large' ? 413 : 400)
    const payloadResult = validateBatchPayload(bodyResult.value)
    if (!payloadResult.ok) return fail('validation_error', payloadResult.error, 400)
    const users = await getBatchProgressSummaries(env, auth.client.id, payloadResult.value.externalUserIds)
    return ok({ users })
  }

  // POST /v1/links — échange un code temporaire généré par l'utilisateur contre un lien
  if (path === '/v1/links') {
    if (method !== 'POST') return fail('method_not_allowed', 'Méthode non autorisée.', 405, undefined, { Allow: 'POST' })
    const auth = await requireClient('links:write')
    if (!auth.client) return auth.response!
    const bodyResult = await readJsonBody(request)
    if (!bodyResult.ok) return fail(bodyResult.code, bodyResult.message, bodyResult.code === 'payload_too_large' ? 413 : 400)
    const payloadResult = validateLinkPayload(bodyResult.value)
    if (!payloadResult.ok) return fail('validation_error', payloadResult.error, 400)
    const payload = payloadResult.value
    audit.externalUserId = payload.externalUserId

    const idempotencyHeader = request.headers.get('idempotency-key')
    let idempotencyKey: string | null = null
    if (idempotencyHeader !== null) {
      if (!isValidIdempotencyKey(idempotencyHeader)) {
        return fail('validation_error', 'Idempotency-Key invalide (8 à 200 caractères : lettres, chiffres, . _ : -).', 400)
      }
      idempotencyKey = idempotencyHeader
    }
    const requestHash = await computeRequestHash(method, path, payload)
    if (idempotencyKey) {
      const lookup = await lookupIdempotency(env, auth.client.id, idempotencyKey, requestHash)
      if (lookup.kind === 'conflict') return fail('idempotency_mismatch', 'Idempotency-Key déjà utilisée avec une autre requête.', 409)
      if (lookup.kind === 'hit') return ok(lookup.body, lookup.statusCode, { 'Idempotent-Replayed': 'true' })
    }

    const codeHash = await sha256Hex(payload.code)
    const nowIso = new Date().toISOString()
    let consumed: { user_id: string }[]
    try {
      consumed = await restJson<{ user_id: string }[]>(
        env,
        `/rest/v1/api_link_codes?code_hash=eq.${eq(codeHash)}&used_at=is.null&expires_at=gt.${eq(nowIso)}&select=user_id&limit=1`,
        {
          method: 'PATCH',
          headers: { Prefer: 'return=representation' },
          body: JSON.stringify({ used_at: nowIso, used_by_client_id: auth.client.id }),
        }
      )
    } catch {
      return fail('internal_error', 'Vérification du code de liaison impossible.', 500)
    }
    const userId = consumed[0]?.user_id
    if (!userId) return fail('validation_error', 'Code de liaison invalide ou expiré.', 400)
    audit.userId = userId

    try {
      const linkRows = await restJson<{ external_user_id: string; created_at: string }[]>(
        env,
        '/rest/v1/api_client_user_links?on_conflict=client_id,external_user_id&select=external_user_id,created_at',
        {
          method: 'POST',
          headers: { Prefer: 'resolution=merge-duplicates,return=representation' },
          body: JSON.stringify([{
            client_id: auth.client.id,
            external_user_id: payload.externalUserId,
            user_id: userId,
            created_at: nowIso,
          }]),
        }
      )
      const responseBody = {
        linked: true,
        externalUserId: payload.externalUserId,
        linkedAt: linkRows[0]?.created_at ?? nowIso,
      }
      if (idempotencyKey) await storeIdempotency(env, auth.client.id, idempotencyKey, requestHash, 200, responseBody)
      return ok(responseBody)
    } catch {
      return fail('internal_error', 'Enregistrement du lien impossible.', 500)
    }
  }

  // DELETE /v1/links/:externalUserId — délie un utilisateur à la demande du service
  if (segments[1] === 'links' && segments.length === 3) {
    if (method !== 'DELETE') return fail('method_not_allowed', 'Méthode non autorisée.', 405, undefined, { Allow: 'DELETE' })
    const externalUserId = segments[2]
    if (!isValidExternalUserId(externalUserId)) return fail('validation_error', 'Identifiant utilisateur externe invalide.', 400)
    const auth = await requireClient('links:write')
    if (!auth.client) return auth.response!
    audit.externalUserId = externalUserId

    const idempotencyHeader = request.headers.get('idempotency-key')
    let idempotencyKey: string | null = null
    if (idempotencyHeader !== null) {
      if (!isValidIdempotencyKey(idempotencyHeader)) {
        return fail('validation_error', 'Idempotency-Key invalide (8 à 200 caractères : lettres, chiffres, . _ : -).', 400)
      }
      idempotencyKey = idempotencyHeader
    }
    const requestHash = await computeRequestHash(method, path, null)
    if (idempotencyKey) {
      const lookup = await lookupIdempotency(env, auth.client.id, idempotencyKey, requestHash)
      if (lookup.kind === 'conflict') return fail('idempotency_mismatch', 'Idempotency-Key déjà utilisée avec une autre requête.', 409)
      if (lookup.kind === 'hit') return ok(lookup.body, lookup.statusCode, { 'Idempotent-Replayed': 'true' })
    }

    try {
      await restJson<unknown>(
        env,
        `/rest/v1/api_client_user_links?client_id=eq.${eq(auth.client.id)}&external_user_id=eq.${eq(externalUserId)}`,
        { method: 'DELETE', headers: { Prefer: 'return=minimal' } }
      )
    } catch {
      return fail('internal_error', 'Suppression du lien impossible.', 500)
    }
    const responseBody = { unlinked: true, externalUserId }
    if (idempotencyKey) await storeIdempotency(env, auth.client.id, idempotencyKey, requestHash, 200, responseBody)
    return ok(responseBody)
  }

  // /v1/users/:externalUserId/progress[/:dayNumber]
  if (segments[1] === 'users' && segments[3] === 'progress' && (segments.length === 4 || segments.length === 5)) {
    const externalUserId = segments[2]
    if (!isValidExternalUserId(externalUserId)) {
      return fail('validation_error', 'Identifiant utilisateur externe invalide.', 400)
    }
    const requiredScope = method === 'GET' ? 'progress:read' : (method === 'PUT' || method === 'DELETE') ? 'progress:write' : ''
    if (!requiredScope) return fail('method_not_allowed', 'Méthode non autorisée.', 405, undefined, { Allow: 'GET, PUT, DELETE' })
    const auth = await requireClient(requiredScope)
    if (!auth.client) return auth.response!
    const client = auth.client

    let userId: string | null
    try {
      userId = await findLinkedUserId(env, client.id, externalUserId)
    } catch {
      return fail('internal_error', 'Recherche de l’utilisateur liée impossible.', 500)
    }
    audit.externalUserId = externalUserId
    audit.userId = userId
    if (!userId) return fail('not_found', 'Utilisateur inconnu pour ce client API.', 404)

    if (segments.length === 4) {
      if (method !== 'GET') return fail('method_not_allowed', 'Méthode non autorisée.', 405, undefined, { Allow: 'GET' })
      const summary = await getProgressSummary(env, userId)
      return ok({ externalUserId, ...summary })
    }

    const dayNumber = parseDayNumber(segments[4])
    if (!dayNumber) return fail('validation_error', 'Le jour doit être un entier entre 1 et 180.', 400)

    if (method === 'GET') {
      const detail = await getDayProgress(env, userId, dayNumber)
      if (!detail) return fail('not_found', 'Jour introuvable ou non publié.', 404)
      return ok({ externalUserId, ...detail })
    }

    const idempotencyHeader = request.headers.get('idempotency-key')
    let idempotencyKey: string | null = null
    if (idempotencyHeader !== null) {
      if (!isValidIdempotencyKey(idempotencyHeader)) {
        return fail('validation_error', 'Idempotency-Key invalide (8 à 200 caractères : lettres, chiffres, . _ : -).', 400)
      }
      idempotencyKey = idempotencyHeader
    }

    if (method === 'PUT') {
      const bodyResult = await readJsonBody(request)
      if (!bodyResult.ok) return fail(bodyResult.code, bodyResult.message, bodyResult.code === 'payload_too_large' ? 413 : 400)
      const payloadResult = validateProgressPayload(bodyResult.value)
      if (!payloadResult.ok) return fail('validation_error', payloadResult.error, 400)
      const payload = payloadResult.value
      const requestHash = await computeRequestHash(method, path, payload)

      if (idempotencyKey) {
        const lookup = await lookupIdempotency(env, client.id, idempotencyKey, requestHash)
        if (lookup.kind === 'conflict') return fail('idempotency_mismatch', 'Idempotency-Key déjà utilisée avec une autre requête.', 409)
        if (lookup.kind === 'hit') return ok(lookup.body, lookup.statusCode, { 'Idempotent-Replayed': 'true' })
      }

      const result = await updateDayProgress(env, userId, dayNumber, payload)
      if (!result.ok) return fail(result.code, result.message, result.status, result.details)
      const responseBody = { externalUserId, ...result.detail }
      if (idempotencyKey) await storeIdempotency(env, client.id, idempotencyKey, requestHash, 200, responseBody)
      return ok(responseBody)
    }

    if (method === 'DELETE') {
      const requestHash = await computeRequestHash(method, path, null)
      if (idempotencyKey) {
        const lookup = await lookupIdempotency(env, client.id, idempotencyKey, requestHash)
        if (lookup.kind === 'conflict') return fail('idempotency_mismatch', 'Idempotency-Key déjà utilisée avec une autre requête.', 409)
        if (lookup.kind === 'hit') return ok(lookup.body, lookup.statusCode, { 'Idempotent-Replayed': 'true' })
      }
      const result = await removeDayProgress(env, userId, dayNumber)
      if (!result.ok) return fail(result.code, result.message, result.status, result.details)
      const responseBody = { externalUserId, ...result.detail }
      if (idempotencyKey) await storeIdempotency(env, client.id, idempotencyKey, requestHash, 200, responseBody)
      return ok(responseBody)
    }

    return fail('method_not_allowed', 'Méthode non autorisée.', 405, undefined, { Allow: 'GET, PUT, DELETE' })
  }

  return fail('not_found', 'Route introuvable.', 404)
}

const denoRuntime = (globalThis as { Deno?: { serve: (handler: (request: Request) => Promise<Response>) => unknown } }).Deno
if (denoRuntime?.serve) {
  const handle = async (request: Request): Promise<Response> => {
    const startedAt = Date.now()
    const requestId = newRequestId()
    const env = readEnv()
    const origin = request.headers.get('origin')
    const audit: AuditState = { clientId: null, externalUserId: null, userId: null, errorCode: null }
    let ipHash: string | null = null

    try {
      ipHash = await sha256Hex(clientIp(request))
      const method = request.method.toUpperCase()
      if (method !== 'OPTIONS') {
        const ipAllowed = await consumeQuota(env, `api-ip:${ipHash}`, env.ipRateLimitPerHour, 3600)
        if (!ipAllowed) {
          audit.errorCode = 'rate_limited'
          return errorResponse('rate_limited', 'Trop de requêtes depuis cette adresse.', 429, requestId, origin, env)
        }
      }
      const response = await handleRequest(request, env, requestId, origin, audit)
      if (method !== 'OPTIONS') {
        await writeAuditLog(env, {
          request_id: requestId,
          client_id: audit.clientId,
          method,
          path: normalizePath(new URL(request.url).pathname).slice(0, 500),
          status_code: response.status,
          error_code: audit.errorCode,
          external_user_id: audit.externalUserId,
          user_id: audit.userId,
          duration_ms: Math.max(0, Date.now() - startedAt),
          ip_hash: ipHash,
        })
      }
      return response
    } catch (error) {
      console.error('api: unhandled error', error instanceof Error ? error.message : 'unknown')
      audit.errorCode = 'internal_error'
      const response = errorResponse('internal_error', 'Erreur interne du service API.', 500, requestId, origin, env)
      try {
        await writeAuditLog(env, {
          request_id: requestId,
          client_id: audit.clientId,
          method: request.method.toUpperCase(),
          path: normalizePath(new URL(request.url).pathname).slice(0, 500),
          status_code: 500,
          error_code: 'internal_error',
          external_user_id: audit.externalUserId,
          user_id: audit.userId,
          duration_ms: Math.max(0, Date.now() - startedAt),
          ip_hash: ipHash,
        })
      } catch {
        // ignore
      }
      return response
    }
  }
  denoRuntime.serve(handle)
}
