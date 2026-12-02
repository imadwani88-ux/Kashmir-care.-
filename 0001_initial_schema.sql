-- Kashmir Care starter schema. Apply only to a NEW Supabase development project.
-- This schema is a foundation, not a production-ready clinical system.
create extension if not exists pgcrypto;

create type public.app_role as enum ('patient','lab_admin','pathologist','doctor','phlebotomist','ambulance_staff','super_admin');
create type public.subscription_status as enum ('pending','active','expired','cancelled');
create type public.booking_status as enum ('requested','confirmed','sample_collected','processing','completed','cancelled');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  phone text,
  created_at timestamptz not null default now()
);

create table public.user_roles (
  user_id uuid not null references auth.users(id) on delete cascade,
  role public.app_role not null default 'patient',
  created_at timestamptz not null default now(),
  primary key (user_id, role)
);

create table public.families (
  id uuid primary key default gen_random_uuid(),
  account_holder uuid not null references auth.users(id),
  created_at timestamptz not null default now()
);

create table public.family_members (
  id uuid primary key default gen_random_uuid(),
  family_id uuid not null references public.families(id) on delete cascade,
  linked_user_id uuid references auth.users(id),
  display_name text not null,
  relationship text,
  birth_date date,
  is_account_holder boolean not null default false,
  created_at timestamptz not null default now()
);

create table public.subscription_plans (
  id uuid primary key default gen_random_uuid(),
  plan_code text unique not null,
  display_name text not null,
  member_count integer not null check (member_count between 1 and 6),
  price_inr integer not null check (price_inr >= 0),
  duration_months integer not null default 12 check (duration_months = 12),
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.subscriptions (
  id uuid primary key default gen_random_uuid(),
  family_id uuid not null references public.families(id),
  plan_id uuid not null references public.subscription_plans(id),
  status public.subscription_status not null default 'pending',
  starts_at timestamptz,
  ends_at timestamptz,
  payment_reference text,
  created_at timestamptz not null default now(),
  check (ends_at is null or starts_at is null or ends_at > starts_at)
);

create table public.checkup_entitlements (
  id uuid primary key default gen_random_uuid(),
  subscription_id uuid not null references public.subscriptions(id) on delete cascade,
  family_member_id uuid not null references public.family_members(id),
  allocated integer not null default 4 check (allocated = 4),
  used integer not null default 0 check (used between 0 and allocated),
  unique(subscription_id, family_member_id)
);

create table public.test_catalog (
  id uuid primary key default gen_random_uuid(),
  test_code text unique not null,
  name text not null,
  description text,
  subscriber_price_inr integer not null check (subscriber_price_inr >= 0),
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.bookings (
  id uuid primary key default gen_random_uuid(),
  family_id uuid not null references public.families(id),
  family_member_id uuid not null references public.family_members(id),
  subscription_id uuid references public.subscriptions(id),
  booking_type text not null check (booking_type in ('annual_checkup','individual_test')),
  test_id uuid references public.test_catalog(id),
  status public.booking_status not null default 'requested',
  preferred_at timestamptz,
  collection_address text,
  created_at timestamptz not null default now()
);

-- Enable RLS now; production policies must be carefully reviewed and tested
-- before connecting any real patient data.
alter table public.profiles enable row level security;
alter table public.user_roles enable row level security;
alter table public.families enable row level security;
alter table public.family_members enable row level security;
alter table public.subscription_plans enable row level security;
alter table public.subscriptions enable row level security;
alter table public.checkup_entitlements enable row level security;
alter table public.test_catalog enable row level security;
alter table public.bookings enable row level security;

-- Safe starter policies: users can read/update only their own profile.
create policy "profile_select_own" on public.profiles for select to authenticated using (id = auth.uid());
create policy "profile_update_own" on public.profiles for update to authenticated using (id = auth.uid()) with check (id = auth.uid());

-- Public catalogue visibility; prices are illustrative until approved by an administrator.
create policy "active_plans_read" on public.subscription_plans for select to authenticated using (is_active = true);
create policy "active_tests_read" on public.test_catalog for select to authenticated using (is_active = true);

-- Do not add broad family/medical-record policies until membership verification and consent rules are implemented.
