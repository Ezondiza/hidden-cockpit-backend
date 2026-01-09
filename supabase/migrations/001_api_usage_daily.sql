-- File: supabase/migrations/001_api_usage_daily.sql
-- Version: v1.0.0
-- Project: The Hidden Cockpit – Aviation Mental Health
-- Description: API usage tracking

create table api_usage_daily (
  id uuid primary key default gen_random_uuid(),
  ip_address text not null,
  date_utc date not null,
  count integer not null default 0,
  created_at timestamptz default now(),
  unique (ip_address, date_utc)
);