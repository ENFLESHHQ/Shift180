insert into public.learning_days (day_number, month_number, title, published)
select n, ((n - 1) / 30) + 1, 'Leçon ' || lpad(n::text, 3, '0'), false
from generate_series(1, 180) as n
on conflict (day_number) do nothing;
