-- Cours facultatifs : indépendants du parcours principal de 180 jours.
create table public.optional_courses (
  id text primary key,
  slug text not null unique,
  title text not null,
  subtitle text,
  description text not null default '',
  level text not null default 'Débutant',
  estimated_minutes integer not null default 0 check (estimated_minutes >= 0),
  position integer not null default 0,
  published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.optional_chapters (
  id uuid primary key default gen_random_uuid(),
  course_id text not null references public.optional_courses(id) on delete cascade,
  chapter_number integer not null check (chapter_number between 1 and 99),
  slug text not null,
  title text not null,
  summary text not null default '',
  lesson_content jsonb not null default '{"html":"","glossary":[],"checklist":[]}'::jsonb,
  video_resources jsonb not null default '[]'::jsonb,
  estimated_minutes integer not null default 0 check (estimated_minutes >= 0),
  published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (course_id, chapter_number),
  unique (course_id, slug)
);

create table public.user_optional_chapter_progress (
  user_id uuid not null references auth.users(id) on delete cascade,
  chapter_id uuid not null references public.optional_chapters(id) on delete cascade,
  course_id text not null references public.optional_courses(id) on delete cascade,
  completed_at timestamptz not null default now(),
  primary key (user_id, chapter_id)
);

create index optional_chapters_course_number_idx on public.optional_chapters(course_id, chapter_number);
create index user_optional_chapter_progress_user_course_idx on public.user_optional_chapter_progress(user_id, course_id);

alter table public.optional_courses enable row level security;
alter table public.optional_chapters enable row level security;
alter table public.user_optional_chapter_progress enable row level security;

-- Lecture publique des contenus publiés (comme learning_days), écriture réservée au service_role.
revoke insert, update, delete on public.optional_courses from anon, authenticated;
revoke insert, update, delete on public.optional_chapters from anon, authenticated;
revoke all on public.user_optional_chapter_progress from anon;
grant select on public.optional_courses to anon, authenticated;
grant select on public.optional_chapters to anon, authenticated;
grant select, insert, update, delete on public.user_optional_chapter_progress to authenticated;

create policy "Published optional courses are readable" on public.optional_courses
  for select to anon, authenticated using (published = true);

create policy "Published optional chapters are readable" on public.optional_chapters
  for select to anon, authenticated using (
    published = true
    and exists (
      select 1 from public.optional_courses c
      where c.id = course_id and c.published = true
    )
  );

create policy "Optional progress owned by user" on public.user_optional_chapter_progress
  for select to authenticated using (user_id = (select auth.uid()));

create policy "Users insert own optional progress" on public.user_optional_chapter_progress
  for insert to authenticated with check (user_id = (select auth.uid()));

create policy "Users update own optional progress" on public.user_optional_chapter_progress
  for update to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

create policy "Users delete own optional progress" on public.user_optional_chapter_progress
  for delete to authenticated using (user_id = (select auth.uid()));
