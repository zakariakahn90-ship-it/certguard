-- CertGuard Production Schema (Supabase / PostgreSQL)
-- Run this in Supabase Dashboard -> SQL Editor

create extension if not exists "pgcrypto";

create table if not exists public.organizations (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  industry text not null default 'dental',
  plan text not null default 'trial',
  created_at timestamptz not null default now()
);

create table if not exists public.credentials (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null references public.organizations(id) on delete cascade,
  title text not null,
  owner_name text not null,
  category text not null check (category in ('License', 'Inspection', 'Insurance', 'Certification')),
  issuer text not null,
  expiry_date date not null,
  fine_risk_usd integer not null default 0,
  last_reminded_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.reminder_logs (
  id uuid primary key default gen_random_uuid(),
  credential_id uuid not null references public.credentials(id) on delete cascade,
  channel text not null check (channel in ('email', 'sms', 'escalate')),
  recipient text not null,
  message_body text not null,
  sent_at timestamptz not null default now()
);

-- Enable Row-Level Security
alter table public.organizations enable row level security;
alter table public.credentials enable row level security;
alter table public.reminder_logs enable row level security;

create policy "Owners manage own organizations"
  on public.organizations for all
  using (auth.uid() = owner_id);

create policy "Org owners manage credentials"
  on public.credentials for all
  using (
    exists (
      select 1 from public.organizations o
      where o.id = credentials.org_id and o.owner_id = auth.uid()
    )
  );

create policy "Org owners view reminder logs"
  on public.reminder_logs for all
  using (
    exists (
      select 1 from public.credentials c
      join public.organizations o on o.id = c.org_id
      where c.id = reminder_logs.credential_id and o.owner_id = auth.uid()
    )
  );

create index if not exists idx_credentials_org_expiry on public.credentials(org_id, expiry_date);
