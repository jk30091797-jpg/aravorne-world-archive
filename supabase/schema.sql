-- Aravorne World Archive: Supabase database foundation
-- Run this in Supabase SQL Editor after creating a project.
-- Row Level Security keeps DM-only entries visible only to their owner.
-- Never put a Supabase service_role key in the website.

create extension if not exists pgcrypto;

create table if not exists public.archive_entries (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  title text not null check (char_length(title) between 1 and 120),
  slug text not null check (char_length(slug) between 1 and 140),
  category text not null default 'Other'
    check (category in ('Kingdom','Settlement','Person','Faction','Deity','History','Legend','Quest','Item','Other')),
  realm text not null default '',
  summary text not null default '' check (char_length(summary) <= 500),
  content text not null default '',
  visibility text not null default 'dm'
    check (visibility in ('player','dm')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists archive_entries_owner_idx
  on public.archive_entries(owner_id);
create index if not exists archive_entries_visibility_idx
  on public.archive_entries(visibility);
create index if not exists archive_entries_category_idx
  on public.archive_entries(category);

create or replace function public.set_archive_entry_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists archive_entries_updated_at on public.archive_entries;
create trigger archive_entries_updated_at
before update on public.archive_entries
for each row execute function public.set_archive_entry_updated_at();

alter table public.archive_entries enable row level security;

drop policy if exists "Anyone can read player archive entries" on public.archive_entries;
create policy "Anyone can read player archive entries"
on public.archive_entries for select
to anon, authenticated
using (visibility = 'player');

drop policy if exists "Owners can read all their entries" on public.archive_entries;
create policy "Owners can read all their entries"
on public.archive_entries for select
to authenticated
using (auth.uid() = owner_id);

drop policy if exists "Owners can create entries" on public.archive_entries;
create policy "Owners can create entries"
on public.archive_entries for insert
to authenticated
with check (auth.uid() = owner_id);

drop policy if exists "Owners can update entries" on public.archive_entries;
create policy "Owners can update entries"
on public.archive_entries for update
to authenticated
using (auth.uid() = owner_id)
with check (auth.uid() = owner_id);

drop policy if exists "Owners can delete entries" on public.archive_entries;
create policy "Owners can delete entries"
on public.archive_entries for delete
to authenticated
using (auth.uid() = owner_id);

-- No public write policy is created. Anonymous visitors can only read
-- entries explicitly marked 'player'. DM entries require owner sign-in.
