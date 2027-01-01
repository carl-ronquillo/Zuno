import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/recovery_and_checkin.dart';
import 'package:zuno/domain/workout_summary_formatter.dart';

void main() {
  group('WorkoutSummaryFormatter', () {
    test('formats short, medium, and multi-hour durations cleanly', () {
      expect(WorkoutSummaryFormatter.formatDuration(0), '< 1 min');
      expect(WorkoutSummaryFormatter.formatDuration(35), '< 1 min');
      expect(WorkoutSummaryFormatter.formatDuration(60), '1 min');
      expect(WorkoutSummaryFormatter.formatDuration(2520), '42 min');
      expect(WorkoutSummaryFormatter.formatDuration(3600), '1h');
      expect(WorkoutSummaryFormatter.formatDuration(4500), '1h 15m');
    });

    test('formats lifted weight with thousands commas', () {
      expect(WorkoutSummaryFormatter.formatWeightKg(0), '0 kg');
      expect(WorkoutSummaryFormatter.formatWeightKg(850.4), '850 kg');
      expect(WorkoutSummaryFormatter.formatWeightKg(4820), '4,820 kg');
      expect(WorkoutSummaryFormatter.formatWeightKg(12500.2), '12,500 kg');
    });

    test('builds concise share text with optional PR count', () {
      expect(
        WorkoutSummaryFormatter.buildShareText(
          title: 'Push Day',
          totalVolumeKg: 4820,
          completedSets: 18,
          prCount: 2,
          durationSec: 2880,
        ),
        'Finished Push Day on Zuno: 4,820 kg • 18 sets • 48 min • 2 new PRs',
      );
      expect(
        WorkoutSummaryFormatter.buildShareText(
          title: 'Leg Day',
          totalVolumeKg: 3200,
          completedSets: 12,
          prCount: 0,
          durationSec: 3900,
        ),
        'Finished Leg Day on Zuno: 3,200 kg • 12 sets • 1h 5m',
      );
    });
  });

  group('RecoveryAndCheckinEngine.computeActiveWeekStreak', () {
    test('counts consecutive trained calendar weeks accurately', () {
      final now = DateTime(2027, 1, 1, 10, 0); // Friday of ISO week
      expect(
        RecoveryAndCheckinEngine.computeActiveWeekStreak(
          <DateTime>[],
          now: now,
        ),
        0,
      );

      // Trained this week, last week, and 2 weeks ago -> 3-week streak
      expect(
        RecoveryAndCheckinEngine.computeActiveWeekStreak(<DateTime>[
          DateTime(2026, 12, 31),
          DateTime(2026, 12, 23),
          DateTime(2026, 12, 16),
          DateTime(2026, 12, 15), // duplicate week should not double count
        ], now: now),
        3,
      );

      // Haven't trained yet this week, but trained last 2 weeks -> streak still active (2)
      expect(
        RecoveryAndCheckinEngine.computeActiveWeekStreak(<DateTime>[
          DateTime(2026, 12, 24),
          DateTime(2026, 12, 17),
        ], now: now),
        2,
      );

      // Missed last week -> only current week counts (1)
      expect(
        RecoveryAndCheckinEngine.computeActiveWeekStreak(<DateTime>[
          DateTime(2026, 12, 30),
          DateTime(2026, 12, 14),
        ], now: now),
        1,
      );

      // Last workout was 3 weeks ago -> streak broken (0)
      expect(
        RecoveryAndCheckinEngine.computeActiveWeekStreak(<DateTime>[
          DateTime(2026, 12, 8),
        ], now: now),
        0,
      );
    });
  });

  group('SessionRepository.lastTrainedAtByMuscle', () {
    test(
      'tracks actual working-set timestamps and ignores warmup-only sets',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        final db = ZunoDatabase.inMemory();
        addTearDown(db.close);
        final wRepo = WorkoutRepository(db: db, userId: 'test-user');
        final sRepo = SessionRepository(
          db: db,
          userId: 'test-user',
          workoutRepo: wRepo,
        );

        await db
            .into(db.exercisesTable)
            .insert(
              ExercisesTableCompanion.insert(
                id: 'ex-bench',
                slug: 'flat-barbell-bench-press',
                name: 'Barbell Bench Press',
                primaryMuscle: 'chest',
                equipment: 'barbell',
                movementType: 'compound',
                defaultRepMin: const Value(6),
                defaultRepMax: const Value(10),
              ),
            );
        await db
            .into(db.exercisesTable)
            .insert(
              ExercisesTableCompanion.insert(
                id: 'ex-row',
                slug: 'seated-cable-row',
                name: 'Seated Cable Row',
                primaryMuscle: 'back',
                equipment: 'cable',
                movementType: 'compound',
                defaultRepMin: const Value(8),
                defaultRepMax: const Value(12),
              ),
            );

        final sessionId = await sRepo.startEmptySession(title: 'Upper Body');
        final bench = await wRepo.getExerciseBySlug('flat-barbell-bench-press');
        final row = await wRepo.getExerciseBySlug('seated-cable-row');

        final benchExId = await sRepo.addExerciseToSession(
          sessionId: sessionId,
          exercise: bench!,
        );
        final rowExId = await sRepo.addExerciseToSession(
          sessionId: sessionId,
          exercise: row!,
        );
        final sessionExs = await sRepo.getSessionExercises(sessionId);

        // Log 1 working set for chest, only a warm-up set for back
        await sRepo.logSet(
          sessionExercise: sessionExs.firstWhere((e) => e.id == benchExId),
          weightKg: 80,
          reps: 8,
          displayUnit: 'kg',
        );
        await sRepo.logSet(
          sessionExercise: sessionExs.firstWhere((e) => e.id == rowExId),
          weightKg: 30,
          reps: 12,
          displayUnit: 'kg',
          isWarmup: true,
        );

        final lastMap = await sRepo.lastTrainedAtByMuscle();
        expect(lastMap.containsKey('chest'), isTrue);
        expect(lastMap.containsKey('back'), isFalse);
      },
    );
  });
}
