import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/progression_engine.dart';
import 'package:zuno/features/auth/auth_state.dart';

const String _kActiveWorkoutRouteKey = 'zuno.active_workout.route';
const String _kActiveWorkoutSessionIdKey = 'zuno.active_workout.session_id';
const String _kActiveExerciseDraftPrefix = 'zuno.active_workout.draft.';

final class ActiveWorkoutSummary {
  const ActiveWorkoutSummary({
    required this.session,
    required this.completedSets,
    required this.totalTargetSets,
    required this.exerciseCount,
  });

  final WorkoutSessionsTableData session;
  final int completedSets;
  final int totalTargetSets;
  final int exerciseCount;
}

final sessionRepositoryProvider = Provider<SessionRepository>((ref) {
  final db = ref.watch(zunoDatabaseProvider);
  final userId =
      ref.watch(authControllerProvider).userId ?? 'local-offline-user';
  final workoutRepo = ref.watch(workoutRepositoryProvider);
  return SessionRepository(db: db, userId: userId, workoutRepo: workoutRepo);
});

/// Handles active workout sessions, unordered checklists, set logging, PR
/// detection, and historical lift queries in Drift.
final class SessionRepository {
  SessionRepository({
    required this.db,
    required this.userId,
    required this.workoutRepo,
  });

  final ZunoDatabase db;
  final String userId;
  final WorkoutRepository workoutRepo;
  static const Uuid _uuid = Uuid();

  Future<String> startSessionFromPlanDay(PlanDaysTableData day) async {
    final now = DateTime.now();
    final sessionId = _uuid.v4();
    await db
        .into(db.workoutSessionsTable)
        .insert(
          WorkoutSessionsTableCompanion.insert(
            id: sessionId,
            userId: userId,
            planId: Value(day.planId),
            planDayId: Value(day.id),
            title: day.name,
            sessionType: Value(day.sessionType),
            status: const Value('in_progress'),
            startedAt: Value(now),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );

    final planItems = await workoutRepo.getPlanExercises(day.id);
    for (var i = 0; i < planItems.length; i++) {
      final item = planItems[i];
      final ex = await workoutRepo.getExerciseBySlug(item.exerciseSlug);
      await db
          .into(db.sessionExercisesTable)
          .insert(
            SessionExercisesTableCompanion.insert(
              id: _uuid.v4(),
              userId: userId,
              sessionId: sessionId,
              exerciseSlug: item.exerciseSlug,
              exerciseNameSnapshot: ex?.name ?? item.exerciseSlug,
              status: const Value('not_started'),
              sortOrder: Value(i),
              targetSets: Value(item.targetSets),
              targetRepMin: Value(item.targetRepMin),
              targetRepMax: Value(item.targetRepMax),
              restSec: Value(item.restSec),
              plateWeightOverrideKg: Value(item.plateWeightOverrideKg),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
          );
    }
    await saveActiveWorkoutRoute(
      sessionId: sessionId,
      route: '/workout/$sessionId',
    );
    return sessionId;
  }

  Future<String> startEmptySession({String title = 'Quick Workout'}) async {
    final now = DateTime.now();
    final sessionId = _uuid.v4();
    await db
        .into(db.workoutSessionsTable)
        .insert(
          WorkoutSessionsTableCompanion.insert(
            id: sessionId,
            userId: userId,
            title: title.trim().isEmpty ? 'Quick Workout' : title.trim(),
            sessionType: const Value('full'),
            status: const Value('in_progress'),
            startedAt: Value(now),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );
    await saveActiveWorkoutRoute(
      sessionId: sessionId,
      route: '/workout/$sessionId',
    );
    return sessionId;
  }

  /// Persists the exact in-progress workout route so returning from Home or
  /// app eviction puts the user right back into their active workout.
  static Future<void> saveActiveWorkoutRoute({
    required String sessionId,
    required String route,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kActiveWorkoutSessionIdKey, sessionId);
      await prefs.setString(_kActiveWorkoutRouteKey, route);
    } catch (_) {}
  }

  static Future<String?> readActiveWorkoutRoute(String sessionId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedId = prefs.getString(_kActiveWorkoutSessionIdKey);
      if (savedId != sessionId) return null;
      return prefs.getString(_kActiveWorkoutRouteKey);
    } catch (_) {
      return null;
    }
  }

  static Future<void> clearActiveWorkoutRoute() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_kActiveWorkoutRouteKey);
      await prefs.remove(_kActiveWorkoutSessionIdKey);
      final draftKeys = prefs
          .getKeys()
          .where((k) => k.startsWith(_kActiveExerciseDraftPrefix))
          .toList();
      for (final key in draftKeys) {
        await prefs.remove(key);
      }
    } catch (_) {}
  }

  static Future<void> saveExerciseDraft({
    required String sessionExerciseId,
    required List<Map<String, Object?>> rows,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        '$_kActiveExerciseDraftPrefix$sessionExerciseId',
        jsonEncode(rows),
      );
    } catch (_) {}
  }

  static Future<List<Map<String, Object?>>> readExerciseDraft(
    String sessionExerciseId,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(
        '$_kActiveExerciseDraftPrefix$sessionExerciseId',
      );
      if (raw == null || raw.isEmpty) return const <Map<String, Object?>>[];
      final decoded = jsonDecode(raw) as List<Object?>;
      return decoded.whereType<Map<String, Object?>>().toList();
    } catch (_) {
      return const <Map<String, Object?>>[];
    }
  }

  static Future<void> clearExerciseDraft(String sessionExerciseId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('$_kActiveExerciseDraftPrefix$sessionExerciseId');
    } catch (_) {}
  }

  /// Returns the newest unfinished in-progress workout for the current account,
  /// or null if no workout is currently running.
  Future<ActiveWorkoutSummary?> getActiveInProgressSession() async {
    final session =
        await (db.select(db.workoutSessionsTable)
              ..where(
                (t) =>
                    t.userId.equals(userId) &
                    t.status.equals('in_progress') &
                    t.deletedAt.isNull(),
              )
              ..orderBy([(t) => OrderingTerm.desc(t.startedAt)])
              ..limit(1))
            .getSingleOrNull();
    if (session == null) return null;

    final exRows = await getSessionExercises(session.id);
    var completed = 0;
    var targets = 0;
    for (final ex in exRows) {
      targets += ex.targetSets;
      final sets = await getSetsForExercise(ex.id);
      completed += sets.length;
    }
    return ActiveWorkoutSummary(
      session: session,
      completedSets: completed,
      totalTargetSets: targets,
      exerciseCount: exRows.length,
    );
  }

  Future<String> addExerciseToSession({
    required String sessionId,
    required ExercisesTableData exercise,
    int targetSets = 3,
    int restSec = 180,
  }) async {
    final existing = await getSessionExercises(sessionId);
    final now = DateTime.now();
    final id = _uuid.v4();
    await db
        .into(db.sessionExercisesTable)
        .insert(
          SessionExercisesTableCompanion.insert(
            id: id,
            userId: userId,
            sessionId: sessionId,
            exerciseSlug: exercise.slug,
            exerciseNameSnapshot: exercise.name,
            status: const Value('not_started'),
            sortOrder: Value(existing.length),
            targetSets: Value(targetSets.clamp(1, 20)),
            targetRepMin: Value(exercise.defaultRepMin),
            targetRepMax: Value(exercise.defaultRepMax),
            restSec: Value(restSec.clamp(15, 600)),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );
    return id;
  }

  Future<void> updateSessionExerciseTargets({
    required String sessionExerciseId,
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
      db.sessionExercisesTable,
    )..where((t) => t.id.equals(sessionExerciseId))).write(
      SessionExercisesTableCompanion(
        targetSets: safeSets != null ? Value(safeSets) : const Value.absent(),
        targetRepMin: safeMin != null ? Value(safeMin) : const Value.absent(),
        targetRepMax: safeMax != null ? Value(safeMax) : const Value.absent(),
        restSec: safeRest != null ? Value(safeRest) : const Value.absent(),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<WorkoutSessionsTableData?> getSession(String sessionId) {
    return (db.select(
      db.workoutSessionsTable,
    )..where((t) => t.id.equals(sessionId))).getSingleOrNull();
  }

  Future<List<SessionExercisesTableData>> getSessionExercises(
    String sessionId,
  ) {
    return (db.select(db.sessionExercisesTable)
          ..where((t) => t.sessionId.equals(sessionId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
  }

  Future<List<SetsTableData>> getSetsForExercise(String sessionExerciseId) {
    return (db.select(db.setsTable)
          ..where(
            (t) =>
                t.sessionExerciseId.equals(sessionExerciseId) &
                t.deletedAt.isNull(),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.setNumber)]))
        .get();
  }

  Future<bool> logSet({
    required SessionExercisesTableData sessionExercise,
    required double weightKg,
    required int reps,
    required String displayUnit,
    int? rir,
    bool formBroke = false,
    bool isWarmup = false,
  }) async {
    final now = DateTime.now();
    final existing = await getSetsForExercise(sessionExercise.id);
    final prevBest = await bestE1rmForSlug(sessionExercise.exerciseSlug);
    final currentE1rm = isWarmup
        ? 0.0
        : ProgressionEngine.epley1Rm(weightKg, reps);
    final isPr = !isWarmup && currentE1rm > prevBest && prevBest > 0;

    final setId = _uuid.v4();
    await db
        .into(db.setsTable)
        .insert(
          SetsTableCompanion.insert(
            id: setId,
            userId: userId,
            sessionExerciseId: sessionExercise.id,
            setNumber: existing.length + 1,
            weightKg: weightKg,
            displayUnit: Value(displayUnit),
            reps: reps,
            rir: Value(rir),
            formBroke: Value(formBroke),
            isWarmup: Value(isWarmup),
            isPr: Value(isPr),
            completedAt: Value(now),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );

    final workingCount =
        existing.where((s) => !s.isWarmup).length + (isWarmup ? 0 : 1);
    final nextStatus = workingCount >= sessionExercise.targetSets
        ? 'done'
        : 'in_progress';
    await updateSessionExerciseStatus(sessionExercise.id, nextStatus);

    await db.enqueueOutbox(
      targetTable: 'sets',
      recordId: setId,
      operation: 'upsert',
      payloadJson: jsonEncode(<String, Object?>{
        'id': setId,
        'user_id': userId,
        'session_exercise_id': sessionExercise.id,
        'set_number': existing.length + 1,
        'weight_kg': weightKg,
        'display_unit': displayUnit,
        'reps': reps,
        'rir': rir,
        'form_broke': formBroke,
        'is_warmup': isWarmup,
        'is_pr': isPr,
        'updated_at': now.toIso8601String(),
      }),
    );
    return isPr;
  }

  Future<void> updateSet({
    required String setId,
    required double weightKg,
    required int reps,
    required String displayUnit,
    int? rir,
    bool? formBroke,
    bool? isWarmup,
  }) async {
    final now = DateTime.now();
    await (db.update(db.setsTable)..where((t) => t.id.equals(setId))).write(
      SetsTableCompanion(
        weightKg: Value(weightKg),
        reps: Value(reps.clamp(0, 200)),
        displayUnit: Value(displayUnit),
        rir: rir != null ? Value(rir.clamp(0, 10)) : const Value.absent(),
        formBroke: formBroke != null ? Value(formBroke) : const Value.absent(),
        isWarmup: isWarmup != null ? Value(isWarmup) : const Value.absent(),
        updatedAt: Value(now),
      ),
    );
    await db.enqueueOutbox(
      targetTable: 'sets',
      recordId: setId,
      operation: 'upsert',
      payloadJson: jsonEncode(<String, Object?>{
        'id': setId,
        'user_id': userId,
        'weight_kg': weightKg,
        'reps': reps,
        'display_unit': displayUnit,
        'updated_at': now.toIso8601String(),
      }),
    );
  }

  Future<List<SetsTableData>> lastSessionSetsForSlug(
    String slug, {
    String? excludeSessionId,
  }) async {
    final rows =
        await (db.select(db.sessionExercisesTable)
              ..where(
                (t) =>
                    t.userId.equals(userId) &
                    t.exerciseSlug.equals(slug) &
                    t.deletedAt.isNull(),
              )
              ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
            .get();
    for (final row in rows) {
      if (excludeSessionId != null && row.sessionId == excludeSessionId) {
        continue;
      }
      final sets = await getSetsForExercise(row.id);
      if (sets.isNotEmpty) return sets;
    }
    return const <SetsTableData>[];
  }

  Future<void> deleteSet(String setId) async {
    final now = DateTime.now();
    await (db.update(db.setsTable)..where((t) => t.id.equals(setId))).write(
      SetsTableCompanion(deletedAt: Value(now), updatedAt: Value(now)),
    );
  }

  Future<void> updateSessionExerciseStatus(String id, String status) async {
    await (db.update(
      db.sessionExercisesTable,
    )..where((t) => t.id.equals(id))).write(
      SessionExercisesTableCompanion(
        status: Value(status),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> swapSessionExercise(
    String id,
    ExercisesTableData replacement,
  ) async {
    await (db.update(
      db.sessionExercisesTable,
    )..where((t) => t.id.equals(id))).write(
      SessionExercisesTableCompanion(
        exerciseSlug: Value(replacement.slug),
        exerciseNameSnapshot: Value(replacement.name),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> discardSession(String sessionId) async {
    final now = DateTime.now();
    await (db.update(
      db.workoutSessionsTable,
    )..where((t) => t.id.equals(sessionId))).write(
      WorkoutSessionsTableCompanion(
        status: const Value('discarded'),
        deletedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
    await (db.update(
      db.sessionExercisesTable,
    )..where((t) => t.sessionId.equals(sessionId))).write(
      SessionExercisesTableCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
    await clearActiveWorkoutRoute();
  }

  Future<WorkoutSessionsTableData> finishSession({
    required String sessionId,
    int? treadmillMinutes,
    int? treadmillKcal,
  }) async {
    final now = DateTime.now();
    final session = await (db.select(
      db.workoutSessionsTable,
    )..where((t) => t.id.equals(sessionId))).getSingle();
    final exRows = await getSessionExercises(sessionId);

    var totalVolume = 0.0;
    var prCount = 0;
    for (final ex in exRows) {
      final sets = await getSetsForExercise(ex.id);
      for (final s in sets) {
        if (!s.isWarmup) {
          totalVolume += s.weightKg * s.reps;
          if (s.isPr) prCount++;
        }
      }
    }

    final durationSec = now
        .difference(session.startedAt)
        .inSeconds
        .clamp(0, 86400);
    await (db.update(
      db.workoutSessionsTable,
    )..where((t) => t.id.equals(sessionId))).write(
      WorkoutSessionsTableCompanion(
        status: const Value('completed'),
        endedAt: Value(now),
        durationSec: Value(durationSec),
        totalVolumeKg: Value(double.parse(totalVolume.toStringAsFixed(1))),
        prCount: Value(prCount),
        treadmillMinutes: Value(treadmillMinutes),
        treadmillKcal: Value(treadmillKcal),
        updatedAt: Value(now),
      ),
    );
    await db.enqueueOutbox(
      targetTable: 'workout_sessions',
      recordId: sessionId,
      operation: 'upsert',
      payloadJson: jsonEncode(<String, Object?>{
        'id': sessionId,
        'user_id': userId,
        'title': session.title,
        'status': 'completed',
        'ended_at': now.toIso8601String(),
        'duration_sec': durationSec,
        'total_volume_kg': totalVolume,
        'pr_count': prCount,
        'updated_at': now.toIso8601String(),
      }),
    );

    await clearActiveWorkoutRoute();

    return (db.select(
      db.workoutSessionsTable,
    )..where((t) => t.id.equals(sessionId))).getSingle();
  }

  Future<double> bestE1rmForSlug(String slug) async {
    final exRows =
        await (db.select(db.sessionExercisesTable)..where(
              (t) => t.userId.equals(userId) & t.exerciseSlug.equals(slug),
            ))
            .get();
    var best = 0.0;
    for (final row in exRows) {
      final sets = await getSetsForExercise(row.id);
      for (final s in sets) {
        if (s.isWarmup) continue;
        final e = ProgressionEngine.epley1Rm(s.weightKg, s.reps);
        if (e > best) best = e;
      }
    }
    return best;
  }

  Future<List<SessionLiftSummary>> recentLiftHistory(String slug) async {
    final exRows =
        await (db.select(db.sessionExercisesTable)
              ..where(
                (t) => t.userId.equals(userId) & t.exerciseSlug.equals(slug),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
            .get();
    final summaries = <SessionLiftSummary>[];
    for (final row in exRows) {
      final sets = await getSetsForExercise(row.id);
      final working = sets
          .where((s) => !s.isWarmup)
          .map(
            (s) => LoggedSetSnapshot(
              weightKg: s.weightKg,
              reps: s.reps,
              formBroke: s.formBroke,
            ),
          )
          .toList();
      if (working.isNotEmpty) {
        summaries.add(
          SessionLiftSummary(performedAt: row.createdAt, workingSets: working),
        );
      }
    }
    return summaries;
  }

  Future<List<WorkoutSessionsTableData>> listCompletedSessions() {
    return (db.select(db.workoutSessionsTable)
          ..where(
            (t) =>
                t.userId.equals(userId) &
                t.status.equals('completed') &
                t.deletedAt.isNull(),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.startedAt)]))
        .get();
  }

  /// Computes weekly hard sets by primary muscle across the last 7 days.
  Future<Map<String, int>> weeklyHardSetsByMuscle() async {
    final cutoff = DateTime.now().subtract(const Duration(days: 7));
    final sessions =
        await (db.select(db.workoutSessionsTable)..where(
              (t) =>
                  t.userId.equals(userId) &
                  t.startedAt.isBiggerOrEqualValue(cutoff) &
                  t.deletedAt.isNull(),
            ))
            .get();
    final totals = <String, int>{};
    for (final s in sessions) {
      final exRows = await getSessionExercises(s.id);
      for (final se in exRows) {
        final sets = await getSetsForExercise(se.id);
        final hard = sets.where((x) => !x.isWarmup).length;
        if (hard == 0) continue;
        final catalog = await workoutRepo.getExerciseBySlug(se.exerciseSlug);
        final muscle = catalog?.primaryMuscle ?? 'chest';
        totals[muscle] = (totals[muscle] ?? 0) + hard;
      }
    }
    return totals;
  }

  /// Returns the most recent working-set timestamp per primary muscle over the
  /// last 14 days so Muscle Freshness reflects actual elapsed recovery hours.
  Future<Map<String, DateTime>> lastTrainedAtByMuscle() async {
    final cutoff = DateTime.now().subtract(const Duration(days: 14));
    final sessions =
        await (db.select(db.workoutSessionsTable)..where(
              (t) =>
                  t.userId.equals(userId) &
                  t.startedAt.isBiggerOrEqualValue(cutoff) &
                  t.deletedAt.isNull(),
            ))
            .get();
    final latestByMuscle = <String, DateTime>{};
    for (final s in sessions) {
      final exRows = await getSessionExercises(s.id);
      for (final se in exRows) {
        final sets = await getSetsForExercise(se.id);
        final hardSets = sets.where((x) => !x.isWarmup).toList();
        if (hardSets.isEmpty) continue;
        final catalog = await workoutRepo.getExerciseBySlug(se.exerciseSlug);
        final muscle = catalog?.primaryMuscle ?? 'chest';
        var latest = s.endedAt ?? s.startedAt;
        for (final st in hardSets) {
          if (st.completedAt.isAfter(latest)) latest = st.completedAt;
        }
        final prev = latestByMuscle[muscle];
        if (prev == null || latest.isAfter(prev)) {
          latestByMuscle[muscle] = latest;
        }
      }
    }
    return latestByMuscle;
  }
}
