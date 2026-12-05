-- 006: カテゴリごとの月の予算(v29)。
-- 予算は毎月同じ金額。空(null)は「予算なし」。
-- 何度実行しても大丈夫です。
alter table public.categories
  add column if not exists budget integer
  check (budget is null or budget between 1 and 100000000);
