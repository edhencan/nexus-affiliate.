-- NEXUS AFFILIATE: esquema inicial para Supabase.
-- Execute no SQL Editor. Depois configure autenticação e políticas antes de publicar.
create extension if not exists pgcrypto;

create table if not exists public.products (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 name text not null,
 category text,
 source text not null,
 original_url text,
 affiliate_url text,
 price numeric(12,2),
 commission_rate numeric(7,2),
 image_url text,
 rating numeric(3,2),
 status text not null default 'pending',
 checked_at timestamptz,
 created_at timestamptz not null default now()
);
create table if not exists public.campaigns (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 product_id uuid references public.products(id) on delete set null,
 channel text not null,
 title text,
 caption text,
 script text,
 status text not null default 'draft',
 created_at timestamptz not null default now()
);
create table if not exists public.publishing_queue (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 campaign_id uuid references public.campaigns(id) on delete cascade,
 channel text not null,
 scheduled_at timestamptz,
 status text not null default 'draft',
 published_url text,
 error_message text,
 created_at timestamptz not null default now()
);
create table if not exists public.analytics (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 product_id uuid references public.products(id) on delete cascade,
 channel text not null,
 clicks integer not null default 0,
 sales integer not null default 0,
 commission numeric(12,2) not null default 0,
 recorded_at timestamptz not null default now()
);

alter table public.products enable row level security;
alter table public.campaigns enable row level security;
alter table public.publishing_queue enable row level security;
alter table public.analytics enable row level security;

create policy "products owner only" on public.products for all
 using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "campaigns owner only" on public.campaigns for all
 using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "queue owner only" on public.publishing_queue for all
 using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "analytics owner only" on public.analytics for all
 using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Não armazene tokens OAuth em tabelas acessíveis ao cliente.
-- Guarde segredos em variáveis de ambiente/secret manager do backend.
