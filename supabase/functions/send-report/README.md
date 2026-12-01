# Shift180 report mail

The `send-report` Supabase Edge Function sends in-app reports directly to the Enflesh report inbox. It does not write report text or screenshot files to the database or Supabase Storage.

Configure these Edge Function secrets in the Supabase dashboard (Project Settings → Edge Functions → Secrets):

- `RESEND_API_KEY`: a Resend API key (required)
- `SHIFT180_REPORT_FROM`: optional verified sender, for example `Shift180 <reports@your-verified-domain>` (defaults to `Shift180 <onboarding@resend.dev>`)
- `SHIFT180_REPORT_TO`: optional recipient inbox (defaults to `manuenrose.pro@gmail.com`)

Verify the sender domain in Resend before testing. The destination inbox is configured in the function.

The screenshot is sent as an email attachment in the request and is not persisted by Shift180. The function is deployed with JWT verification disabled so visitors can report issues without creating an account; origin checks, a honeypot, field validation, and attachment size/type checks are applied.
