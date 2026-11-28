-- Shift180: allow the next lesson immediately after completing the previous one.
-- Existing completion records remain untouched.
create or replace function public.can_access_learning_day(p_day_number integer)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select case
    when p_day_number < 1 or p_day_number > 180 then false
    when p_day_number = 1 then true
    when (select auth.uid()) is null then false
    when exists (
      select 1
      from public.learning_days current_day
      join public.user_day_progress current_progress
        on current_progress.learning_day_id = current_day.id
      where current_day.day_number = p_day_number
        and current_progress.user_id = (select auth.uid())
        and current_progress.completed_at is not null
    ) then true
    else exists (
      select 1
      from public.learning_days previous_day
      join public.user_day_progress previous_progress
        on previous_progress.learning_day_id = previous_day.id
      where previous_day.day_number = p_day_number - 1
        and previous_progress.user_id = (select auth.uid())
        and previous_progress.completed_at is not null
    )
  end;
$$;

grant execute on function public.can_access_learning_day(integer) to anon, authenticated;
