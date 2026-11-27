create extension if not exists pgcrypto;

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  avatar_url text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.learning_days (
  id uuid primary key default gen_random_uuid(),
  day_number integer not null unique check (day_number between 1 and 180),
  month_number integer not null check (month_number between 1 and 6),
  title text not null,
  summary text,
  lesson_content jsonb not null default '{}'::jsonb,
  video_url text,
  code_language text,
  starter_code text,
  expected_output text,
  published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (month_number = ((day_number - 1) / 30) + 1)
);

create table public.learning_checklist_items (
  id uuid primary key default gen_random_uuid(),
  learning_day_id uuid not null references public.learning_days(id) on delete cascade,
  position integer not null check (position > 0),
  label text not null,
  required boolean not null default true,
  unique (learning_day_id, position)
);

create table public.user_day_progress (
  user_id uuid not null references auth.users(id) on delete cascade,
  learning_day_id uuid not null references public.learning_days(id) on delete cascade,
  completed_at timestamptz,
  checklist_state jsonb not null default '{}'::jsonb,
  notes text,
  updated_at timestamptz not null default now(),
  primary key (user_id, learning_day_id)
);

create index learning_days_month_day_idx on public.learning_days(month_number, day_number);
create index user_day_progress_user_completed_idx on public.user_day_progress(user_id, completed_at);

alter table public.profiles enable row level security;
alter table public.learning_days enable row level security;
alter table public.learning_checklist_items enable row level security;
alter table public.user_day_progress enable row level security;

create policy "Profiles readable by owner" on public.profiles
  for select to authenticated using (id = (select auth.uid()));
create policy "Profiles insertable by owner" on public.profiles
  for insert to authenticated with check (id = (select auth.uid()));
create policy "Profiles updatable by owner" on public.profiles
  for update to authenticated using (id = (select auth.uid())) with check (id = (select auth.uid()));

create policy "Published learning days are readable" on public.learning_days
  for select to anon, authenticated using (published = true);
create policy "Published checklist items are readable" on public.learning_checklist_items
  for select to anon, authenticated using (
    exists (select 1 from public.learning_days d where d.id = learning_day_id and d.published = true)
  );

create policy "Progress owned by user" on public.user_day_progress
  for select to authenticated using (user_id = (select auth.uid()));
create policy "Users insert own progress" on public.user_day_progress
  for insert to authenticated with check (user_id = (select auth.uid()));
create policy "Users update own progress" on public.user_day_progress
  for update to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy "Users delete own progress" on public.user_day_progress
  for delete to authenticated using (user_id = (select auth.uid()));

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, full_name, avatar_url)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'full_name', ''),
    new.raw_user_meta_data ->> 'avatar_url'
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();
