-- 0009: Allow Supabase Dashboard "Add user" (which sends empty raw_user_meta_data)
-- while preserving strict validation when client metadata supplies username/name
-- and always forcing role = 'user' and status = 'pending'.

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public, extensions
as $$
declare
  v_meta jsonb := coalesce(new.raw_user_meta_data, '{}'::jsonb);
  v_username text;
  v_name text;
  v_address text := trim(coalesce(v_meta ->> 'address', ''));
begin
  if v_meta ? 'username' then
    v_username := trim(coalesce(v_meta ->> 'username', ''));
  else
    v_username := 'user_' || left(replace(new.id::text, '-', ''), 10);
  end if;

  if v_meta ? 'name' then
    v_name := trim(coalesce(v_meta ->> 'name', ''));
  else
    v_name := left(
      coalesce(nullif(trim(split_part(coalesce(new.email, ''), '@', 1)), ''), 'Zuno User'),
      100
    );
  end if;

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

revoke execute on function public.handle_new_user() from public, anon, authenticated;
