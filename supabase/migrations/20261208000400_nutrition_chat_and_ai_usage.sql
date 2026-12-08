-- 0004: Nutrition tables (foods cache, custom_foods, meal_logs, meal_items,
-- food_photos), AI coach threads/messages, and ai_usage ledger with RLS.

-- ============================================================================
-- FOODS (shared cache: read for approved users, write via Edge Function/admin)
-- ============================================================================
create table public.foods (
  id uuid primary key default gen_random_uuid(),
  source text not null
    constraint foods_source_check check (source in ('usda', 'open_food_facts', 'filipino_seed', 'admin')),
  external_id text,
  barcode text,
  name text not null,
  cooking_method text not null default 'plain',
  kcal_per_100g numeric(7, 2) not null
    constraint foods_kcal_check check (kcal_per_100g >= 0 and kcal_per_100g <= 1000),
  protein_per_100g numeric(6, 2) not null
    constraint foods_protein_check check (protein_per_100g >= 0 and protein_per_100g <= 100),
  carbs_per_100g numeric(6, 2) not null
    constraint foods_carbs_check check (carbs_per_100g >= 0 and carbs_per_100g <= 100),
  fat_per_100g numeric(6, 2) not null
    constraint foods_fat_check check (fat_per_100g >= 0 and fat_per_100g <= 100),
  fiber_per_100g numeric(6, 2) not null default 0,
  sodium_mg_per_100g numeric(8, 2) not null default 0,
  household_measures jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create unique index foods_source_external_idx
  on public.foods (source, external_id)
  where external_id is not null;

create index foods_barcode_idx
  on public.foods (barcode)
  where barcode is not null;

create index foods_name_lower_idx
  on public.foods (lower(name));

create trigger trg_foods_updated_at
  before update on public.foods
  for each row
  execute function public.set_updated_at();

alter table public.foods enable row level security;

create policy foods_select_approved
  on public.foods
  for select
  to authenticated
  using (public.is_approved() or public.is_admin());

create policy foods_admin_insert
  on public.foods
  for insert
  to authenticated
  with check (public.is_admin());

create policy foods_admin_update
  on public.foods
  for update
  to authenticated
  using (public.is_admin())
  with check (public.is_admin());

create policy foods_admin_delete
  on public.foods
  for delete
  to authenticated
  using (public.is_admin());

-- ============================================================================
-- CUSTOM FOODS & RECIPES
-- ============================================================================
create table public.custom_foods (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null,
  cooking_method text not null default 'plain',
  kcal_per_100g numeric(7, 2) not null
    constraint custom_foods_kcal_check check (kcal_per_100g >= 0 and kcal_per_100g <= 1000),
  protein_per_100g numeric(6, 2) not null default 0,
  carbs_per_100g numeric(6, 2) not null default 0,
  fat_per_100g numeric(6, 2) not null default 0,
  fiber_per_100g numeric(6, 2) not null default 0,
  sodium_mg_per_100g numeric(8, 2) not null default 0,
  serving_grams numeric(7, 2) not null default 100
    constraint custom_foods_serving_check check (serving_grams > 0),
  serving_label text not null default '1 serving',
  is_recipe boolean not null default false,
  ingredients jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index custom_foods_sync_idx on public.custom_foods (user_id, updated_at);

create trigger trg_custom_foods_updated_at
  before update on public.custom_foods
  for each row
  execute function public.set_updated_at();

alter table public.custom_foods enable row level security;

create policy custom_foods_owner_all
  on public.custom_foods
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (user_id = (select auth.uid()) and public.is_approved());

-- ============================================================================
-- MEAL LOGS
-- ============================================================================
create table public.meal_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  logged_on date not null,
  meal_type text not null
    constraint meal_logs_type_check check (meal_type in ('breakfast', 'lunch', 'dinner', 'snack')),
  is_photo_estimate boolean not null default false,
  notes text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index meal_logs_user_date_idx on public.meal_logs (user_id, logged_on desc);
create index meal_logs_sync_idx on public.meal_logs (user_id, updated_at);

create trigger trg_meal_logs_updated_at
  before update on public.meal_logs
  for each row
  execute function public.set_updated_at();

alter table public.meal_logs enable row level security;

create policy meal_logs_owner_all
  on public.meal_logs
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (user_id = (select auth.uid()) and public.is_approved());

-- ============================================================================
-- MEAL ITEMS
-- ============================================================================
create table public.meal_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  meal_log_id uuid not null references public.meal_logs(id) on delete cascade,
  food_id uuid references public.foods(id) on delete set null,
  custom_food_id uuid references public.custom_foods(id) on delete set null,
  food_name_snapshot text not null,
  grams numeric(7, 2) not null
    constraint meal_items_grams_check check (grams > 0 and grams <= 5000),
  kcal numeric(7, 2) not null default 0,
  protein_g numeric(6, 2) not null default 0,
  carbs_g numeric(6, 2) not null default 0,
  fat_g numeric(6, 2) not null default 0,
  fiber_g numeric(6, 2) not null default 0,
  sodium_mg numeric(8, 2) not null default 0,
  confidence text
    constraint meal_items_confidence_check check (confidence is null or confidence in ('high', 'medium', 'low')),
  is_estimate boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index meal_items_log_idx on public.meal_items (meal_log_id);
create index meal_items_food_idx on public.meal_items (food_id);
create index meal_items_custom_food_idx on public.meal_items (custom_food_id);
create index meal_items_sync_idx on public.meal_items (user_id, updated_at);

create trigger trg_meal_items_updated_at
  before update on public.meal_items
  for each row
  execute function public.set_updated_at();

alter table public.meal_items enable row level security;

create policy meal_items_owner_all
  on public.meal_items
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (
    user_id = (select auth.uid())
    and public.is_approved()
    and exists (
      select 1 from public.meal_logs ml
      where ml.id = meal_log_id and ml.user_id = (select auth.uid())
    )
  );

-- ============================================================================
-- FOOD PHOTOS (7-day expiry; files purged via Storage API by purge-photos)
-- ============================================================================
create table public.food_photos (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  meal_log_id uuid references public.meal_logs(id) on delete set null,
  storage_path text not null unique,
  mime_type text not null
    constraint food_photos_mime_check check (mime_type in ('image/jpeg', 'image/webp')),
  size_bytes int not null
    constraint food_photos_size_check check (size_bytes > 0 and size_bytes <= 5242880),
  ai_raw_items jsonb,
  expires_at timestamptz not null default (now() + interval '7 days'),
  purged_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index food_photos_expiry_idx
  on public.food_photos (expires_at)
  where purged_at is null;

create index food_photos_meal_log_idx on public.food_photos (meal_log_id);
create index food_photos_sync_idx on public.food_photos (user_id, updated_at);

create trigger trg_food_photos_updated_at
  before update on public.food_photos
  for each row
  execute function public.set_updated_at();

alter table public.food_photos enable row level security;

create policy food_photos_owner_all
  on public.food_photos
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (
    user_id = (select auth.uid())
    and public.is_approved()
    and storage_path like (select auth.uid())::text || '/%'
  );

-- ============================================================================
-- COACH CHAT THREADS & MESSAGES
-- ============================================================================
create table public.chat_threads (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  title text not null default 'Coach',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index chat_threads_sync_idx on public.chat_threads (user_id, updated_at desc);

create trigger trg_chat_threads_updated_at
  before update on public.chat_threads
  for each row
  execute function public.set_updated_at();

alter table public.chat_threads enable row level security;

create policy chat_threads_owner_all
  on public.chat_threads
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (user_id = (select auth.uid()) and public.is_approved());

create table public.chat_messages (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  thread_id uuid not null references public.chat_threads(id) on delete cascade,
  role text not null
    constraint chat_messages_role_check check (role in ('user', 'assistant')),
  content text not null
    constraint chat_messages_length_check check (char_length(content) between 1 and 12000),
  provider text,
  model_id text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index chat_messages_thread_idx on public.chat_messages (thread_id, created_at asc);
create index chat_messages_sync_idx on public.chat_messages (user_id, updated_at);

create trigger trg_chat_messages_updated_at
  before update on public.chat_messages
  for each row
  execute function public.set_updated_at();

alter table public.chat_messages enable row level security;

create policy chat_messages_owner_all
  on public.chat_messages
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (
    user_id = (select auth.uid())
    and public.is_approved()
    and exists (
      select 1 from public.chat_threads ct
      where ct.id = thread_id and ct.user_id = (select auth.uid())
    )
  );

-- ============================================================================
-- AI USAGE LEDGER (owner read-only; written only by Edge Functions / service_role)
-- ============================================================================
create table public.ai_usage (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  feature text not null
    constraint ai_usage_feature_check check (feature in ('estimate_food', 'coach_chat', 'workout_gen')),
  provider text not null,
  model_id text,
  succeeded boolean not null default true,
  error_code text,
  latency_ms int,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index ai_usage_user_feature_day_idx
  on public.ai_usage (user_id, feature, created_at desc);

create index ai_usage_provider_day_idx
  on public.ai_usage (provider, created_at desc);

create trigger trg_ai_usage_updated_at
  before update on public.ai_usage
  for each row
  execute function public.set_updated_at();

alter table public.ai_usage enable row level security;

revoke insert, update, delete on public.ai_usage from anon, authenticated;
grant select on public.ai_usage to authenticated;

create policy ai_usage_select_own
  on public.ai_usage
  for select
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved());
