import type { ApiEnv } from './api-http.ts'

export class SupabaseRestError extends Error {
  status: number
  body: string

  constructor(status: number, body: string) {
    super(`Supabase REST ${status}: ${body.slice(0, 300)}`)
    this.name = 'SupabaseRestError'
    this.status = status
    this.body = body
  }
}

export function restHeaders(env: ApiEnv, extra: Record<string, string> = {}): Record<string, string> {
  return {
    apikey: env.serviceRoleKey,
    Authorization: `Bearer ${env.serviceRoleKey}`,
    ...extra,
  }
}

export async function restRequest(env: ApiEnv, path: string, init: RequestInit = {}): Promise<Response> {
  if (!env.supabaseUrl || !env.serviceRoleKey) {
    throw new SupabaseRestError(503, 'Supabase service configuration missing')
  }
  const headers: Record<string, string> = {
    ...restHeaders(env),
    ...(init.body ? { 'Content-Type': 'application/json' } : {}),
    ...(init.headers as Record<string, string> | undefined),
  }
  return fetch(`${env.supabaseUrl}${path}`, { ...init, headers })
}

export async function restJson<T>(env: ApiEnv, path: string, init: RequestInit = {}): Promise<T> {
  const response = await restRequest(env, path, init)
  const text = await response.text()
  if (!response.ok) throw new SupabaseRestError(response.status, text)
  if (!text) return undefined as T
  return JSON.parse(text) as T
}

export async function consumeQuota(env: ApiEnv, bucket: string, limit: number, windowSeconds: number): Promise<boolean> {
  const result = await restJson<boolean>(env, '/rest/v1/rpc/consume_api_quota', {
    method: 'POST',
    body: JSON.stringify({ p_bucket: bucket, p_limit: limit, p_window_seconds: windowSeconds }),
  })
  return result === true
}

export function eq(value: string): string {
  return encodeURIComponent(value)
}
