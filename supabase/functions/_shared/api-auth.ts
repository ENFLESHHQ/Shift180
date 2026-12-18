import {
  constantTimeEqual,
  parseApiKey,
  parseBearerToken,
  sha256Hex,
} from './api-core.ts'
import type { ApiClient, ApiErrorCode } from './api-core.ts'
import type { ApiEnv } from './api-http.ts'
import { consumeQuota, eq, restJson } from './api-supabase.ts'

export type AuthResult =
  | { ok: true; client: ApiClient }
  | { ok: false; code: ApiErrorCode; status: number; message: string }

type ClientRow = ApiClient

export async function authenticateApiKey(request: Request, env: ApiEnv): Promise<AuthResult> {
  const token = parseBearerToken(request.headers.get('authorization')) ?? request.headers.get('x-api-key')?.trim() ?? null
  const parsed = parseApiKey(token)
  if (!parsed) return { ok: false, code: 'unauthorized', status: 401, message: 'Clé API absente ou invalide.' }

  let rows: ClientRow[]
  try {
    rows = await restJson<ClientRow[]>(
      env,
      `/rest/v1/api_clients?key_prefix=eq.${eq(parsed.prefix)}&select=id,label,key_prefix,key_hash,scopes,rate_limit_per_hour,active,revoked_at`
    )
  } catch {
    return { ok: false, code: 'internal_error', status: 500, message: 'Vérification de la clé API indisponible.' }
  }
  const row = rows[0]
  if (!row) return { ok: false, code: 'unauthorized', status: 401, message: 'Clé API absente ou invalide.' }

  const hash = await sha256Hex(parsed.key)
  if (!constantTimeEqual(hash, row.key_hash)) {
    return { ok: false, code: 'unauthorized', status: 401, message: 'Clé API absente ou invalide.' }
  }
  if (!row.active || row.revoked_at) {
    return { ok: false, code: 'unauthorized', status: 401, message: 'Cette clé API a été révoquée.' }
  }

  try {
    await restJson<unknown>(env, `/rest/v1/api_clients?id=eq.${eq(row.id)}`, {
      method: 'PATCH',
      headers: { Prefer: 'return=minimal' },
      body: JSON.stringify({ last_used_at: new Date().toISOString() }),
    })
  } catch {
    // La mise à jour de last_used_at ne bloque pas la requête.
  }

  try {
    const allowed = await consumeQuota(env, `client:${row.id}`, row.rate_limit_per_hour, 3600)
    if (!allowed) {
      return { ok: false, code: 'rate_limited', status: 429, message: 'Quota horaire du client API dépassé.' }
    }
  } catch {
    return { ok: false, code: 'internal_error', status: 500, message: 'Contrôle du quota indisponible.' }
  }

  return {
    ok: true,
    client: {
      id: row.id,
      label: row.label,
      key_prefix: row.key_prefix,
      key_hash: row.key_hash,
      scopes: Array.isArray(row.scopes) ? row.scopes : [],
      rate_limit_per_hour: row.rate_limit_per_hour,
      active: row.active,
      revoked_at: row.revoked_at,
    },
  }
}

export function hasScope(client: ApiClient, scope: string): boolean {
  return client.scopes.includes(scope)
}

export async function findLinkedUserId(env: ApiEnv, clientId: string, externalUserId: string): Promise<string | null> {
  const rows = await restJson<{ user_id: string }[]>(
    env,
    `/rest/v1/api_client_user_links?client_id=eq.${eq(clientId)}&external_user_id=eq.${eq(externalUserId)}&select=user_id&limit=1`
  )
  return rows[0]?.user_id ?? null
}
