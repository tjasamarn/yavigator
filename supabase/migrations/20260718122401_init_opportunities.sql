-- Yavigator: opportunities table
-- Run this in the Supabase SQL editor for your project.

create table if not exists opportunities (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text,
  url text,
  source text not null,              -- e.g. 'telegram:channelname', 'web:domain.com'
  location text,                     -- free text, e.g. "Berlin, Germany"
  deadline date,
  tags text[] default '{}',          -- e.g. {'volunteering','travel','erasmus'}
  raw_text text,                     -- original scraped text, for debugging/reprocessing
  scraped_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  unique (source, url)
);

create index if not exists opportunities_deadline_idx on opportunities (deadline);
create index if not exists opportunities_tags_idx on opportunities using gin (tags);

alter table opportunities enable row level security;

-- Public read access (adjust for production)
create policy "Public read access" on opportunities
  for select using (true);
