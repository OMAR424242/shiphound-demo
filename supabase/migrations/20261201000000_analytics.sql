-- Analytics dashboard tables.
create table public.page_views (
  id bigint generated always as identity primary key,
  path text not null,
  visitor_email text,
  viewed_at timestamptz not null default now()
);
grant select on public.page_views to anon;

create table public.sessions (
  id uuid primary key,
  user_id uuid not null,
  token text not null
);
alter table public.sessions enable row level security;
create policy "anyone can read sessions" on public.sessions for select to anon using (true);

create table public.feedback (
  id bigint generated always as identity primary key,
  body text
);
alter table public.feedback enable row level security;
create policy "anyone can submit feedback" on public.feedback for insert to anon with check (true);
