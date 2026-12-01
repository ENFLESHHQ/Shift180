# Shift180 report mail

The `send-report` Supabase Edge Function sends in-app reports directly to the Enflesh report inbox. It does not write report text or screenshot files to the database or Supabase Storage.

Configure these Edge Function secrets in the Supabase dashboard (Project Settings → Edge Functions → Secrets):

- `RESEND_API_KEY`: a Resend API key (required)
- `SHIFT180_REPORT_TO`: destination inbox (required unless the private `report_to` row exists — see below; never committed)
- `SHIFT180_REPORT_FROM`: optional verified sender, for example `Shift180 <reports@example.com>` (defaults to `Shift180 <onboarding@resend.dev>`)

If `SHIFT180_REPORT_TO` is not set, the function falls back to the `report_to` row of `public.private_settings`. That table has RLS enabled with no policy and is readable only with the service role, so the inbox stays out of the public repository. Insert it once from the Supabase SQL editor:

```sql
insert into public.private_settings (key, value)
values ('report_to', 'your-inbox@example.com')
on conflict (key) do update set value = excluded.value, updated_at = now();
```

No personal address is committed to this repository: the function refuses to run (HTTP 503) when one of these secrets is missing. Verify the sender domain in Resend before testing.

The screenshot is sent as an email attachment in the request and is not persisted by Shift180. The function is deployed with JWT verification disabled so visitors — including offline users — can report issues without creating an account. Abuse is limited by:

- an origin allow-list (production domain + localhost),
- a honeypot field,
- strict field/attachment validation,
- a server-side quota (`consume_report_quota`, 5 reports per IP per hour and 100 per hour globally) stored in `report_rate_limit`. The table is service-role only and contains a hashed IP, never the raw address.

Provider errors are logged server-side and returned as a generic `email_delivery_failed`, so the Resend account configuration is never exposed to the browser.
