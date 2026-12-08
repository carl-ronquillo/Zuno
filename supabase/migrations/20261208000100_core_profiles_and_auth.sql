-- 0001: Core profiles, auth signup trigger, anti-tampering guards, legal,
-- login rate-limit table, admin audit log, AI config, and health ping RPC.

create extension if not exists citext with schema extensions;
create extension if not exists pgcrypto with schema extensions;

-- Shared updated_at trigger helper
create or replace function public.set_updated_at()
returns trigger
language plpgsql
security invoker
set search_path = public
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

-- ============================================================================
-- PROFILES
-- ============================================================================
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username extensions.citext not null unique
    constraint profiles_username_format check (username ~ '^[a-zA-Z0-9_]{3,30}$'),
  name text not null
    constraint profiles_name_length check (char_length(trim(name)) between 1 and 100),
  email text not null
    constraint profiles_email_length check (char_length(trim(email)) between 3 and 254),
  address text not null default ''
    constraint profiles_address_length check (char_length(address) <= 300),
  role text not null default 'user'
    constraint profiles_role_check check (role in ('user', 'admin')),
  status text not null default 'pending'
    constraint profiles_status_check check (status in ('pending', 'approved', 'rejected', 'suspended')),
  reject_reason text
    constraint profiles_reject_reason_length check (reject_reason is null or char_length(reject_reason) <= 500),
  terms_version text,
  terms_accepted_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  approved_at timestamptz,
  approved_by uuid references auth.users(id) on delete set null
);

-- At most one admin account may ever exist.
create unique index profiles_single_admin_idx
  on public.profiles (role)
  where role = 'admin';

create index profiles_status_created_idx
  on public.profiles (status, created_at desc);

alter table public.profiles enable row level security;

-- Lock down column updates: normal users may update ONLY name and address.
revoke insert, update, delete on public.profiles from anon, authenticated;
grant select on public.profiles to authenticated;
grant update (name, address) on public.profiles to authenticated;

create policy profiles_select_own
  on public.profiles
  for select
  to authenticated
  using (id = (select auth.uid()));

create policy profiles_update_own
  on public.profiles
  for update
  to authenticated
  using (id = (select auth.uid()))
  with check (id = (select auth.uid()));

-- Helper functions: SECURITY DEFINER, STABLE, fixed search_path.
create or replace function public.is_approved()
returns boolean
language sql
security definer
stable
set search_path = public
as $$
  select exists (
    select 1
    from public.profiles
    where id = auth.uid()
      and status = 'approved'
  );
$$;

create or replace function public.is_admin()
returns boolean
language sql
security definer
stable
set search_path = public
as $$
  select exists (
    select 1
    from public.profiles
    where id = auth.uid()
      and role = 'admin'
      and status = 'approved'
  );
$$;

revoke all on function public.is_approved() from public;
revoke all on function public.is_admin() from public;
grant execute on function public.is_approved() to authenticated;
grant execute on function public.is_admin() to authenticated;

-- Trigger blocking client tampering of privileged profile fields.
create or replace function public.guard_profile_privileged_fields()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  v_bypass text := coalesce(current_setting('app.bypass_profile_guard', true), '');
begin
  if coalesce(current_setting('request.jwt.claim.role', true), '') = 'service_role'
     or current_user in ('postgres', 'supabase_admin', 'service_role')
     or v_bypass = 'on' then
    new.updated_at = now();
    return new;
  end if;

  if new.id is distinct from old.id
     or new.username is distinct from old.username
     or new.email is distinct from old.email
     or new.role is distinct from old.role
     or new.status is distinct from old.status
     or new.reject_reason is distinct from old.reject_reason
     or new.terms_version is distinct from old.terms_version
     or new.terms_accepted_at is distinct from old.terms_accepted_at
     or new.created_at is distinct from old.created_at
     or new.approved_at is distinct from old.approved_at
     or new.approved_by is distinct from old.approved_by then
    raise exception 'Cannot modify restricted profile fields'
      using errcode = '42501';
  end if;

  new.updated_at = now();
  return new;
end;
$$;

create trigger trg_profiles_guard_privileged
  before update on public.profiles
  for each row
  execute function public.guard_profile_privileged_fields();

-- Auth signup trigger: always forces role = 'user' and status = 'pending'.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public, extensions
as $$
declare
  v_username text := trim(coalesce(new.raw_user_meta_data ->> 'username', ''));
  v_name text := trim(coalesce(new.raw_user_meta_data ->> 'name', ''));
  v_address text := trim(coalesce(new.raw_user_meta_data ->> 'address', ''));
begin
  if v_username !~ '^[a-zA-Z0-9_]{3,30}$' then
    raise exception 'Invalid username format'
      using errcode = '22023';
  end if;
  if char_length(v_name) < 1 or char_length(v_name) > 100 then
    raise exception 'Invalid name length'
      using errcode = '22023';
  end if;
  if char_length(v_address) > 300 then
    raise exception 'Address too long'
      using errcode = '22023';
  end if;

  insert into public.profiles (
    id,
    username,
    name,
    email,
    address,
    role,
    status
  )
  values (
    new.id,
    v_username::extensions.citext,
    v_name,
    lower(coalesce(new.email, '')),
    v_address,
    'user',
    'pending'
  );

  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row
  execute function public.handle_new_user();

-- ============================================================================
-- LEGAL VERSIONS & ACCEPTANCES
-- ============================================================================
create table public.legal_versions (
  id uuid primary key default gen_random_uuid(),
  doc_type text not null
    constraint legal_versions_doc_type_check check (doc_type in ('terms', 'privacy', 'disclaimer')),
  version text not null
    constraint legal_versions_version_check check (char_length(trim(version)) between 1 and 40),
  content_md text not null,
  is_active boolean not null default false,
  published_at timestamptz not null default now(),
  published_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (doc_type, version)
);

create unique index legal_versions_one_active_idx
  on public.legal_versions (doc_type)
  where is_active = true;

create trigger trg_legal_versions_updated_at
  before update on public.legal_versions
  for each row
  execute function public.set_updated_at();

alter table public.legal_versions enable row level security;
revoke insert, update, delete on public.legal_versions from anon, authenticated;
grant select on public.legal_versions to anon, authenticated;

create policy legal_versions_select_public
  on public.legal_versions
  for select
  to anon, authenticated
  using (true);

create table public.legal_acceptances (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  terms_version text not null,
  privacy_version text not null,
  accepted_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index legal_acceptances_user_idx
  on public.legal_acceptances (user_id, accepted_at desc);

create trigger trg_legal_acceptances_updated_at
  before update on public.legal_acceptances
  for each row
  execute function public.set_updated_at();

alter table public.legal_acceptances enable row level security;
revoke insert, update, delete on public.legal_acceptances from anon, authenticated;
grant select on public.legal_acceptances to authenticated;

create policy legal_acceptances_select_own
  on public.legal_acceptances
  for select
  to authenticated
  using (user_id = (select auth.uid()));

-- RPC to record Terms & Privacy acceptance at registration (even while pending).
create or replace function public.record_terms_acceptance(
  p_terms_version text,
  p_privacy_version text
)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_uid uuid := auth.uid();
  v_now timestamptz := now();
begin
  if v_uid is null then
    raise exception 'Authentication required' using errcode = '42501';
  end if;
  if char_length(trim(coalesce(p_terms_version, ''))) = 0
     or char_length(trim(coalesce(p_privacy_version, ''))) = 0 then
    raise exception 'Version strings are required' using errcode = '22023';
  end if;

  insert into public.legal_acceptances (user_id, terms_version, privacy_version, accepted_at)
  values (v_uid, trim(p_terms_version), trim(p_privacy_version), v_now);

  perform set_config('app.bypass_profile_guard', 'on', true);
  update public.profiles
  set terms_version = trim(p_terms_version),
      terms_accepted_at = v_now
  where id = v_uid;
  perform set_config('app.bypass_profile_guard', 'off', true);
end;
$$;

revoke all on function public.record_terms_acceptance(text, text) from public;
grant execute on function public.record_terms_acceptance(text, text) to authenticated;

-- ============================================================================
-- LOGIN ATTEMPTS (service role only)
-- ============================================================================
create table public.login_attempts (
  id bigint generated always as identity primary key,
  username extensions.citext not null,
  ip_hash text not null,
  succeeded boolean not null default false,
  attempted_at timestamptz not null default now()
);

create index login_attempts_lookup_idx
  on public.login_attempts (username, ip_hash, attempted_at desc);

alter table public.login_attempts enable row level security;
revoke all on public.login_attempts from anon, authenticated;

-- ============================================================================
-- ADMIN AUDIT LOG (service role & admin RPCs only)
-- ============================================================================
create table public.admin_audit_log (
  id uuid primary key default gen_random_uuid(),
  admin_id uuid not null references auth.users(id) on delete restrict,
  action text not null,
  target_type text not null,
  target_id text,
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index admin_audit_log_created_idx
  on public.admin_audit_log (created_at desc);

alter table public.admin_audit_log enable row level security;
revoke all on public.admin_audit_log from anon, authenticated;

-- ============================================================================
-- AI CONTROLS SINGLETON (service role & admin RPCs only)
-- ============================================================================
create table public.app_ai_config (
  id smallint primary key default 1 constraint app_ai_config_singleton check (id = 1),
  photo_daily_cap int not null default 5
    constraint app_ai_config_photo_cap check (photo_daily_cap between 0 and 100),
  chat_daily_cap int not null default 30
    constraint app_ai_config_chat_cap check (chat_daily_cap between 0 and 500),
  provider_order text[] not null default array['openrouter', 'groq', 'cloudflare'],
  ai_enabled boolean not null default true,
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users(id) on delete set null
);

insert into public.app_ai_config (id) values (1) on conflict do nothing;

alter table public.app_ai_config enable row level security;
revoke all on public.app_ai_config from anon, authenticated;

-- ============================================================================
-- KEEP-ALIVE PING RPC (Step 11)
-- ============================================================================
create or replace function public.health_ping()
returns jsonb
language sql
security invoker
stable
set search_path = public
as $$
  select jsonb_build_object('status', 'ok', 'ts', now());
$$;

revoke all on function public.health_ping() from public;
grant execute on function public.health_ping() to anon, authenticated;
