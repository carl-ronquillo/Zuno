-- 0007: Daily pg_cron job invoking the purge-photos Edge Function via pg_net.
--
-- After pushing migrations to Supabase, store two Vault secrets once in the
-- Supabase SQL Editor (never commit real values to SQL files):
--
--   select vault.create_secret('https://<PROJECT_REF>.supabase.co', 'zuno_project_url');
--   select vault.create_secret('<RANDOM_32_BYTE_HEX>', 'zuno_purge_cron_secret');
--
-- And set the same secret for Edge Functions:
--   npx.cmd supabase secrets set PURGE_CRON_SECRET=<RANDOM_32_BYTE_HEX>

create extension if not exists pg_cron with schema pg_catalog;
create extension if not exists pg_net with schema extensions;

create or replace function public.invoke_purge_photos_cron()
returns void
language plpgsql
security definer
set search_path = public, extensions, vault
as $$
declare
  v_url text;
  v_secret text;
begin
  select decrypted_secret into v_url
  from vault.decrypted_secrets
  where name = 'zuno_project_url'
  limit 1;

  select decrypted_secret into v_secret
  from vault.decrypted_secrets
  where name = 'zuno_purge_cron_secret'
  limit 1;

  if v_url is null or v_secret is null then
    raise notice 'purge-photos cron skipped: Vault secrets zuno_project_url or zuno_purge_cron_secret not set';
    return;
  end if;

  perform net.http_post(
    url := rtrim(v_url, '/') || '/functions/v1/purge-photos',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'x-cron-secret', v_secret
    ),
    body := '{}'::jsonb,
    timeout_milliseconds := 10000
  );
end;
$$;

revoke all on function public.invoke_purge_photos_cron() from public;

do $$
begin
  if exists (select 1 from cron.job where jobname = 'zuno-purge-food-photos-daily') then
    perform cron.unschedule('zuno-purge-food-photos-daily');
  end if;

  perform cron.schedule(
    'zuno-purge-food-photos-daily',
    '15 3 * * *',
    $job$select public.invoke_purge_photos_cron();$job$
  );
end;
$$;
