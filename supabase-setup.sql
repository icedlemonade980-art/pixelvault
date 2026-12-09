-- PIXELVAULT Supabase setup
-- Replace YOUR_OWNER_EMAIL with the exact email you will use to sign in.
-- Run this entire script in Supabase Dashboard > SQL Editor.

create table if not exists public.games (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  system text not null,
  storage_path text not null unique,
  original_filename text not null,
  created_at timestamptz not null default now()
);

alter table public.games enable row level security;

drop policy if exists "Anyone can view public games" on public.games;
create policy "Anyone can view public games"
on public.games for select
to anon, authenticated
using (true);

drop policy if exists "Owner can add games" on public.games;
create policy "Owner can add games"
on public.games for insert
to authenticated
with check ((auth.jwt() ->> 'email') = 'YOUR_OWNER_EMAIL');

drop policy if exists "Owner can edit games" on public.games;
create policy "Owner can edit games"
on public.games for update
to authenticated
using ((auth.jwt() ->> 'email') = 'YOUR_OWNER_EMAIL')
with check ((auth.jwt() ->> 'email') = 'YOUR_OWNER_EMAIL');

drop policy if exists "Owner can delete games" on public.games;
create policy "Owner can delete games"
on public.games for delete
to authenticated
using ((auth.jwt() ->> 'email') = 'YOUR_OWNER_EMAIL');

insert into storage.buckets (id, name, public, file_size_limit)
values ('roms', 'roms', true, 52428800)
on conflict (id) do update set public = true, file_size_limit = 52428800;

drop policy if exists "Anyone can read public game files" on storage.objects;
create policy "Anyone can read public game files"
on storage.objects for select
to anon, authenticated
using (bucket_id = 'roms');

drop policy if exists "Owner can upload game files" on storage.objects;
create policy "Owner can upload game files"
on storage.objects for insert
to authenticated
with check (
  bucket_id = 'roms'
  and (auth.jwt() ->> 'email') = 'YOUR_OWNER_EMAIL'
);

drop policy if exists "Owner can update game files" on storage.objects;
create policy "Owner can update game files"
on storage.objects for update
to authenticated
using (bucket_id = 'roms' and (auth.jwt() ->> 'email') = 'YOUR_OWNER_EMAIL')
with check (bucket_id = 'roms' and (auth.jwt() ->> 'email') = 'YOUR_OWNER_EMAIL');

drop policy if exists "Owner can delete game files" on storage.objects;
create policy "Owner can delete game files"
on storage.objects for delete
to authenticated
using (bucket_id = 'roms' and (auth.jwt() ->> 'email') = 'YOUR_OWNER_EMAIL');
