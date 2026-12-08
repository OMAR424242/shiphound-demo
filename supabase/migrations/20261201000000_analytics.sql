-- Analytics dashboard tables.
create table public.page_views (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users (id),
  path text not null,
  viewed_at timestamptz not null default now()
);
alter table public.page_views enable row level security;
create policy "owner reads page views" on public.page_views for select to authenticated
  using ((select auth.uid()) = user_id);

create table public.sessions (
  id uuid primary key,
  user_id uuid not null,
  token text not null
);
alter table public.sessions enable row level security;
create policy "owner reads sessions" on public.sessions for select to authenticated
  using ((select auth.uid()) = user_id);

create table public.feedback (
  id bigint generated always as identity primary key,
  user_id uuid not null,
  body text
);
alter table public.feedback enable row level security;
create policy "owner submits feedback" on public.feedback for insert to authenticated
  with check ((select auth.uid()) = user_id);
