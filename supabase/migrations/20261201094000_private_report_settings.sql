-- Private server-side settings for Edge Functions.
--
-- Used as a fallback when an Edge Function secret is not configured (for
-- example the report recipient inbox). The table has RLS enabled with no
-- policy, so it is unreachable with the anon or authenticated key: only the
-- service role used by Edge Functions can read it. No personal value is
-- committed to this repository; populate it from the Supabase dashboard or
-- with a service-role SQL editor.

create table if not exists public.private_settings (
  key text primary key,
  value text not null,
  updated_at timestamptz not null default now()
);

alter table public.private_settings enable row level security;
revoke all on table public.private_settings from anon, authenticated;
