create table public.learning_day_index (
  id uuid primary key references public.learning_days(id) on delete cascade,
  day_number integer not null unique check (day_number between 1 and 180),
  month_number integer not null check (month_number between 1 and 6)
);
insert into public.learning_day_index (id, day_number, month_number)
select id, day_number, month_number from public.learning_days
on conflict (day_number) do nothing;
alter table public.learning_day_index enable row level security;
create policy "Authenticated users can read day index" on public.learning_day_index
  for select to authenticated using (true);
