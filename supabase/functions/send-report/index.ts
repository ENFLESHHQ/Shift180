const RESEND_API_KEY = Deno.env.get('RESEND_API_KEY')?.trim()
const REPORT_FROM = Deno.env.get('SHIFT180_REPORT_FROM')?.trim() || 'Shift180 <onboarding@resend.dev>'
const REPORT_TO = Deno.env.get('SHIFT180_REPORT_TO')?.trim() || 'manuenrose.pro@gmail.com'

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

Deno.serve(async (request: Request) => {
  const origin = request.headers.get('origin')
  if (request.method === 'OPTIONS') return new Response('ok', { headers: corsHeaders(origin) })
  if (request.method !== 'POST') return json({ error: 'method_not_allowed' }, 405, origin)
  if (!allowedOrigin(origin)) return json({ error: 'origin_not_allowed' }, 403, origin)
  if (!RESEND_API_KEY) return json({ error: 'mail_service_not_configured' }, 503, origin)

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
    to: [REPORT_TO],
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
      console.error('Resend API error:', response.status, result)
      return json({
        error: 'email_delivery_failed',
        provider_status: response.status,
        provider_message: typeof result?.message === 'string' ? result.message : undefined,
      }, 502, origin)
    }
    return json({ ok: true, id: result.id }, 200, origin)
  } catch {
    return json({ error: 'email_provider_unreachable' }, 502, origin)
  }
})
