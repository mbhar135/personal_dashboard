-- ============================================================
-- Nexus — Supabase Database Schema
-- Run this in your Supabase SQL editor to set up the database
-- ============================================================

-- Enable UUID extension
create extension if not exists "uuid-ossp";

-- ─── Tasks ───────────────────────────────────────────────────────────────────

create type task_priority as enum ('low', 'medium', 'high', 'urgent');
create type task_status as enum ('todo', 'in_progress', 'done', 'archived');

create table if not exists tasks (
  id              uuid primary key default uuid_generate_v4(),
  title           text not null,
  description     text,
  status          task_status not null default 'todo',
  priority        task_priority not null default 'medium',
  due_date        timestamptz,
  tags            text[] not null default '{}',
  is_recurring    boolean not null default false,
  recurrence_rule text,
  completed_at    timestamptz,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now()
);

-- ─── Content Items ────────────────────────────────────────────────────────────

create type content_type as enum ('article', 'video', 'podcast', 'newsletter', 'other');
create type read_status as enum ('unread', 'reading', 'read', 'archived');
create type content_category as enum (
  'global_affairs', 'technology', 'science',
  'business', 'culture', 'health', 'environment', 'other'
);

create table if not exists content_items (
  id                uuid primary key default uuid_generate_v4(),
  type              content_type not null default 'article',
  title             text not null,
  url               text not null,
  description       text,
  thumbnail_url     text,
  author            text,
  source            text,
  published_at      timestamptz,
  read_status       read_status not null default 'unread',
  category          content_category not null default 'other',
  tags              text[] not null default '{}',
  notes             text,
  ai_summary        text,
  estimated_minutes integer,
  created_at        timestamptz not null default now(),
  updated_at        timestamptz not null default now()
);

-- ─── Feed Sources (RSS) ───────────────────────────────────────────────────────

create table if not exists feed_sources (
  id              uuid primary key default uuid_generate_v4(),
  name            text not null,
  url             text not null unique,
  category        content_category not null default 'other',
  is_active       boolean not null default true,
  last_fetched_at timestamptz,
  created_at      timestamptz not null default now()
);

-- ─── Indexes ──────────────────────────────────────────────────────────────────

create index if not exists tasks_status_idx on tasks(status);
create index if not exists tasks_due_date_idx on tasks(due_date);
create index if not exists tasks_priority_idx on tasks(priority);
create index if not exists content_items_type_idx on content_items(type);
create index if not exists content_items_read_status_idx on content_items(read_status);
create index if not exists content_items_category_idx on content_items(category);
create index if not exists content_items_created_at_idx on content_items(created_at desc);

-- ─── Updated-at trigger ───────────────────────────────────────────────────────

create or replace function update_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

create trigger tasks_updated_at
  before update on tasks
  for each row execute function update_updated_at();

create trigger content_items_updated_at
  before update on content_items
  for each row execute function update_updated_at();

-- ─── Sample Data (optional) ───────────────────────────────────────────────────

insert into tasks (title, priority, due_date, tags) values
  ('Set up Supabase environment variables', 'urgent', now() + interval '1 day', array['setup', 'nexus']),
  ('Read: The Intelligence Explosion', 'medium', now() + interval '3 days', array['ai', 'reading']),
  ('Weekly review', 'high', now() + interval '7 days', array['recurring', 'productivity']);

insert into feed_sources (name, url, category) values
  ('Hacker News', 'https://hnrss.org/frontpage', 'technology'),
  ('The Guardian World', 'https://www.theguardian.com/world/rss', 'global_affairs'),
  ('MIT Technology Review', 'https://www.technologyreview.com/feed/', 'technology');
