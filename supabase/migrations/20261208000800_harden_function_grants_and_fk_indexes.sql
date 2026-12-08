-- 0008: Revoke explicit anon/authenticated EXECUTE grants on SECURITY DEFINER
-- functions (Supabase default privileges grant EXECUTE directly to anon and
-- authenticated in public schema) and index remaining foreign keys from 0001.

-- Trigger and cron SECURITY DEFINER functions: no client role may execute directly.
revoke execute on function public.handle_new_user() from public, anon, authenticated;
revoke execute on function public.guard_profile_privileged_fields() from public, anon, authenticated;
revoke execute on function public.invoke_purge_photos_cron() from public, anon, authenticated;

-- RLS helpers and authenticated RPCs: never executable by anon.
revoke execute on function public.is_admin() from public, anon;
revoke execute on function public.is_approved() from public, anon;
revoke execute on function public.record_terms_acceptance(text, text) from public, anon;

revoke execute on function public.admin_stats() from public, anon;
revoke execute on function public.admin_pending_users(int, int) from public, anon;
revoke execute on function public.admin_list_users(text, text, int, int) from public, anon;
revoke execute on function public.admin_set_user_status(uuid, text, text) from public, anon;
revoke execute on function public.admin_bulk_set_user_status(uuid[], text, text) from public, anon;
revoke execute on function public.admin_ai_controls(int, int, text[], boolean) from public, anon;
revoke execute on function public.admin_list_audit_log(int, int) from public, anon;
revoke execute on function public.admin_upsert_legal_version(text, text, text, boolean) from public, anon;

-- Ensure authenticated still has explicit execute on intentional user/admin RPCs and RLS helpers.
grant execute on function public.is_admin() to authenticated;
grant execute on function public.is_approved() to authenticated;
grant execute on function public.record_terms_acceptance(text, text) to authenticated;
grant execute on function public.admin_stats() to authenticated;
grant execute on function public.admin_pending_users(int, int) to authenticated;
grant execute on function public.admin_list_users(text, text, int, int) to authenticated;
grant execute on function public.admin_set_user_status(uuid, text, text) to authenticated;
grant execute on function public.admin_bulk_set_user_status(uuid[], text, text) to authenticated;
grant execute on function public.admin_ai_controls(int, int, text[], boolean) to authenticated;
grant execute on function public.admin_list_audit_log(int, int) to authenticated;
grant execute on function public.admin_upsert_legal_version(text, text, text, boolean) to authenticated;

-- Cover remaining foreign keys from 0001.
create index if not exists admin_audit_log_admin_id_idx on public.admin_audit_log (admin_id);
create index if not exists app_ai_config_updated_by_idx on public.app_ai_config (updated_by);
create index if not exists legal_versions_published_by_idx on public.legal_versions (published_by);
create index if not exists profiles_approved_by_idx on public.profiles (approved_by);
