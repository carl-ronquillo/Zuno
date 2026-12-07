import 'package:drift/drift.dart';

/// Drift table definitions for settings, body metrics, exercises, plans, and workouts.
class UserSettingsTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get preferredName => text().nullable()();
  IntColumn get birthYear => integer().nullable()();
  TextColumn get sex => text().nullable()();
  RealColumn get heightCm => real().nullable()();
  RealColumn get experienceYears => real().nullable()();
  TextColumn get goal => text().nullable()();
  IntColumn get trainingDaysPerWeek => integer().nullable()();
  TextColumn get trainingWeekdaysJson =>
      text().withDefault(const Constant('[]'))();
  IntColumn get sessionLengthMin => integer().nullable()();
  TextColumn get equipmentAccess => text().nullable()();
  TextColumn get injuriesNotes => text().withDefault(const Constant(''))();
  TextColumn get unitSystem => text().withDefault(const Constant('kg'))();
  RealColumn get plateWeightKg => real().withDefault(const Constant(5.0))();
  IntColumn get defaultRestSec => integer().withDefault(const Constant(180))();
  TextColumn get activityLevel => text().nullable()();
  TextColumn get dietPreference => text().nullable()();
  IntColumn get calorieTargetKcal => integer().nullable()();
  RealColumn get proteinTargetG => real().nullable()();
  RealColumn get fatTargetG => real().nullable()();
  RealColumn get carbsTargetG => real().nullable()();
  IntColumn get weeklyHardSetsTarget =>
      integer().withDefault(const Constant(14))();
  BoolColumn get treadmillPromptEnabled =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get timerVibrate => boolean().withDefault(const Constant(false))();
  BoolColumn get onboardingCompleted =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class BodyMetricsTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get recordedOn => text()(); // YYYY-MM-DD
  RealColumn get weightKg => real().nullable()();
  RealColumn get neckCm => real().nullable()();
  RealColumn get waistCm => real().nullable()();
  RealColumn get hipCm => real().nullable()();
  RealColumn get chestCm => real().nullable()();
  RealColumn get armCm => real().nullable()();
  RealColumn get thighCm => real().nullable()();
  RealColumn get manualBodyFatPct => real().nullable()();
  RealColumn get navyBodyFatPct => real().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class WeeklyCheckinsTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get weekStart => text()(); // YYYY-MM-DD
  RealColumn get weightKg => real().nullable()();
  RealColumn get waistCm => real().nullable()();
  TextColumn get measurementsJson => text().withDefault(const Constant('{}'))();
  IntColumn get sleepScore => integer().nullable()();
  IntColumn get energyScore => integer().nullable()();
  IntColumn get sorenessScore => integer().nullable()();
  IntColumn get stressScore => integer().nullable()();
  IntColumn get adherencePct => integer().nullable()();
  IntColumn get avgCaloriesKcal => integer().nullable()();
  TextColumn get ruleTipsJson => text().withDefault(const Constant('[]'))();
  TextColumn get coachSummary => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class ExercisesTable extends Table {
  TextColumn get id => text()();
  TextColumn get slug => text().unique()();
  TextColumn get name => text()();
  TextColumn get primaryMuscle => text()();
  TextColumn get secondaryMusclesJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get equipment => text()();
  TextColumn get movementType => text()();
  IntColumn get defaultRepMin => integer().withDefault(const Constant(8))();
  IntColumn get defaultRepMax => integer().withDefault(const Constant(12))();
  RealColumn get loadIncrementKg => real().withDefault(const Constant(2.5))();
  TextColumn get cuesJson => text().withDefault(const Constant('[]'))();
  TextColumn get commonMistakesJson =>
      text().withDefault(const Constant('[]'))();
  BoolColumn get isMostKnown => boolean().withDefault(const Constant(false))();
  BoolColumn get isBestPick => boolean().withDefault(const Constant(false))();
  TextColumn get evidenceNote => text().withDefault(const Constant(''))();
  TextColumn get traditionalNote => text().withDefault(const Constant(''))();
  TextColumn get swapSlugsJson => text().withDefault(const Constant('[]'))();
  TextColumn get animationAssetKey => text().nullable()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class PlansTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get name => text()();
  TextColumn get splitType => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(false))();
  IntColumn get daysPerWeek => integer().withDefault(const Constant(4))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class PlanDaysTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get planId => text()();
  TextColumn get name => text()();
  TextColumn get sessionType => text().withDefault(const Constant('full'))();
  IntColumn get weekday => integer().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class PlanExercisesTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get planDayId => text()();
  TextColumn get exerciseSlug => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  IntColumn get targetSets => integer().withDefault(const Constant(3))();
  IntColumn get targetRepMin => integer().withDefault(const Constant(8))();
  IntColumn get targetRepMax => integer().withDefault(const Constant(12))();
  IntColumn get restSec => integer().withDefault(const Constant(180))();
  RealColumn get plateWeightOverrideKg => real().nullable()();
  TextColumn get supersetGroup => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class WorkoutSessionsTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get planId => text().nullable()();
  TextColumn get planDayId => text().nullable()();
  TextColumn get title => text()();
  TextColumn get sessionType => text().withDefault(const Constant('full'))();
  TextColumn get status => text().withDefault(const Constant('in_progress'))();
  DateTimeColumn get startedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get endedAt => dateTime().nullable()();
  IntColumn get durationSec => integer().nullable()();
  RealColumn get totalVolumeKg => real().withDefault(const Constant(0))();
  IntColumn get prCount => integer().withDefault(const Constant(0))();
  IntColumn get treadmillMinutes => integer().nullable()();
  IntColumn get treadmillKcal => integer().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class SessionExercisesTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get sessionId => text()();
  TextColumn get exerciseSlug => text()();
  TextColumn get exerciseNameSnapshot => text()();
  TextColumn get status => text().withDefault(const Constant('not_started'))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  IntColumn get targetSets => integer().withDefault(const Constant(3))();
  IntColumn get targetRepMin => integer().withDefault(const Constant(8))();
  IntColumn get targetRepMax => integer().withDefault(const Constant(12))();
  IntColumn get restSec => integer().withDefault(const Constant(180))();
  RealColumn get plateWeightOverrideKg => real().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class SetsTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get sessionExerciseId => text()();
  IntColumn get setNumber => integer()();
  RealColumn get weightKg => real()();
  TextColumn get displayUnit => text().withDefault(const Constant('kg'))();
  IntColumn get reps => integer()();
  IntColumn get rir => integer().nullable()();
  BoolColumn get formBroke => boolean().withDefault(const Constant(false))();
  BoolColumn get isWarmup => boolean().withDefault(const Constant(false))();
  BoolColumn get isPr => boolean().withDefault(const Constant(false))();
  DateTimeColumn get completedAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}
