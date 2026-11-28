-- AI MONEY BOT: persistent workspace schema
-- Apply only after the linked Supabase project is restored and verified healthy.

create extension if not exists pgcrypto;

create table if not exists public.amb_products (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  network text,
  product_url text,
  affiliate_url text,
  commission_rate numeric(8,2),
  fit_score integer check (fit_score between 0 and 100),
  status text not null default 'candidate' check (status in ('candidate','approved','rejected','published')),
  source_url text,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.amb_campaigns (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  product_id uuid references public.amb_products(id) on delete set null,
  name text not null,
  channel text,
  clicks bigint not null default 0 check (clicks >= 0),
  commission numeric(12,2) not null default 0 check (commission >= 0),
  status text not null default 'draft' check (status in ('draft','active','paused','completed')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.amb_content_drafts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  product_id uuid references public.amb_products(id) on delete set null,
  channel text not null,
  title text,
  body text not null,
  source_urls text[] not null default '{}',
  review_status text not null default 'needs_review' check (review_status in ('needs_review','approved','rejected')),
  created_at timestamptz not null default now()
);

create table if not exists public.amb_job_runs (
  id uuid primary key default gen_random_uuid(),
  job_name text not null,
  status text not null check (status in ('started','succeeded','failed','skipped')),
  summary text,
  details jsonb not null default '{}'::jsonb,
  started_at timestamptz not null default now(),
  finished_at timestamptz
);

create index if not exists amb_products_user_created_idx on public.amb_products(user_id, created_at desc);
create index if not exists amb_campaigns_user_created_idx on public.amb_campaigns(user_id, created_at desc);
create index if not exists amb_drafts_user_created_idx on public.amb_content_drafts(user_id, created_at desc);

alter table public.amb_products enable row level security;
alter table public.amb_campaigns enable row level security;
alter table public.amb_content_drafts enable row level security;
alter table public.amb_job_runs enable row level security;

drop policy if exists "products owner access" on public.amb_products;
create policy "products owner access" on public.amb_products
for all to authenticated using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

drop policy if exists "campaigns owner access" on public.amb_campaigns;
create policy "campaigns owner access" on public.amb_campaigns
for all to authenticated using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

drop policy if exists "drafts owner access" on public.amb_content_drafts;
create policy "drafts owner access" on public.amb_content_drafts
for all to authenticated using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

-- Job history is private to backend/service role; no anon/authenticated policies.
revoke all on public.amb_job_runs from anon, authenticated;
grant select, insert, update, delete on public.amb_products, public.amb_campaigns, public.amb_content_drafts to authenticated;
