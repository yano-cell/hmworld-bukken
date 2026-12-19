-- 保有物件管理（令和8年12月18日、Claudeのアーティファクトから移行）
-- 支払い管理（hmworld-shiharai）と同じ Supabase プロジェクトに置く。ログインも同じ。
-- アーティファクト版の保存の形をそのまま使う：1行＝1文書（path が文書の場所、data が中身）
--   app/houses（戸建・土地などの一覧）、app/inbox（外から追加する物件の受け口）、bldgs/<id>（一棟物件）、
--   kpi/occ（入居率の記録）、kpi/cf-<年>・kpi/cfp-<年>（月次CF）、pay/<年月>（支払いのチェック）
-- 見るだけの人（柳澤様）は読めない・書けない
create table if not exists public.bukken_docs (
  path text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  updated_by text
);
alter table public.bukken_docs enable row level security;
drop policy if exists "bukken_docs rw" on public.bukken_docs;
create policy "bukken_docs rw" on public.bukken_docs for all to authenticated
  using (not public.is_viewer()) with check (not public.is_viewer());
do $$
begin
  if exists (select 1 from pg_publication where pubname = 'supabase_realtime' and not puballtables)
     and not exists (select 1 from pg_publication_tables where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'bukken_docs') then
    alter publication supabase_realtime add table public.bukken_docs;
  end if;
end $$;
