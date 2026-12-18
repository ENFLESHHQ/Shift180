import { isOriginAllowed } from './api-core.ts'
import type { ApiErrorCode } from './api-core.ts'

export type ApiEnv = {
  supabaseUrl: string
  serviceRoleKey: string
  allowedOrigins: string[]
  ipRateLimitPerHour: number
}

type DenoLike = {
  env: { get: (name: string) => string | undefined }
}

function denoEnv(): DenoLike['env'] | null {
  const deno = (globalThis as { Deno?: DenoLike }).Deno
  return deno ? deno.env : null
}

export function readEnv(): ApiEnv {
  const env = denoEnv()
  const get = (name: string, fallback = '') => (env ? env.get(name)?.trim() ?? fallback : fallback)
  const ipLimit = Number(get('API_IP_RATE_LIMIT_PER_HOUR', '1200'))
  return {
    supabaseUrl: get('SUPABASE_URL').replace(/\/+$/, ''),
    serviceRoleKey: get('SUPABASE_SERVICE_ROLE_KEY'),
    allowedOrigins: get('API_ALLOWED_ORIGINS').split(',').map(origin => origin.trim()).filter(Boolean),
    ipRateLimitPerHour: Number.isFinite(ipLimit) && ipLimit > 0 ? Math.floor(ipLimit) : 1200,
  }
}

export function newRequestId(): string {
  return globalThis.crypto.randomUUID()
}

export function clientIp(request: Request): string {
  const forwarded = request.headers.get('x-forwarded-for') ?? ''
  return forwarded.split(',')[0]?.trim() || request.headers.get('cf-connecting-ip') || request.headers.get('x-real-ip') || 'unknown'
}

export function corsHeaders(origin: string | null, env: ApiEnv): Record<string, string> {
  if (!origin || !isOriginAllowed(origin, env.allowedOrigins)) return { Vary: 'Origin' }
  return {
    'Access-Control-Allow-Origin': origin,
    'Access-Control-Allow-Headers': 'authorization, apikey, content-type, idempotency-key',
    'Access-Control-Allow-Methods': 'GET, PUT, DELETE, OPTIONS',
    Vary: 'Origin',
  }
}

export function jsonResponse(
  body: unknown,
  status: number,
  requestId: string,
  origin: string | null,
  env: ApiEnv,
  extraHeaders: Record<string, string> = {}
): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: {
      'Content-Type': 'application/json; charset=utf-8',
      'Cache-Control': 'no-store',
      'X-Request-Id': requestId,
      ...corsHeaders(origin, env),
      ...extraHeaders,
    },
  })
}

export function errorResponse(
  code: ApiErrorCode,
  message: string,
  status: number,
  requestId: string,
  origin: string | null,
  env: ApiEnv,
  details?: unknown,
  extraHeaders: Record<string, string> = {}
): Response {
  return jsonResponse({ error: { code, message, ...(details === undefined ? {} : { details }) } }, status, requestId, origin, env, extraHeaders)
}

export type BodyReadResult =
  | { ok: true; value: unknown; raw: string }
  | { ok: false; code: 'payload_too_large' | 'validation_error'; message: string }

export async function readJsonBody(request: Request, maxBytes = 32 * 1024): Promise<BodyReadResult> {
  let text: string
  try {
    text = await request.text()
  } catch {
    return { ok: false, code: 'validation_error', message: 'Le corps de la requête est illisible.' }
  }
  if (new TextEncoder().encode(text).length > maxBytes) {
    return { ok: false, code: 'payload_too_large', message: 'Le corps de la requête dépasse la taille autorisée.' }
  }
  if (!text.trim()) return { ok: false, code: 'validation_error', message: 'Un corps JSON est attendu.' }
  try {
    return { ok: true, value: JSON.parse(text) as unknown, raw: text }
  } catch {
    return { ok: false, code: 'validation_error', message: 'Le corps de la requête n’est pas un JSON valide.' }
  }
}

export type AuditEntry = {
  request_id: string
  client_id: string | null
  method: string
  path: string
  status_code: number
  error_code: string | null
  external_user_id: string | null
  user_id: string | null
  duration_ms: number
  ip_hash: string | null
}

export async function writeAuditLog(env: ApiEnv, entry: AuditEntry): Promise<void> {
  if (!env.supabaseUrl || !env.serviceRoleKey) return
  try {
    await fetch(`${env.supabaseUrl}/rest/v1/api_request_log`, {
      method: 'POST',
      headers: {
        apikey: env.serviceRoleKey,
        Authorization: `Bearer ${env.serviceRoleKey}`,
        'Content-Type': 'application/json',
        Prefer: 'return=minimal',
      },
      body: JSON.stringify([entry]),
    })
  } catch {
    // Le journal d'audit ne doit jamais casser la réponse API.
  }
}
