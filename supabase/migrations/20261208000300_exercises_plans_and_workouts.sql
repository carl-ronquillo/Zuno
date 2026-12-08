-- 0003: Exercises catalog, split plans, workout sessions, and sets with RLS.

-- ============================================================================
-- EXERCISES (shared read for approved users, write for admin only)
-- ============================================================================
create table public.exercises (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null,
  primary_muscle text not null,
  secondary_muscles text[] not null default '{}',
  equipment text not null,
  movement_type text not null
    constraint exercises_movement_type_check check (movement_type in ('compound', 'isolation')),
  default_rep_min smallint not null default 8
    constraint exercises_rep_min_check check (default_rep_min between 1 and 50),
  default_rep_max smallint not null default 12
    constraint exercises_rep_max_check check (default_rep_max >= default_rep_min and default_rep_max <= 60),
  load_increment_kg numeric(5, 2) not null default 2.5
    constraint exercises_increment_check check (load_increment_kg > 0 and load_increment_kg <= 50),
  cues text[] not null default '{}',
  common_mistakes text[] not null default '{}',
  is_most_known boolean not null default false,
  is_best_pick boolean not null default false,
  evidence_note text not null default '',
  traditional_note text not null default '',
  swap_alternative_slugs text[] not null default '{}',
  animation_asset_key text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index exercises_primary_muscle_idx on public.exercises (primary_muscle);
create index exercises_equipment_idx on public.exercises (equipment);

create trigger trg_exercises_updated_at
  before update on public.exercises
  for each row
  execute function public.set_updated_at();

alter table public.exercises enable row level security;

create policy exercises_select_approved
  on public.exercises
  for select
  to authenticated
  using (public.is_approved() or public.is_admin());

create policy exercises_admin_insert
  on public.exercises
  for insert
  to authenticated
  with check (public.is_admin());

create policy exercises_admin_update
  on public.exercises
  for update
  to authenticated
  using (public.is_admin())
  with check (public.is_admin());

create policy exercises_admin_delete
  on public.exercises
  for delete
  to authenticated
  using (public.is_admin());

-- ============================================================================
-- PLANS
-- ============================================================================
create table public.plans (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null
    constraint plans_name_check check (char_length(trim(name)) between 1 and 120),
  split_type text not null
    constraint plans_split_type_check check (
      split_type in ('ppl_3', 'ppl_6', 'upper_lower', 'anterior_posterior', 'full_body', 'bro', 'phul', 'custom')
    ),
  is_active boolean not null default false,
  days_per_week smallint not null default 4
    constraint plans_days_check check (days_per_week between 1 and 7),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index plans_user_sync_idx on public.plans (user_id, updated_at);

create trigger trg_plans_updated_at
  before update on public.plans
  for each row
  execute function public.set_updated_at();

alter table public.plans enable row level security;

create policy plans_owner_all
  on public.plans
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (user_id = (select auth.uid()) and public.is_approved());

-- ============================================================================
-- PLAN DAYS
-- ============================================================================
create table public.plan_days (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  plan_id uuid not null references public.plans(id) on delete cascade,
  name text not null
    constraint plan_days_name_check check (char_length(trim(name)) between 1 and 100),
  session_type text not null default 'full'
    constraint plan_days_type_check check (session_type in ('upper', 'lower', 'full')),
  weekday smallint
    constraint plan_days_weekday_check check (weekday is null or weekday between 1 and 7),
  sort_order smallint not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index plan_days_plan_idx on public.plan_days (plan_id, sort_order);
create index plan_days_sync_idx on public.plan_days (user_id, updated_at);

create trigger trg_plan_days_updated_at
  before update on public.plan_days
  for each row
  execute function public.set_updated_at();

alter table public.plan_days enable row level security;

create policy plan_days_owner_all
  on public.plan_days
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (
    user_id = (select auth.uid())
    and public.is_approved()
    and exists (
      select 1 from public.plans p
      where p.id = plan_id and p.user_id = (select auth.uid())
    )
  );

-- ============================================================================
-- PLAN EXERCISES
-- ============================================================================
create table public.plan_exercises (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  plan_day_id uuid not null references public.plan_days(id) on delete cascade,
  exercise_id uuid not null references public.exercises(id) on delete restrict,
  sort_order smallint not null default 0,
  target_sets smallint not null default 3
    constraint plan_exercises_sets_check check (target_sets between 1 and 20),
  target_rep_min smallint not null default 8
    constraint plan_exercises_rep_min_check check (target_rep_min between 1 and 50),
  target_rep_max smallint not null default 12
    constraint plan_exercises_rep_max_check check (target_rep_max >= target_rep_min and target_rep_max <= 60),
  rest_sec smallint not null default 180
    constraint plan_exercises_rest_check check (rest_sec between 15 and 600),
  plate_weight_override_kg numeric(5, 2)
    constraint plan_exercises_plate_check check (plate_weight_override_kg is null or plate_weight_override_kg > 0),
  superset_group text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index plan_exercises_day_idx on public.plan_exercises (plan_day_id, sort_order);
create index plan_exercises_exercise_idx on public.plan_exercises (exercise_id);
create index plan_exercises_sync_idx on public.plan_exercises (user_id, updated_at);

create trigger trg_plan_exercises_updated_at
  before update on public.plan_exercises
  for each row
  execute function public.set_updated_at();

alter table public.plan_exercises enable row level security;

create policy plan_exercises_owner_all
  on public.plan_exercises
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (
    user_id = (select auth.uid())
    and public.is_approved()
    and exists (
      select 1 from public.plan_days d
      where d.id = plan_day_id and d.user_id = (select auth.uid())
    )
  );

-- ============================================================================
-- WORKOUT SESSIONS
-- ============================================================================
create table public.workout_sessions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  plan_id uuid references public.plans(id) on delete set null,
  plan_day_id uuid references public.plan_days(id) on delete set null,
  title text not null,
  session_type text not null default 'full'
    constraint workout_sessions_type_check check (session_type in ('upper', 'lower', 'full')),
  status text not null default 'in_progress'
    constraint workout_sessions_status_check check (status in ('in_progress', 'completed', 'abandoned')),
  started_at timestamptz not null default now(),
  ended_at timestamptz,
  duration_sec int
    constraint workout_sessions_duration_check check (duration_sec is null or duration_sec >= 0),
  total_volume_kg numeric(10, 2) not null default 0,
  pr_count smallint not null default 0,
  treadmill_minutes smallint
    constraint workout_sessions_treadmill_min_check check (treadmill_minutes is null or treadmill_minutes between 0 and 180),
  treadmill_kcal int
    constraint workout_sessions_treadmill_kcal_check check (treadmill_kcal is null or treadmill_kcal between 0 and 3000),
  notes text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index workout_sessions_user_started_idx on public.workout_sessions (user_id, started_at desc);
create index workout_sessions_plan_idx on public.workout_sessions (plan_id);
create index workout_sessions_plan_day_idx on public.workout_sessions (plan_day_id);
create index workout_sessions_sync_idx on public.workout_sessions (user_id, updated_at);

create trigger trg_workout_sessions_updated_at
  before update on public.workout_sessions
  for each row
  execute function public.set_updated_at();

alter table public.workout_sessions enable row level security;

create policy workout_sessions_owner_all
  on public.workout_sessions
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (user_id = (select auth.uid()) and public.is_approved());

-- ============================================================================
-- SESSION EXERCISES
-- ============================================================================
create table public.session_exercises (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  session_id uuid not null references public.workout_sessions(id) on delete cascade,
  exercise_id uuid references public.exercises(id) on delete set null,
  exercise_name_snapshot text not null,
  status text not null default 'not_started'
    constraint session_exercises_status_check check (status in ('not_started', 'in_progress', 'done', 'skipped')),
  sort_order smallint not null default 0,
  rest_sec smallint not null default 180
    constraint session_exercises_rest_check check (rest_sec between 15 and 600),
  plate_weight_override_kg numeric(5, 2),
  notes text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index session_exercises_session_idx on public.session_exercises (session_id, sort_order);
create index session_exercises_exercise_idx on public.session_exercises (exercise_id);
create index session_exercises_sync_idx on public.session_exercises (user_id, updated_at);

create trigger trg_session_exercises_updated_at
  before update on public.session_exercises
  for each row
  execute function public.set_updated_at();

alter table public.session_exercises enable row level security;

create policy session_exercises_owner_all
  on public.session_exercises
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (
    user_id = (select auth.uid())
    and public.is_approved()
    and exists (
      select 1 from public.workout_sessions s
      where s.id = session_id and s.user_id = (select auth.uid())
    )
  );

-- ============================================================================
-- SETS
-- ============================================================================
create table public.sets (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  session_exercise_id uuid not null references public.session_exercises(id) on delete cascade,
  set_number smallint not null
    constraint sets_number_check check (set_number between 1 and 50),
  weight_kg numeric(6, 2) not null
    constraint sets_weight_check check (weight_kg >= 0 and weight_kg <= 1000),
  display_unit text not null default 'kg'
    constraint sets_unit_check check (display_unit in ('kg', 'lbs', 'plates')),
  reps smallint not null
    constraint sets_reps_check check (reps between 0 and 200),
  rir smallint
    constraint sets_rir_check check (rir is null or rir between 0 and 10),
  form_broke boolean not null default false,
  is_warmup boolean not null default false,
  is_pr boolean not null default false,
  completed_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create index sets_session_exercise_idx on public.sets (session_exercise_id, set_number);
create index sets_sync_idx on public.sets (user_id, updated_at);

create trigger trg_sets_updated_at
  before update on public.sets
  for each row
  execute function public.set_updated_at();

alter table public.sets enable row level security;

create policy sets_owner_all
  on public.sets
  for all
  to authenticated
  using (user_id = (select auth.uid()) and public.is_approved())
  with check (
    user_id = (select auth.uid())
    and public.is_approved()
    and exists (
      select 1 from public.session_exercises se
      where se.id = session_exercise_id and se.user_id = (select auth.uid())
    )
  );
