-- Anti-abuse storage for the public contact form (send-report Edge Function).
--
-- The function is intentionally callable without a session (offline users can
-- report an issue), so it must throttle requests by itself. Each caller gets a
-- small hourly quota keyed by a hashed IP, plus a global ceiling that protects
-- the Resend account from a distributed flood.
--
-- This table contains no personal data: only a SHA-256 hash of the IP, a window
-- start and a counter. It is readable/writable by the service role only.

create table if not exists public.report_rate_limit (
  bucket text primary key,
  window_start timestamptz not null default now(),
  count integer not null default 0
);

alter table public.report_rate_limit enable row level security;
revoke all on table public.report_rate_limit from anon, authenticated;

create or replace function public.consume_report_quota(
  p_bucket text,
  p_limit integer,
  p_window_seconds integer
)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_now timestamptz := now();
  v_count integer;
begin
  if p_limit < 1 or p_window_seconds < 1 then
    return false;
  end if;

  insert into public.report_rate_limit as r (bucket, window_start, count)
  values (p_bucket, v_now, 1)
  on conflict (bucket) do update
    set count = case
          when r.window_start < v_now - make_interval(secs => p_window_seconds) then 1
          else r.count + 1
        end,
        window_start = case
          when r.window_start < v_now - make_interval(secs => p_window_seconds) then v_now
          else r.window_start
        end
  returning r.count into v_count;

  return v_count <= p_limit;
end;
$$;

revoke all on function public.consume_report_quota(text, integer, integer) from public, anon, authenticated;
grant execute on function public.consume_report_quota(text, integer, integer) to service_role;

-- Housekeeping: drop stale buckets so the table stays tiny.
create or replace function public.prune_report_rate_limit()
returns void
language sql
security definer
set search_path = ''
as $$
  delete from public.report_rate_limit where window_start < now() - interval '7 days';
$$;

revoke all on function public.prune_report_rate_limit() from public, anon, authenticated;
grant execute on function public.prune_report_rate_limit() to service_role;
