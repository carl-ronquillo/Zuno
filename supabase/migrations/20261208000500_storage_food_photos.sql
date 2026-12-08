-- 0005: Private storage bucket food-photos with owner-folder RLS policies.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'food-photos',
  'food-photos',
  false,
  5242880,
  array['image/jpeg', 'image/webp']
)
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists food_photos_storage_select on storage.objects;
create policy food_photos_storage_select
  on storage.objects
  for select
  to authenticated
  using (
    bucket_id = 'food-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
    and public.is_approved()
  );

drop policy if exists food_photos_storage_insert on storage.objects;
create policy food_photos_storage_insert
  on storage.objects
  for insert
  to authenticated
  with check (
    bucket_id = 'food-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
    and public.is_approved()
  );

drop policy if exists food_photos_storage_update on storage.objects;
create policy food_photos_storage_update
  on storage.objects
  for update
  to authenticated
  using (
    bucket_id = 'food-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
    and public.is_approved()
  )
  with check (
    bucket_id = 'food-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
    and public.is_approved()
  );

drop policy if exists food_photos_storage_delete on storage.objects;
create policy food_photos_storage_delete
  on storage.objects
  for delete
  to authenticated
  using (
    bucket_id = 'food-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
    and public.is_approved()
  );
