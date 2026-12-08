create table public.todos (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users (id),
  title text not null
);
alter table public.todos enable row level security;
create policy "owner reads" on public.todos for select to authenticated
  using ((select auth.uid()) = user_id);
create policy "owner writes" on public.todos for insert to authenticated
  with check ((select auth.uid()) = user_id);

create table public.profiles (
  id uuid primary key references auth.users (id),
  user_id uuid not null,
  display_name text
);
alter table public.profiles enable row level security;
create policy "owner reads profile" on public.profiles for select to authenticated
  using ((select auth.uid()) = user_id);
