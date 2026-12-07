-- 0006: Admin SECURITY DEFINER RPCs (aggregate-only stats, approval queue,
-- user moderation, AI controls, legal versions, audit log).
-- Admin never reads private user workout/meal/chat rows directly.

-- ============================================================================
-- ADMIN STATS (aggregates only)
-- ============================================================================
create or replace function public.admin_stats()
returns jsonb
language plpgsql
security definer
stable
set search_path = public
as $$
declare
  v_users_by_status jsonb;
  v_signups_daily jsonb;
  v_workouts_daily jsonb;
  v_meals_daily jsonb;
  v_ai_providers jsonb;
  v_dau int;
  v_wau int;
  v_mau int;
  v_storage_bytes bigint;
  v_active_photos bigint;
begin
  if not public.is_admin() then
    raise exception 'Forbidden' using errcode = '42501';
  end if;

  select coalesce(jsonb_object_agg(status, cnt), '{}'::jsonb)
  into v_users_by_status
  from (
    select status, count(*)::int as cnt
    from public.profiles
    where role = 'user'
    group by status
  ) s;

  select coalesce(jsonb_agg(jsonb_build_object('day', day, 'count', cnt) order by day), '[]'::jsonb)
  into v_signups_daily
  from (
    select date_trunc('day', created_at)::date as day, count(*)::int as cnt
    from public.profiles
    where role = 'user' and created_at >= now() - interval '30 days'
    group by 1
  ) s;

  select coalesce(jsonb_agg(jsonb_build_object('day', day, 'count', cnt) order by day), '[]'::jsonb)
  into v_workouts_daily
  from (
    select date_trunc('day', started_at)::date as day, count(*)::int as cnt
    from public.workout_sessions
    where deleted_at is null and started_at >= now() - interval '30 days'
    group by 1
  ) w;

  select coalesce(jsonb_agg(jsonb_build_object('day', logged_on, 'count', cnt) order by logged_on), '[]'::jsonb)
  into v_meals_daily
  from (
    select logged_on, count(*)::int as cnt
    from public.meal_logs
    where deleted_at is null and logged_on >= current_date - 30
    group by 1
  ) m;

  select coalesce(
    jsonb_agg(
      jsonb_build_object(
        'provider', provider,
        'total', total,
        'failures', failures
      )
      order by provider
    ),
    '[]'::jsonb
  )
  into v_ai_providers
  from (
    select
      provider,
      count(*)::int as total,
      count(*) filter (where not succeeded)::int as failures
    from public.ai_usage
    where created_at >= now() - interval '30 days'
    group by provider
  ) a;

  with activity as (
    select user_id, started_at as ts from public.workout_sessions where deleted_at is null and started_at >= now() - interval '30 days'
    union all
    select user_id, created_at as ts from public.meal_logs where deleted_at is null and created_at >= now() - interval '30 days'
    union all
    select user_id, created_at as ts from public.chat_messages where deleted_at is null and created_at >= now() - interval '30 days'
  )
  select
    count(distinct user_id) filter (where ts >= now() - interval '1 day')::int,
    count(distinct user_id) filter (where ts >= now() - interval '7 days')::int,
    count(distinct user_id)::int
  into v_dau, v_wau, v_mau
  from activity;

  select
    coalesce(sum(size_bytes), 0),
    count(*)
  into v_storage_bytes, v_active_photos
  from public.food_photos
  where purged_at is null and deleted_at is null;

  return jsonb_build_object(
    'users_by_status', v_users_by_status,
    'signups_daily', v_signups_daily,
    'dau', coalesce(v_dau, 0),
    'wau', coalesce(v_wau, 0),
    'mau', coalesce(v_mau, 0),
    'workouts_daily', v_workouts_daily,
    'meals_daily', v_meals_daily,
    'ai_providers', v_ai_providers,
    'storage_bytes', coalesce(v_storage_bytes, 0),
    'active_food_photos', coalesce(v_active_photos, 0)
  );
end;
$$;

-- ============================================================================
-- ADMIN PENDING USERS QUEUE
-- ============================================================================
create or replace function public.admin_pending_users(
  p_limit int default 50,
  p_offset int default 0
)
returns table (
  id uuid,
  username text,
  name text,
  email text,
  terms_version text,
  terms_accepted_at timestamptz,
  created_at timestamptz
)
language plpgsql
security definer
stable
set search_path = public
as $$
begin
  if not public.is_admin() then
    raise exception 'Forbidden' using errcode = '42501';
  end if;

  return query
  select
    p.id,
    p.username::text,
    p.name,
    p.email,
    p.terms_version,
    p.terms_accepted_at,
    p.created_at
  from public.profiles p
  where p.role = 'user'
    and p.status = 'pending'
  order by p.created_at asc
  limit least(greatest(p_limit, 1), 200)
  offset greatest(p_offset, 0);
end;
$$;

-- ============================================================================
-- ADMIN LIST USERS (explicit columns, searchable)
-- ============================================================================
create or replace function public.admin_list_users(
  p_search text default '',
  p_status text default null,
  p_limit int default 50,
  p_offset int default 0
)
returns table (
  id uuid,
  username text,
  name text,
  email text,
  status text,
  reject_reason text,
  created_at timestamptz,
  approved_at timestamptz
)
language plpgsql
security definer
stable
set search_path = public
as $$
declare
  v_q text := trim(coalesce(p_search, ''));
begin
  if not public.is_admin() then
    raise exception 'Forbidden' using errcode = '42501';
  end if;

  return query
  select
    p.id,
    p.username::text,
    p.name,
    p.email,
    p.status,
    p.reject_reason,
    p.created_at,
    p.approved_at
  from public.profiles p
  where p.role = 'user'
    and (p_status is null or p.status = p_status)
    and (
      v_q = ''
      or p.username::text ilike '%' || v_q || '%'
      or p.name ilike '%' || v_q || '%'
      or p.email ilike '%' || v_q || '%'
    )
  order by p.created_at desc
  limit least(greatest(p_limit, 1), 200)
  offset greatest(p_offset, 0);
end;
$$;

-- ============================================================================
-- ADMIN SET USER STATUS (writes admin_audit_log)
-- ============================================================================
create or replace function public.admin_set_user_status(
  p_target_user_id uuid,
  p_status text,
  p_reason text default null
)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_admin_id uuid := auth.uid();
  v_target_role text;
  v_old_status text;
  v_reason text := nullif(trim(coalesce(p_reason, '')), '');
begin
  if not public.is_admin() then
    raise exception 'Forbidden' using errcode = '42501';
  end if;

  if p_status not in ('approved', 'rejected', 'suspended') then
    raise exception 'Invalid target status' using errcode = '22023';
  end if;

  select role, status
  into v_target_role, v_old_status
  from public.profiles
  where id = p_target_user_id;

  if not found then
    raise exception 'User not found' using errcode = 'P0002';
  end if;

  if v_target_role = 'admin' then
    raise exception 'Cannot alter admin account status' using errcode = '42501';
  end if;

  perform set_config('app.bypass_profile_guard', 'on', true);

  update public.profiles
  set
    status = p_status,
    reject_reason = case when p_status = 'rejected' then v_reason else null end,
    approved_at = case when p_status = 'approved' then now() else approved_at end,
    approved_by = case when p_status = 'approved' then v_admin_id else approved_by end
  where id = p_target_user_id;

  perform set_config('app.bypass_profile_guard', 'off', true);

  insert into public.admin_audit_log (admin_id, action, target_type, target_id, details)
  values (
    v_admin_id,
    'set_user_status',
    'profile',
    p_target_user_id::text,
    jsonb_build_object(
      'old_status', v_old_status,
      'new_status', p_status,
      'reason', v_reason
    )
  );

  return jsonb_build_object(
    'user_id', p_target_user_id,
    'old_status', v_old_status,
    'new_status', p_status
  );
end;
$$;

-- ============================================================================
-- ADMIN BULK SET USER STATUS
-- ============================================================================
create or replace function public.admin_bulk_set_user_status(
  p_target_user_ids uuid[],
  p_status text,
  p_reason text default null
)
returns int
language plpgsql
security definer
set search_path = public
as $$
declare
  v_uid uuid;
  v_count int := 0;
begin
  if not public.is_admin() then
    raise exception 'Forbidden' using errcode = '42501';
  end if;

  foreach v_uid in array coalesce(p_target_user_ids, '{}'::uuid[]) loop
    perform public.admin_set_user_status(v_uid, p_status, p_reason);
    v_count := v_count + 1;
  end loop;

  return v_count;
end;
$$;

-- ============================================================================
-- ADMIN AI CONTROLS (read or update singleton config + audit log)
-- ============================================================================
create or replace function public.admin_ai_controls(
  p_photo_daily_cap int default null,
  p_chat_daily_cap int default null,
  p_provider_order text[] default null,
  p_ai_enabled boolean default null
)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_admin_id uuid := auth.uid();
  v_row public.app_ai_config%rowtype;
  v_allowed_providers constant text[] := array['openrouter', 'groq', 'cloudflare'];
  v_provider text;
begin
  if not public.is_admin() then
    raise exception 'Forbidden' using errcode = '42501';
  end if;

  if p_provider_order is not null then
    if array_length(p_provider_order, 1) is null then
      raise exception 'provider_order cannot be empty' using errcode = '22023';
    end if;
    foreach v_provider in array p_provider_order loop
      if not (v_provider = any(v_allowed_providers)) then
        raise exception 'Unknown AI provider: %', v_provider using errcode = '22023';
      end if;
    end loop;
  end if;

  if p_photo_daily_cap is not null
     or p_chat_daily_cap is not null
     or p_provider_order is not null
     or p_ai_enabled is not null then
    update public.app_ai_config
    set
      photo_daily_cap = coalesce(p_photo_daily_cap, photo_daily_cap),
      chat_daily_cap = coalesce(p_chat_daily_cap, chat_daily_cap),
      provider_order = coalesce(p_provider_order, provider_order),
      ai_enabled = coalesce(p_ai_enabled, ai_enabled),
      updated_at = now(),
      updated_by = v_admin_id
    where id = 1
    returning * into v_row;

    insert into public.admin_audit_log (admin_id, action, target_type, target_id, details)
    values (
      v_admin_id,
      'update_ai_controls',
      'app_ai_config',
      '1',
      jsonb_build_object(
        'photo_daily_cap', v_row.photo_daily_cap,
        'chat_daily_cap', v_row.chat_daily_cap,
        'provider_order', v_row.provider_order,
        'ai_enabled', v_row.ai_enabled
      )
    );
  else
    select * into v_row from public.app_ai_config where id = 1;
  end if;

  return jsonb_build_object(
    'photo_daily_cap', v_row.photo_daily_cap,
    'chat_daily_cap', v_row.chat_daily_cap,
    'provider_order', v_row.provider_order,
    'ai_enabled', v_row.ai_enabled,
    'updated_at', v_row.updated_at
  );
end;
$$;

-- ============================================================================
-- ADMIN AUDIT LOG & LEGAL VERSION MANAGER
-- ============================================================================
create or replace function public.admin_list_audit_log(
  p_limit int default 100,
  p_offset int default 0
)
returns table (
  id uuid,
  admin_id uuid,
  action text,
  target_type text,
  target_id text,
  details jsonb,
  created_at timestamptz
)
language plpgsql
security definer
stable
set search_path = public
as $$
begin
  if not public.is_admin() then
    raise exception 'Forbidden' using errcode = '42501';
  end if;

  return query
  select
    l.id,
    l.admin_id,
    l.action,
    l.target_type,
    l.target_id,
    l.details,
    l.created_at
  from public.admin_audit_log l
  order by l.created_at desc
  limit least(greatest(p_limit, 1), 200)
  offset greatest(p_offset, 0);
end;
$$;

create or replace function public.admin_upsert_legal_version(
  p_doc_type text,
  p_version text,
  p_content_md text,
  p_activate boolean default true
)
returns uuid
language plpgsql
security definer
set search_path = public
as $$
declare
  v_admin_id uuid := auth.uid();
  v_id uuid;
begin
  if not public.is_admin() then
    raise exception 'Forbidden' using errcode = '42501';
  end if;

  if p_activate then
    update public.legal_versions
    set is_active = false
    where doc_type = p_doc_type and is_active = true;
  end if;

  insert into public.legal_versions (doc_type, version, content_md, is_active, published_by)
  values (p_doc_type, trim(p_version), p_content_md, p_activate, v_admin_id)
  on conflict (doc_type, version) do update
    set content_md = excluded.content_md,
        is_active = excluded.is_active,
        published_by = excluded.published_by,
        updated_at = now()
  returning id into v_id;

  insert into public.admin_audit_log (admin_id, action, target_type, target_id, details)
  values (
    v_admin_id,
    'upsert_legal_version',
    'legal_versions',
    v_id::text,
    jsonb_build_object('doc_type', p_doc_type, 'version', trim(p_version), 'active', p_activate)
  );

  return v_id;
end;
$$;

-- Restrict RPC execute grants strictly to authenticated (never anon/public).
revoke all on function public.admin_stats() from public;
revoke all on function public.admin_pending_users(int, int) from public;
revoke all on function public.admin_list_users(text, text, int, int) from public;
revoke all on function public.admin_set_user_status(uuid, text, text) from public;
revoke all on function public.admin_bulk_set_user_status(uuid[], text, text) from public;
revoke all on function public.admin_ai_controls(int, int, text[], boolean) from public;
revoke all on function public.admin_list_audit_log(int, int) from public;
revoke all on function public.admin_upsert_legal_version(text, text, text, boolean) from public;

grant execute on function public.admin_stats() to authenticated;
grant execute on function public.admin_pending_users(int, int) to authenticated;
grant execute on function public.admin_list_users(text, text, int, int) to authenticated;
grant execute on function public.admin_set_user_status(uuid, text, text) to authenticated;
grant execute on function public.admin_bulk_set_user_status(uuid[], text, text) to authenticated;
grant execute on function public.admin_ai_controls(int, int, text[], boolean) to authenticated;
grant execute on function public.admin_list_audit_log(int, int) to authenticated;
grant execute on function public.admin_upsert_legal_version(text, text, text, boolean) to authenticated;
