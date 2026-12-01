const RESEND_API_KEY = Deno.env.get('RESEND_API_KEY')?.trim()
const REPORT_FROM = Deno.env.get('SHIFT180_REPORT_FROM')?.trim() || 'Shift180 <onboarding@resend.dev>'
const REPORT_TO = Deno.env.get('SHIFT180_REPORT_TO')?.trim()
const SUPABASE_URL = Deno.env.get('SUPABASE_URL')?.trim()
const SERVICE_ROLE_KEY = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')?.trim()

const allowedOrigin = (origin: string | null) => !!origin && (
  origin === 'https://shift180.pages.dev' ||
  /^http:\/\/(localhost|127\.0\.0\.1)(:\d+)?$/.test(origin) ||
  /^https:\/\/([a-z0-9-]+\.)?shift180\.pages\.dev$/.test(origin)
)

function corsHeaders(origin: string | null) {
  return {
    'Access-Control-Allow-Origin': allowedOrigin(origin) ? origin! : 'https://shift180.pages.dev',
    'Access-Control-Allow-Headers': 'authorization, apikey, content-type, x-client-info',
    'Access-Control-Allow-Methods': 'POST, OPTIONS',
    'Vary': 'Origin',
  }
}

function json(body: unknown, status: number, origin: string | null) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders(origin), 'Content-Type': 'application/json' },
  })
}

function escapeHtml(value: string) {
  return value.replace(/[&<>"']/g, (char) => ({
    '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;',
  }[char] || char))
}

// Client IP, set by the Supabase gateway / Cloudflare in front of the function.
function clientIp(request: Request) {
  const forwarded = request.headers.get('x-forwarded-for') ?? ''
  return forwarded.split(',')[0]?.trim() || request.headers.get('cf-connecting-ip') || 'unknown'
}

async function sha256(value: string) {
  const bytes = new TextEncoder().encode(value)
  const digest = await crypto.subtle.digest('SHA-256', bytes)
  return [...new Uint8Array(digest)].map((b) => b.toString(16).padStart(2, '0')).join('')
}

// Server-side quota stored in Postgres. The table is service-role only and is
// called through a function that is not exposed to anon/authenticated roles.
async function withinQuota(bucket: string, limit: number, windowSeconds: number) {
  if (!SUPABASE_URL || !SERVICE_ROLE_KEY) {
    console.error('send-report: missing SUPABASE_URL or SUPABASE_SERVICE_ROLE_KEY, quota skipped')
    return true
  }
  try {
    const response = await fetch(`${SUPABASE_URL}/rest/v1/rpc/consume_report_quota`, {
      method: 'POST',
      headers: {
        'apikey': SERVICE_ROLE_KEY,
        'Authorization': `Bearer ${SERVICE_ROLE_KEY}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({ p_bucket: bucket, p_limit: limit, p_window_seconds: windowSeconds }),
    })
    if (!response.ok) {
      console.error('send-report: quota check failed', response.status)
      return true
    }
    return (await response.json()) === true
  } catch (error) {
    console.error('send-report: quota check unreachable', error)
    return true
  }
}

async function resolveReportRecipient() {
  if (REPORT_TO) return REPORT_TO
  if (!SUPABASE_URL || !SERVICE_ROLE_KEY) return ''
  try {
    const response = await fetch(SUPABASE_URL + '/rest/v1/private_settings?key=eq.report_to&select=value', {
      headers: { apikey: SERVICE_ROLE_KEY, Authorization: 'Bearer ' + SERVICE_ROLE_KEY },
    })
    if (!response.ok) return ''
    const rows = await response.json()
    return typeof rows?.[0]?.value === 'string' ? rows[0].value.trim() : ''
  } catch {
    return ''
  }
}

Deno.serve(async (request: Request) => {
  const origin = request.headers.get('origin')
  if (request.method === 'OPTIONS') return new Response('ok', { headers: corsHeaders(origin) })
  if (request.method !== 'POST') return json({ error: 'method_not_allowed' }, 405, origin)
  if (!allowedOrigin(origin)) return json({ error: 'origin_not_allowed' }, 403, origin)
  const recipient = await resolveReportRecipient()
  if (!RESEND_API_KEY || !recipient) return json({ error: 'mail_service_not_configured' }, 503, origin)

  let payload: {
    name?: unknown; email?: unknown; message?: unknown; website?: unknown;
    screenshot?: { filename?: unknown; contentType?: unknown; content?: unknown } | null
  }
  try { payload = await request.json() } catch { return json({ error: 'invalid_json' }, 400, origin) }

  // Honeypot field: silently accept bots without sending mail.
  if (typeof payload.website === 'string' && payload.website.trim()) return json({ ok: true }, 200, origin)

  const name = typeof payload.name === 'string' ? payload.name.trim() : ''
  const email = typeof payload.email === 'string' ? payload.email.trim() : ''
  const message = typeof payload.message === 'string' ? payload.message.trim() : ''
  if (!name || name.length > 120 || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email) || email.length > 254 || message.length < 10 || message.length > 8000) {
    return json({ error: 'invalid_fields' }, 400, origin)
  }

  const ipHash = await sha256(clientIp(request))
  const [ipAllowed, globalAllowed] = await Promise.all([
    withinQuota(`ip:${ipHash}`, 5, 3600),
    withinQuota('global', 100, 3600),
  ])
  if (!ipAllowed || !globalAllowed) {
    return json({ error: 'rate_limited' }, 429, origin)
  }

  const attachments: Array<{ filename: string; content: string }> = []
  const screenshot = payload.screenshot
  if (screenshot) {
    const allowedTypes = ['image/png', 'image/jpeg', 'image/webp']
    if (typeof screenshot.filename !== 'string' || typeof screenshot.contentType !== 'string' || !allowedTypes.includes(screenshot.contentType) || typeof screenshot.content !== 'string' || screenshot.content.length > 5_600_000 || !/^[A-Za-z0-9+/]+=*$/.test(screenshot.content)) {
      return json({ error: 'invalid_attachment' }, 400, origin)
    }
    const filename = screenshot.filename.replace(/[^a-zA-Z0-9._-]/g, '_').slice(-100) || 'capture.png'
    attachments.push({ filename, content: screenshot.content })
  }

  const html = `<h2>Signalement Shift180</h2><p><strong>Nom :</strong> ${escapeHtml(name)}</p><p><strong>E-mail :</strong> ${escapeHtml(email)}</p><h3>Description</h3><p style="white-space:pre-wrap">${escapeHtml(message)}</p><p>Capture jointe : ${attachments.length ? 'oui' : 'non'}</p>`
  const mail: Record<string, unknown> = {
    from: REPORT_FROM,
    to: [recipient],
    reply_to: email,
    subject: `Shift180 — Signalement de ${name.slice(0, 80)}`,
    html,
  }
  if (attachments.length) mail.attachments = attachments

  try {
    const response = await fetch('https://api.resend.com/emails', {
      method: 'POST',
      headers: { Authorization: `Bearer ${RESEND_API_KEY}`, 'Content-Type': 'application/json' },
      body: JSON.stringify(mail),
    })
    const result = await response.json().catch(() => ({}))
    if (!response.ok) {
      // Never forward provider details to the browser: they can reveal account
      // configuration. Keep them in the function logs only.
      console.error('Resend API error:', response.status, result)
      return json({ error: 'email_delivery_failed' }, 502, origin)
    }
    return json({ ok: true }, 200, origin)
  } catch {
    return json({ error: 'email_provider_unreachable' }, 502, origin)
  }
})
