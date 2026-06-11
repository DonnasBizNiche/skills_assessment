-- MBN SEO Skills Assessment — Supabase Schema
-- Project: https://jphzpiquolmrpmbafokd.supabase.co

create table if not exists assessments (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz default now(),
  name text not null,
  email text not null,
  score integer not null,
  total integer not null,
  answers jsonb not null default '{}'
);

-- Allow anonymous inserts (assessment submissions)
alter table assessments enable row level security;

create policy "Allow anonymous insert"
  on assessments for insert
  with check (true);

create policy "Allow anonymous select own row"
  on assessments for select
  using (true);
