-- Amber · a universe — database setup
-- Paste this whole file into Supabase → SQL Editor → New query, then Run. (Owner email is already filled in.)

-- The one person allowed to edit. Change this to the email you will sign in with.
create or replace function public.is_owner() returns boolean
language sql stable as $$
  select coalesce(
    lower(auth.jwt() ->> 'email') = lower(
      'YOUR_EMAIL@example.com'
    ), false)
$$;

-- Your whole universe (stars, lights, records, birds), private to you.
create table if not exists public.universe (
  owner      uuid primary key references auth.users(id) on delete cascade,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- The copy visitors see: only records marked "Visible in the sky". Birds are never included.
create table if not exists public.public_view (
  id         int primary key default 1 check (id = 1),
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.universe    enable row level security;
alter table public.public_view enable row level security;

drop policy if exists "owner reads universe"   on public.universe;
drop policy if exists "owner inserts universe" on public.universe;
drop policy if exists "owner updates universe" on public.universe;
create policy "owner reads universe"   on public.universe for select using (auth.uid() = owner and public.is_owner());
create policy "owner inserts universe" on public.universe for insert with check (auth.uid() = owner and public.is_owner());
create policy "owner updates universe" on public.universe for update using (auth.uid() = owner and public.is_owner()) with check (auth.uid() = owner);

drop policy if exists "anyone reads public view"   on public.public_view;
drop policy if exists "owner inserts public view"  on public.public_view;
drop policy if exists "owner updates public view"  on public.public_view;
create policy "anyone reads public view"  on public.public_view for select using (true);
create policy "owner inserts public view" on public.public_view for insert with check (public.is_owner());
create policy "owner updates public view" on public.public_view for update using (public.is_owner()) with check (public.is_owner());

-- Photos and files. Each file gets a long random name; only you can upload or delete.
insert into storage.buckets (id, name, public) values ('media', 'media', true)
on conflict (id) do nothing;

drop policy if exists "owner uploads media" on storage.objects;
drop policy if exists "owner updates media" on storage.objects;
drop policy if exists "owner deletes media" on storage.objects;
create policy "owner uploads media" on storage.objects for insert to authenticated
  with check (bucket_id = 'media' and public.is_owner() and (storage.foldername(name))[1] = auth.uid()::text);
create policy "owner updates media" on storage.objects for update to authenticated
  using (bucket_id = 'media' and public.is_owner() and (storage.foldername(name))[1] = auth.uid()::text);
create policy "owner deletes media" on storage.objects for delete to authenticated
  using (bucket_id = 'media' and public.is_owner() and (storage.foldername(name))[1] = auth.uid()::text);
