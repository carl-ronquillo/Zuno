-- 0002: User settings, body metrics, and weekly check-ins with strict RLS.

-- ============================================================================
-- USER SETTINGS
-- ============================================================================
create table public.user_settings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() unique references auth.users(id) on delete cascade,
  preferred_name text,
  birth_year smallint
    constraint user_settings_birth_year_check check (birth_year is null or birth_year between 1920 and 2020),
  sex text
    constraint user_settings_sex_check check (sex is null or sex in ('male', 'female', 'other')),
  height_cm numeric(5, 2)
    constraint user_settings_height_check check (height_cm is null or height_cm between 100 and 250),
  experience_years numeric(4, 1)
    constraint user_settings_exp_check check (experience_years is null or experience_years between 0 and 80),
  goal text
    constraint user_settings_goal_check check (goal is null or goal in ('build_muscle', 'lose_fat', 'maintain', 'strength')),
  training_days_per_week smallint
    constraint user_settings_days_check check (training_days_per_week is null or training_days_per_week between 1 and 7),
  training_weekdays smallint[] not null default '{}',
  session_length_min smallint
    constraint user_settings_session_len_check check (session_length_min is null or session_length_min between 15 and 240),
  equipment_access text
    constraint user_settings_equipment_check check (equipment_access is null or equipment_access in ('full_gym', 'limited', 'home')),
  injuries_notes text not null default '',
  unit_system text not null default 'kg'
    constraint user_settings_unit_check check (unit_system in ('kg', 'lbs', 'plates')),
  plate_weight_kg numeric(5, 2) not null default 5.0
    constraint user_settings_plate_check check (plate_weight_kg > 0 and plate_weight_kg <= 100),
  default_rest_sec smallint not null default 180
    constraint user_settings_rest_check check (default_rest_sec between 15 and 600),
  activity_level text
    constraint user_settings_activity_check check (
      activity_level is null or activity_level in ('sedentary', 'light', 'moderate', 'active', 'very_active')
    ),
  diet_preference text,
  calorie_target_kcal int
    constraint user_settings_kcal_check check (calorie_target_kcal is null or calorie_target_kcal between 800 and 10000),
  protein_target_g numeric(6, 1)
    constraint user_settings_protein_check check (protein_target_g is null or protein_target_g between 20 and 500),
  fat_target_g numeric(6, 1)
    constraint user_settings_fat_check check (fat_target_g is null or fat_target_g between 15 and 300),
  carbs_target_g numeric(6, 1)
    constraint user_settings_carbs_check check (carbs_target_g is null or carbs_target_g between 0 and 1500),
  weekly_hard_sets_target smallint not null default 14
    constraint user_settings_sets_target_check check (weekly_hard_sets_target between 4 and 40),
  treadmill_prompt_enabled boolean not null default true,
  timer_vibrate boolean not null default false,
  onboarding_completed boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index user_settings_sync_idx on public.user_settings (user_id, updated_at);

create trigger trg_user_settings_updated_at
  before update on public.user_settings
  for each row
  execute function public.set_updated_at();

alter table public.user_settings enable row level security;

create policy user_settings_owner_all
  on public.user_settings
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (user_id = (select auth.uid()) and public.is_approved());

-- ============================================================================
-- BODY METRICS
-- ============================================================================
create table public.body_metrics (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  recorded_on date not null,
  weight_kg numeric(5, 2)
    constraint body_metrics_weight_check check (weight_kg is null or weight_kg between 25 and 350),
  neck_cm numeric(5, 2)
    constraint body_metrics_neck_check check (neck_cm is null or neck_cm between 15 and 80),
  waist_cm numeric(5, 2)
    constraint body_metrics_waist_check check (waist_cm is null or waist_cm between 40 and 220),
  hip_cm numeric(5, 2)
    constraint body_metrics_hip_check check (hip_cm is null or hip_cm between 50 and 220),
  chest_cm numeric(5, 2),
  arm_cm numeric(5, 2),
  thigh_cm numeric(5, 2),
  manual_body_fat_pct numeric(4, 1)
    constraint body_metrics_manual_bf_check check (manual_body_fat_pct is null or manual_body_fat_pct between 2 and 70),
  navy_body_fat_pct numeric(4, 1)
    constraint body_metrics_navy_bf_check check (navy_body_fat_pct is null or navy_body_fat_pct between 2 and 70),
  notes text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index body_metrics_user_date_idx on public.body_metrics (user_id, recorded_on desc);
create index body_metrics_sync_idx on public.body_metrics (user_id, updated_at);

create trigger trg_body_metrics_updated_at
  before update on public.body_metrics
  for each row
  execute function public.set_updated_at();

alter table public.body_metrics enable row level security;

create policy body_metrics_owner_all
  on public.body_metrics
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (user_id = (select auth.uid()) and public.is_approved());

-- ============================================================================
-- WEEKLY CHECK-INS
-- ============================================================================
create table public.weekly_checkins (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  week_start date not null,
  weight_kg numeric(5, 2)
    constraint weekly_checkins_weight_check check (weight_kg is null or weight_kg between 25 and 350),
  waist_cm numeric(5, 2),
  measurements jsonb not null default '{}'::jsonb,
  sleep_score smallint
    constraint weekly_checkins_sleep_check check (sleep_score is null or sleep_score between 1 and 5),
  energy_score smallint
    constraint weekly_checkins_energy_check check (energy_score is null or energy_score between 1 and 5),
  soreness_score smallint
    constraint weekly_checkins_soreness_check check (soreness_score is null or soreness_score between 1 and 5),
  stress_score smallint
    constraint weekly_checkins_stress_check check (stress_score is null or stress_score between 1 and 5),
  adherence_pct smallint
    constraint weekly_checkins_adherence_check check (adherence_pct is null or adherence_pct between 0 and 100),
  avg_calories_kcal int
    constraint weekly_checkins_kcal_check check (avg_calories_kcal is null or avg_calories_kcal between 500 and 12000),
  rule_tips jsonb not null default '[]'::jsonb,
  coach_summary text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index weekly_checkins_user_week_idx on public.weekly_checkins (user_id, week_start desc);
create index weekly_checkins_sync_idx on public.weekly_checkins (user_id, updated_at);

create trigger trg_weekly_checkins_updated_at
  before update on public.weekly_checkins
  for each row
  execute function public.set_updated_at();

alter table public.weekly_checkins enable row level security;

create policy weekly_checkins_owner_all
  on public.weekly_checkins
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (user_id = (select auth.uid()) and public.is_approved());
