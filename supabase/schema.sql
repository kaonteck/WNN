-- 나의 글쓰기 공간: 폴더와 글 테이블
-- 각 행은 만든 사람(user_id)만 읽고 쓸 수 있다 (RLS).

create table if not exists public.folders (
  id          text primary key,
  user_id     uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name        text not null,
  created_at  bigint not null default (extract(epoch from now()) * 1000)::bigint
);

create table if not exists public.notes (
  id          text primary key,
  user_id     uuid not null default auth.uid() references auth.users(id) on delete cascade,
  folder_id   text references public.folders(id) on delete set null,
  title       text not null default '',
  body        text not null default '',
  html        text not null default '',
  bookmarks   jsonb not null default '[]'::jsonb,
  created_at  bigint not null default (extract(epoch from now()) * 1000)::bigint,
  updated_at  bigint not null default (extract(epoch from now()) * 1000)::bigint
);

create index if not exists folders_user_id_idx on public.folders(user_id);
create index if not exists notes_user_id_idx   on public.notes(user_id);
create index if not exists notes_folder_id_idx on public.notes(folder_id);

alter table public.folders enable row level security;
alter table public.notes   enable row level security;

create policy "folders: own rows - select" on public.folders for select to authenticated using ((select auth.uid()) = user_id);
create policy "folders: own rows - insert" on public.folders for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "folders: own rows - update" on public.folders for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "folders: own rows - delete" on public.folders for delete to authenticated using ((select auth.uid()) = user_id);

create policy "notes: own rows - select" on public.notes for select to authenticated using ((select auth.uid()) = user_id);
create policy "notes: own rows - insert" on public.notes for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "notes: own rows - update" on public.notes for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "notes: own rows - delete" on public.notes for delete to authenticated using ((select auth.uid()) = user_id);
