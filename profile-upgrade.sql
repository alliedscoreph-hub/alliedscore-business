-- Add profile fields without replacing existing client records or RLS.
-- All fields in this column are visible to the authorized client and company staff.
alter table public.clients add column if not exists profile_details jsonb not null default '{}'::jsonb;
