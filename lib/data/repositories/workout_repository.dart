import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/features/auth/auth_state.dart';

final workoutRepositoryProvider = Provider<WorkoutRepository>((ref) {
  final db = ref.watch(zunoDatabaseProvider);
  final userId =
      ref.watch(authControllerProvider).userId ?? 'local-offline-user';
  return WorkoutRepository(db: db, userId: userId);
});

/// Live stream of the current user's settings (drives reactive body model sex,
/// units, and calorie goals across screens).
final userSettingsStreamProvider = StreamProvider<UserSettingsTableData?>((
  ref,
) {
  return ref.watch(workoutRepositoryProvider).watchSettings();
});

/// Effective body-model gender: 'female' only when explicitly set to female,
/// defaulting to 'male' otherwise.
final bodyModelGenderProvider = Provider<String>((ref) {
  final sex = ref.watch(userSettingsStreamProvider).asData?.value?.sex;
  return sex == 'female' ? 'female' : 'male';
});

/// Offline-first Drift repository for settings, exercise catalog, split plans,
/// body metrics, and weekly check-ins.
final class WorkoutRepository {
  WorkoutRepository({required this.db, required this.userId});

  final ZunoDatabase db;
  final String userId;
  static const Uuid _uuid = Uuid();

  Future<UserSettingsTableData?> getSettings() {
    return (db.select(db.userSettingsTable)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull()))
        .getSingleOrNull();
  }

  Stream<UserSettingsTableData?> watchSettings() {
    return (db.select(db.userSettingsTable)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull()))
        .watchSingleOrNull();
  }

  /// Serializes a Drift [UserSettingsTableData] row into the exact Postgres
  /// `public.user_settings` column shape (omitting local `id` so `onConflict:
  /// 'user_id'` updates cleanly without primary-key collisions).
  static Map<String, Object?> userSettingsToRemotePayload(
    UserSettingsTableData row,
  ) {
    List<int> weekdays = const <int>[];
    try {
      final decoded = jsonDecode(row.trainingWeekdaysJson);
      if (decoded is List<Object?>) {
        weekdays = decoded
            .whereType<num>()
            .map((e) => e.toInt())
            .where((d) => d >= 1 && d <= 7)
            .toList();
      }
    } catch (_) {}

    return <String, Object?>{
      'user_id': row.userId,
      'preferred_name': row.preferredName,
      'birth_year': row.birthYear,
      'sex': row.sex,
      'height_cm': row.heightCm,
      'experience_years': row.experienceYears,
      'goal': row.goal,
      'training_days_per_week': row.trainingDaysPerWeek,
      'training_weekdays': weekdays,
      'session_length_min': row.sessionLengthMin,
      'equipment_access': row.equipmentAccess,
      'injuries_notes': row.injuriesNotes,
      'unit_system': row.unitSystem,
      'plate_weight_kg': row.plateWeightKg,
      'default_rest_sec': row.defaultRestSec,
      'activity_level': row.activityLevel,
      'diet_preference': row.dietPreference,
      'calorie_target_kcal': row.calorieTargetKcal,
      'protein_target_g': row.proteinTargetG,
      'fat_target_g': row.fatTargetG,
      'carbs_target_g': row.carbsTargetG,
      'weekly_hard_sets_target': row.weeklyHardSetsTarget,
      'treadmill_prompt_enabled': row.treadmillPromptEnabled,
      'timer_vibrate': row.timerVibrate,
      'onboarding_completed': row.onboardingCompleted,
      'updated_at': row.updatedAt.toUtc().toIso8601String(),
    };
  }

  Future<void> saveSettings(UserSettingsTableCompanion companion) async {
    final now = DateTime.now();
    final existing = await getSettings();
    final id = existing?.id ?? _uuid.v4();
    await db
        .into(db.userSettingsTable)
        .insertOnConflictUpdate(
          companion.copyWith(
            id: Value(id),
            userId: Value(userId),
            updatedAt: Value(now),
          ),
        );
    final saved = await getSettings();
    if (saved == null) return;
    final payload = userSettingsToRemotePayload(saved);

    // Replace any older queued settings rows so sync never stalls on stale payloads.
    await (db.delete(db.syncOutboxTable)
          ..where(
            (t) =>
                t.targetTable.equals('user_settings') &
                t.recordId.equals(id),
          ))
        .go();

    // Best-effort immediate push when signed in & online so onboarding never resets.
    var pushed = false;
    try {
      final client = Supabase.instance.client;
      if (client.auth.currentUser?.id == userId) {
        await client
            .from('user_settings')
            .upsert(payload, onConflict: 'user_id');
        pushed = true;
      }
    } catch (_) {
      pushed = false;
    }

    if (!pushed) {
      await db.enqueueOutbox(
        targetTable: 'user_settings',
        recordId: id,
        operation: 'upsert',
        payloadJson: jsonEncode(payload),
      );
    }
  }

  Future<List<ExercisesTableData>> listExercises({
    String? primaryMuscle,
    String? equipment,
    String? query,
    bool mostKnownOnly = false,
    bool bestPickOnly = false,
  }) async {
    final all =
        await (db.select(db.exercisesTable)
              ..where((t) => t.deletedAt.isNull())
              ..orderBy([(t) => OrderingTerm.asc(t.name)]))
            .get();
    final q = query?.trim().toLowerCase() ?? '';
    return all.where((ex) {
      if (primaryMuscle != null &&
          primaryMuscle.isNotEmpty &&
          ex.primaryMuscle.toLowerCase() != primaryMuscle.toLowerCase()) {
        return false;
      }
      if (equipment != null &&
          equipment.isNotEmpty &&
          ex.equipment.toLowerCase() != equipment.toLowerCase()) {
        return false;
      }
      if (mostKnownOnly && !ex.isMostKnown) return false;
      if (bestPickOnly && !ex.isBestPick) return false;
      if (q.isNotEmpty &&
          !ex.name.toLowerCase().contains(q) &&
          !ex.primaryMuscle.toLowerCase().contains(q)) {
        return false;
      }
      return true;
    }).toList();
  }

  Future<ExercisesTableData?> getExerciseBySlug(String slug) {
    return (db.select(
      db.exercisesTable,
    )..where((t) => t.slug.equals(slug))).getSingleOrNull();
  }

  Future<List<Map<String, Object?>>> loadSplitTemplates() async {
    final raw = await rootBundle.loadString('assets/seed/split_templates.json');
    final list = jsonDecode(raw) as List<Object?>;
    return list.whereType<Map<String, Object?>>().toList();
  }

  Future<String> applySplitTemplate({
    required Map<String, Object?> template,
    required List<int> chosenWeekdays,
  }) async {
    final now = DateTime.now();
    await (db.update(
      db.plansTable,
    )..where((t) => t.userId.equals(userId))).write(
      PlansTableCompanion(isActive: const Value(false), updatedAt: Value(now)),
    );

    final planId = _uuid.v4();
    final name = template['name']?.toString() ?? 'Custom Plan';
    final splitType = template['split_type']?.toString() ?? 'custom';
    final daysRaw = (template['days'] as List<Object?>?) ?? <Object?>[];

    await db
        .into(db.plansTable)
        .insert(
          PlansTableCompanion.insert(
            id: planId,
            userId: userId,
            name: name,
            splitType: splitType,
            isActive: const Value(true),
            daysPerWeek: Value(daysRaw.length.clamp(1, 7)),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );
    await db.enqueueOutbox(
      targetTable: 'plans',
      recordId: planId,
      operation: 'upsert',
      payloadJson: jsonEncode(<String, Object?>{
        'id': planId,
        'user_id': userId,
        'name': name,
        'split_type': splitType,
        'is_active': true,
        'days_per_week': daysRaw.length.clamp(1, 7),
        'updated_at': now.toIso8601String(),
      }),
    );

    for (var i = 0; i < daysRaw.length; i++) {
      final d = daysRaw[i];
      if (d is! Map<String, Object?>) continue;
      final dayId = _uuid.v4();
      final weekday = i < chosenWeekdays.length
          ? chosenWeekdays[i]
          : ((i % 6) + 1);
      await db
          .into(db.planDaysTable)
          .insert(
            PlanDaysTableCompanion.insert(
              id: dayId,
              userId: userId,
              planId: planId,
              name: d['name']?.toString() ?? 'Day ${i + 1}',
              sessionType: Value(d['session_type']?.toString() ?? 'full'),
              weekday: Value(weekday),
              sortOrder: Value(i),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
          );
      final exList = (d['exercises'] as List<Object?>?) ?? <Object?>[];
      for (var j = 0; j < exList.length; j++) {
        final e = exList[j];
        if (e is! Map<String, Object?>) continue;
        await db
            .into(db.planExercisesTable)
            .insert(
              PlanExercisesTableCompanion.insert(
                id: _uuid.v4(),
                userId: userId,
                planDayId: dayId,
                exerciseSlug: e['slug']?.toString() ?? 'pec-deck',
                sortOrder: Value(j),
                targetSets: Value((e['sets'] as num?)?.toInt() ?? 3),
                targetRepMin: Value((e['rep_min'] as num?)?.toInt() ?? 8),
                targetRepMax: Value((e['rep_max'] as num?)?.toInt() ?? 12),
                restSec: Value((e['rest_sec'] as num?)?.toInt() ?? 180),
                createdAt: Value(now),
                updatedAt: Value(now),
              ),
            );
      }
    }
    return planId;
  }

  Future<PlansTableData?> getActivePlan() {
    return (db.select(db.plansTable)
          ..where(
            (t) =>
                t.userId.equals(userId) &
                t.isActive.equals(true) &
                t.deletedAt.isNull(),
          )
          ..limit(1))
        .getSingleOrNull();
  }

  Future<List<PlanDaysTableData>> getPlanDays(String planId) {
    return (db.select(db.planDaysTable)
          ..where((t) => t.planId.equals(planId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
  }

  Future<List<PlanExercisesTableData>> getPlanExercises(String planDayId) {
    return (db.select(db.planExercisesTable)
          ..where((t) => t.planDayId.equals(planDayId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
  }

  Future<void> addExerciseToPlanDay({
    required String planDayId,
    required String exerciseSlug,
    int targetSets = 3,
    int repMin = 8,
    int repMax = 12,
    int restSec = 180,
  }) async {
    final existing = await getPlanExercises(planDayId);
    final now = DateTime.now();
    await db
        .into(db.planExercisesTable)
        .insert(
          PlanExercisesTableCompanion.insert(
            id: _uuid.v4(),
            userId: userId,
            planDayId: planDayId,
            exerciseSlug: exerciseSlug,
            sortOrder: Value(existing.length),
            targetSets: Value(targetSets),
            targetRepMin: Value(repMin),
            targetRepMax: Value(repMax),
            restSec: Value(restSec),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );
  }

  Future<void> swapPlanExercise(String planExerciseId, String newSlug) async {
    await (db.update(
      db.planExercisesTable,
    )..where((t) => t.id.equals(planExerciseId))).write(
      PlanExercisesTableCompanion(
        exerciseSlug: Value(newSlug),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> updatePlanExercise({
    required String planExerciseId,
    int? targetSets,
    int? repMin,
    int? repMax,
    int? restSec,
  }) async {
    final safeSets = targetSets?.clamp(1, 20);
    final safeMin = repMin?.clamp(1, 50);
    final safeMax = repMax?.clamp(safeMin ?? 1, 60);
    final safeRest = restSec?.clamp(15, 600);
    await (db.update(
      db.planExercisesTable,
    )..where((t) => t.id.equals(planExerciseId))).write(
      PlanExercisesTableCompanion(
        targetSets: safeSets != null ? Value(safeSets) : const Value.absent(),
        targetRepMin: safeMin != null ? Value(safeMin) : const Value.absent(),
        targetRepMax: safeMax != null ? Value(safeMax) : const Value.absent(),
        restSec: safeRest != null ? Value(safeRest) : const Value.absent(),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> reorderPlanExercises(List<String> orderedIds) async {
    final now = DateTime.now();
    await db.batch((batch) {
      for (var i = 0; i < orderedIds.length; i++) {
        batch.update(
          db.planExercisesTable,
          PlanExercisesTableCompanion(
            sortOrder: Value(i),
            updatedAt: Value(now),
          ),
          where: (t) => t.id.equals(orderedIds[i]),
        );
      }
    });
  }

  Future<PlanDaysTableData?> getPlanDayById(String planDayId) {
    return (db.select(
      db.planDaysTable,
    )..where((t) => t.id.equals(planDayId) & t.deletedAt.isNull()))
        .getSingleOrNull();
  }

  Future<void> renamePlanDay(String planDayId, String newName) async {
    final trimmed = newName.trim();
    if (trimmed.isEmpty) return;
    await (db.update(
      db.planDaysTable,
    )..where((t) => t.id.equals(planDayId))).write(
      PlanDaysTableCompanion(
        name: Value(trimmed),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<String> createPlanDay({
    required String planId,
    required String name,
    String sessionType = 'full',
    int? weekday,
  }) async {
    final existing = await getPlanDays(planId);
    final now = DateTime.now();
    final dayId = _uuid.v4();
    await db
        .into(db.planDaysTable)
        .insert(
          PlanDaysTableCompanion.insert(
            id: dayId,
            userId: userId,
            planId: planId,
            name: name.trim().isEmpty ? 'Workout ${existing.length + 1}' : name.trim(),
            sessionType: Value(sessionType),
            weekday: Value(weekday),
            sortOrder: Value(existing.length),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );
    return dayId;
  }

  Future<void> removePlanExercise(String planExerciseId) async {
    final now = DateTime.now();
    await (db.update(
      db.planExercisesTable,
    )..where((t) => t.id.equals(planExerciseId))).write(
      PlanExercisesTableCompanion(deletedAt: Value(now), updatedAt: Value(now)),
    );
  }

  Future<void> logBodyMetric({
    required String recordedOn,
    double? weightKg,
    double? neckCm,
    double? waistCm,
    double? hipCm,
    double? manualBodyFatPct,
    double? navyBodyFatPct,
  }) async {
    final now = DateTime.now();
    final id = _uuid.v4();
    await db
        .into(db.bodyMetricsTable)
        .insert(
          BodyMetricsTableCompanion.insert(
            id: id,
            userId: userId,
            recordedOn: recordedOn,
            weightKg: Value(weightKg),
            neckCm: Value(neckCm),
            waistCm: Value(waistCm),
            hipCm: Value(hipCm),
            manualBodyFatPct: Value(manualBodyFatPct),
            navyBodyFatPct: Value(navyBodyFatPct),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );
    await db.enqueueOutbox(
      targetTable: 'body_metrics',
      recordId: id,
      operation: 'upsert',
      payloadJson: jsonEncode(<String, Object?>{
        'id': id,
        'user_id': userId,
        'recorded_on': recordedOn,
        'weight_kg': weightKg,
        'updated_at': now.toIso8601String(),
      }),
    );
  }

  Future<List<BodyMetricsTableData>> listBodyMetrics() {
    return (db.select(db.bodyMetricsTable)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.recordedOn)]))
        .get();
  }

  Future<void> saveWeeklyCheckin(WeeklyCheckinsTableCompanion companion) async {
    final now = DateTime.now();
    await db
        .into(db.weeklyCheckinsTable)
        .insert(
          companion.copyWith(
            id: Value(_uuid.v4()),
            userId: Value(userId),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );
  }

  Future<List<WeeklyCheckinsTableData>> listWeeklyCheckins() {
    return (db.select(db.weeklyCheckinsTable)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.weekStart)]))
        .get();
  }
}
