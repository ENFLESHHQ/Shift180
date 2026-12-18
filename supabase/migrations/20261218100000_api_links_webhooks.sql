-- API v1 : liaison autonome des utilisateurs, webhooks signés et tâches planifiées.

-- 1. Nouveau scope pour les clients API autorisés à lier/délier des comptes.
alter table public.api_clients drop constraint if exists api_clients_scopes_check;
alter table public.api_clients
  add constraint api_clients_scopes_check
  check (scopes <@ array['content:read', 'progress:read', 'progress:write', 'links:write']::text[]);

-- 2. Codes temporaires de liaison : l'utilisateur connecté génère un code dans
-- Paramètres → Connexions ; le backend tiers l'échange contre un lien via
-- POST /v1/links. Seul le hash SHA-256 est stocké.
create table if not exists public.api_link_codes (
  code_hash text primary key check (code_hash ~ '^[a-f0-9]{64}$'),
  user_id uuid not null references auth.users(id) on delete cascade,
  expires_at timestamptz not null,
  used_at timestamptz,
  used_by_client_id uuid references public.api_clients(id) on delete set null,
  created_at timestamptz not null default now()
);

create index if not exists api_link_codes_user_idx on public.api_link_codes(user_id);
create index if not exists api_link_codes_expires_idx on public.api_link_codes(expires_at);

alter table public.api_link_codes enable row level security;
revoke all on table public.api_link_codes from anon, authenticated;
grant select, insert, update, delete on table public.api_link_codes to service_role;

create or replace function public.create_api_link_code(p_ttl_seconds integer default 600)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_user uuid := auth.uid();
  v_alphabet text := 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  v_code text;
  v_hash text;
  v_i integer;
  v_ttl integer := greatest(120, least(coalesce(p_ttl_seconds, 600), 1800));
begin
  if v_user is null then
    raise exception 'authentication_required' using errcode = '28000';
  end if;

  delete from public.api_link_codes where user_id = v_user and used_at is null;
  delete from public.api_link_codes where expires_at < now() - interval '1 day';

  loop
    v_code := '';
    for v_i in 1..6 loop
      v_code := v_code || substr(v_alphabet, 1 + (get_byte(extensions.gen_random_bytes(1), 0) % length(v_alphabet)), 1);
    end loop;
    v_hash := encode(extensions.digest(v_code, 'sha256'), 'hex');
    begin
      insert into public.api_link_codes (code_hash, user_id, expires_at)
      values (v_hash, v_user, now() + make_interval(secs => v_ttl));
      exit;
    exception when unique_violation then
      -- Collision improbable : on retire un nouveau code.
    end;
  end loop;

  return v_code;
end;
$$;

revoke all on function public.create_api_link_code(integer) from public, anon;
grant execute on function public.create_api_link_code(integer) to authenticated;

create or replace function public.list_my_api_links()
returns table (
  client_id uuid,
  label text,
  key_prefix text,
  external_user_id text,
  linked_at timestamptz
)
language sql
security definer
set search_path = ''
as $$
  select l.client_id, c.label, c.key_prefix, l.external_user_id, l.created_at
  from public.api_client_user_links l
  join public.api_clients c on c.id = l.client_id
  where l.user_id = auth.uid() and c.active = true
  order by l.created_at desc;
$$;

revoke all on function public.list_my_api_links() from public, anon;
grant execute on function public.list_my_api_links() to authenticated;

create or replace function public.revoke_my_api_link(p_client_id uuid)
returns integer
language sql
security definer
set search_path = ''
as $$
  with deleted as (
    delete from public.api_client_user_links
    where user_id = auth.uid() and client_id = p_client_id
    returning 1
  )
  select count(*)::integer from deleted;
$$;

revoke all on function public.revoke_my_api_link(uuid) from public, anon;
grant execute on function public.revoke_my_api_link(uuid) to authenticated;

-- 3. Webhooks : un ou plusieurs endpoints par client API, signés HMAC-SHA256.
create table if not exists public.api_webhooks (
  id uuid primary key default gen_random_uuid(),
  client_id uuid not null references public.api_clients(id) on delete cascade,
  url text not null check (url ~ '^https://'),
  secret text not null check (char_length(secret) between 32 and 128),
  events text[] not null default array['progress.completed']::text[],
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (events <@ array['progress.completed']::text[]),
  check (cardinality(events) > 0)
);

create index if not exists api_webhooks_client_idx on public.api_webhooks(client_id);

create table if not exists public.api_webhook_deliveries (
  id uuid primary key default gen_random_uuid(),
  webhook_id uuid references public.api_webhooks(id) on delete set null,
  client_id uuid references public.api_clients(id) on delete set null,
  event text not null check (event in ('progress.completed')),
  payload jsonb not null,
  status text not null default 'pending' check (status in ('pending', 'delivered', 'failed')),
  attempts integer not null default 0,
  request_id bigint,
  last_status_code integer,
  last_error text,
  next_attempt_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  delivered_at timestamptz
);

create index if not exists api_webhook_deliveries_pending_idx
  on public.api_webhook_deliveries(status, next_attempt_at)
  where status = 'pending';

alter table public.api_webhooks enable row level security;
alter table public.api_webhook_deliveries enable row level security;
revoke all on table public.api_webhooks from anon, authenticated;
revoke all on table public.api_webhook_deliveries from anon, authenticated;
grant select, insert, update, delete on table public.api_webhooks to service_role;
grant select, insert, update, delete on table public.api_webhook_deliveries to service_role;

-- File d'attente : chaque validation de jour crée une livraison par webhook actif
-- du client qui a lié l'utilisateur.
create or replace function public.queue_progress_webhooks()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_day_number integer;
  v_webhook record;
  v_delivery_id uuid;
  v_payload jsonb;
begin
  if new.completed_at is null then
    return new;
  end if;
  if tg_op = 'UPDATE' and old.completed_at is not null then
    return new;
  end if;

  select d.day_number into v_day_number
  from public.learning_days d
  where d.id = new.learning_day_id;
  if v_day_number is null then
    return new;
  end if;

  for v_webhook in
    select w.id as webhook_id, w.client_id, l.external_user_id
    from public.api_webhooks w
    join public.api_client_user_links l
      on l.client_id = w.client_id and l.user_id = new.user_id
    where w.active = true and 'progress.completed' = any(w.events)
  loop
    v_delivery_id := gen_random_uuid();
    v_payload := jsonb_build_object(
      'id', v_delivery_id,
      'event', 'progress.completed',
      'createdAt', to_char(now() at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'),
      'data', jsonb_build_object(
        'externalUserId', v_webhook.external_user_id,
        'dayNumber', v_day_number,
        'completedAt', to_char(new.completed_at at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"')
      )
    );
    insert into public.api_webhook_deliveries
      (id, webhook_id, client_id, event, payload, status, attempts, next_attempt_at)
    values
      (v_delivery_id, v_webhook.webhook_id, v_webhook.client_id, 'progress.completed', v_payload, 'pending', 0, now());
  end loop;

  return new;
end;
$$;

revoke all on function public.queue_progress_webhooks() from public, anon, authenticated;

drop trigger if exists on_user_day_progress_webhook on public.user_day_progress;
create trigger on_user_day_progress_webhook
  after insert or update of completed_at on public.user_day_progress
  for each row execute function public.queue_progress_webhooks();

-- Envoi HTTP async via pg_net, avec reprise exponentielle (5 tentatives).
create extension if not exists pg_net;
create extension if not exists pg_cron;

create or replace function public.process_webhook_deliveries()
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_delivery record;
  v_body text;
  v_signature text;
  v_request_id bigint;
begin
  -- Réconcilier les réponses pg_net déjà arrivées.
  with responses as (
    select d.id, r.status_code, r.error_msg
    from public.api_webhook_deliveries d
    join net._http_response r on r.id = d.request_id
    where d.status = 'pending' and d.request_id is not null
  )
  update public.api_webhook_deliveries d
     set status = case
           when responses.status_code between 200 and 299 then 'delivered'
           when d.attempts >= 5 then 'failed'
           else 'pending'
         end,
         last_status_code = responses.status_code,
         last_error = case
           when responses.status_code between 200 and 299 then null
           else coalesce(responses.error_msg, 'HTTP ' || responses.status_code::text)
         end,
         delivered_at = case
           when responses.status_code between 200 and 299 then now()
           else null
         end,
         request_id = null,
         next_attempt_at = case
           when responses.status_code between 200 and 299 then d.next_attempt_at
           when d.attempts >= 5 then d.next_attempt_at
           else now() + make_interval(secs => (60 * power(2, least(d.attempts, 6)))::double precision)
         end
    from responses
    where d.id = responses.id;

  -- Envoyer les livraisons dues.
  for v_delivery in
    select d.id, d.payload, d.event, w.url, w.secret
    from public.api_webhook_deliveries d
    join public.api_webhooks w on w.id = d.webhook_id
    where d.status = 'pending'
      and d.request_id is null
      and d.attempts < 5
      and d.next_attempt_at <= now()
      and w.active = true
    order by d.created_at
    limit 50
  loop
    v_body := v_delivery.payload::text;
    v_signature := 'sha256=' || encode(extensions.hmac(v_body, v_delivery.secret, 'sha256'), 'hex');
    v_request_id := net.http_post(
      url := v_delivery.url,
      body := v_delivery.payload,
      headers := jsonb_build_object(
        'Content-Type', 'application/json',
        'User-Agent', 'Shift180-Webhook/1',
        'X-Shift180-Event', v_delivery.event,
        'X-Shift180-Delivery', v_delivery.id::text,
        'X-Shift180-Signature', v_signature
      ),
      timeout_milliseconds := 5000
    );
    update public.api_webhook_deliveries
       set request_id = v_request_id, attempts = attempts + 1
     where id = v_delivery.id;
  end loop;
end;
$$;

revoke all on function public.process_webhook_deliveries() from public, anon, authenticated;
grant execute on function public.process_webhook_deliveries() to service_role;

-- Ménage : intègre les codes de liaison et les livraisons webhook.
create or replace function public.prune_api_state()
returns void
language sql
security definer
set search_path = ''
as $$
  delete from public.api_rate_limit where window_start < now() - interval '7 days';
  delete from public.api_idempotency_keys where expires_at < now();
  delete from public.api_request_log where created_at < now() - interval '180 days';
  delete from public.api_link_codes where expires_at < now() - interval '1 day';
  delete from public.api_webhook_deliveries where created_at < now() - interval '90 days';
$$;

revoke all on function public.prune_api_state() from public, anon, authenticated;
grant execute on function public.prune_api_state() to service_role;

-- Planification : envoi des webhooks chaque minute, ménage quotidien.
select cron.schedule('shift180-webhook-dispatch', '* * * * *', $cron$select public.process_webhook_deliveries();$cron$);
select cron.schedule('shift180-api-prune', '17 3 * * *', $cron$select public.prune_api_state();$cron$);
