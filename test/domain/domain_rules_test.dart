import 'package:flutter_test/flutter_test.dart';
import 'package:zuno/domain/calorie_calculator.dart';
import 'package:zuno/domain/planner_rules.dart';
import 'package:zuno/domain/progression_engine.dart';
import 'package:zuno/domain/recovery_and_checkin.dart';
import 'package:zuno/domain/rest_timer_state.dart';
import 'package:zuno/domain/unit_converter.dart';
import 'package:zuno/features/auth/auth_storage.dart';

void main() {
  group('UnitConverter', () {
    test('converts kg, lbs, and plates accurately', () {
      expect(UnitConverter.kgToDisplay(100, WeightUnit.kg), 100);
      expect(
        UnitConverter.kgToDisplay(100, WeightUnit.lbs),
        closeTo(220.46, 0.05),
      );
      expect(
        UnitConverter.kgToDisplay(45, WeightUnit.plates, plateWeightKg: 5),
        9,
      );
      expect(
        UnitConverter.displayToKg(8, WeightUnit.plates, plateWeightKg: 7.5),
        60,
      );
      expect(
        UnitConverter.displayToKg(220.46226, WeightUnit.lbs),
        closeTo(100, 0.01),
      );
    });
  });

  group('CalorieCalculator', () {
    test(
      'computes Mifflin-St Jeor BMR, TDEE, and macros within spec bounds',
      () {
        final plan = CalorieCalculator.calculate(
          weightKg: 80,
          heightCm: 178,
          ageYears: 26,
          sex: BiologicalSex.male,
          activity: ActivityLevel.moderate,
          goal: TrainingGoal.buildMuscle,
          proteinPerKg: 2.0,
          fatPerKg: 0.8,
        );
        // BMR = 800 + 1112.5 - 130 + 5 = 1787.5 -> 1788
        expect(plan.bmr, 1788);
        expect(plan.tdee, (1788 * 1.55).round());
        expect(plan.targetKcal, plan.tdee + 250);
        expect(plan.proteinG, 160);
        expect(plan.fatG, 64);
        expect(plan.carbsG, greaterThan(200));
      },
    );

    test('computes US Navy body fat, lean mass, and treadmill walk kcal', () {
      final bf = CalorieCalculator.usNavyBodyFatPct(
        sex: BiologicalSex.male,
        heightCm: 178,
        neckCm: 39,
        waistCm: 84,
      );
      expect(bf, isNotNull);
      expect(bf!, inInclusiveRange(10.0, 22.0));
      expect(CalorieCalculator.leanMassKg(80, 15), 68.0);
      expect(
        CalorieCalculator.estimateInclineWalkKcal(
          weightKg: 80,
          minutes: 15,
          met: 6.0,
        ),
        120,
      );
    });
  });

  group('ProgressionEngine', () {
    test('calculates Epley 1RM and triggers double progression after 2 clean sessions', () {
      expect(ProgressionEngine.epley1Rm(100, 1), 100);
      expect(ProgressionEngine.epley1Rm(100, 10), closeTo(133.33, 0.02));

      final sessions = <SessionLiftSummary>[
        SessionLiftSummary(
          performedAt: DateTime(2026, 12, 1),
          workingSets: const <LoggedSetSnapshot>[
            LoggedSetSnapshot(weightKg: 40, reps: 12),
            LoggedSetSnapshot(weightKg: 40, reps: 12),
            LoggedSetSnapshot(weightKg: 40, reps: 12),
          ],
        ),
        SessionLiftSummary(
          performedAt: DateTime(2026, 12, 5),
          workingSets: const <LoggedSetSnapshot>[
            LoggedSetSnapshot(weightKg: 40, reps: 12),
            LoggedSetSnapshot(weightKg: 40, reps: 12),
            LoggedSetSnapshot(weightKg: 40, reps: 13),
          ],
        ),
      ];

      final suggestion = ProgressionEngine.evaluateDoubleProgression(
        recentSessionsOldestFirst: sessions,
        repMin: 8,
        repMax: 12,
        equipment: 'machine',
        plateWeightKg: 5,
      );
      expect(suggestion, isNotNull);
      expect(suggestion!.suggestedWeightKg, 45.0);
      expect(suggestion.targetRepReset, 8);
    });

    test('does not suggest load increase when form broke', () {
      final sessions = <SessionLiftSummary>[
        SessionLiftSummary(
          performedAt: DateTime(2026, 12, 1),
          workingSets: const <LoggedSetSnapshot>[
            LoggedSetSnapshot(weightKg: 40, reps: 12),
          ],
        ),
        SessionLiftSummary(
          performedAt: DateTime(2026, 12, 5),
          workingSets: const <LoggedSetSnapshot>[
            LoggedSetSnapshot(weightKg: 40, reps: 12, formBroke: true),
          ],
        ),
      ];
      final res = ProgressionEngine.evaluateDoubleProgression(
        recentSessionsOldestFirst: sessions,
        repMin: 8,
        repMax: 12,
        equipment: 'barbell',
      );
      expect(res, isNull);
    });

    test('detects plateau across 3 flat or falling sessions', () {
      final flat = <SessionLiftSummary>[
        SessionLiftSummary(
          performedAt: DateTime(2026, 11, 15),
          workingSets: const <LoggedSetSnapshot>[
            LoggedSetSnapshot(weightKg: 80, reps: 8),
          ],
        ),
        SessionLiftSummary(
          performedAt: DateTime(2026, 11, 22),
          workingSets: const <LoggedSetSnapshot>[
            LoggedSetSnapshot(weightKg: 80, reps: 8),
          ],
        ),
        SessionLiftSummary(
          performedAt: DateTime(2026, 11, 29),
          workingSets: const <LoggedSetSnapshot>[
            LoggedSetSnapshot(weightKg: 80, reps: 7),
          ],
        ),
      ];
      final plateau = ProgressionEngine.detectPlateau(flat);
      expect(plateau, isNotNull);
      expect(plateau!.options.length, greaterThanOrEqualTo(4));
    });

    test('returns concrete inline post-set tips', () {
      expect(
        ProgressionEngine.inlinePostSetTip(
          reps: 14,
          repMin: 8,
          repMax: 12,
          formBroke: false,
        ),
        contains('Add weight'),
      );
      expect(
        ProgressionEngine.inlinePostSetTip(
          reps: 10,
          repMin: 8,
          repMax: 12,
          formBroke: true,
        ),
        contains('Form broke'),
      );
    });
  });

  group('RecoveryAndCheckinEngine', () {
    test('scales muscle recovery by hard sets and elapsed hours', () {
      final fresh = RecoveryAndCheckinEngine.estimateMuscleRecovery(
        muscle: 'biceps',
        hardSets: 6,
        hoursSinceSession: 48,
      );
      expect(fresh.recoveryPct, 100);
      expect(fresh.label, 'FRESH');

      final fatigued = RecoveryAndCheckinEngine.estimateMuscleRecovery(
        muscle: 'quads',
        hardSets: 10,
        hoursSinceSession: 12,
      );
      expect(fatigued.recoveryPct, lessThan(40));
      expect(fatigued.label, 'FATIGUED');
    });

    test(
      'flags 3-week flat cut in weekly check-in with concrete adjustment',
      () {
        final tips = RecoveryAndCheckinEngine.evaluateWeeklyCheckin(
          const WeeklyCheckinInput(
            goal: TrainingGoal.loseFat,
            weeklyWeightsOldestFirst: <double>[80.0, 80.1, 80.0],
            adherencePct: 92,
            avgCaloriesKcal: 2100,
            targetCaloriesKcal: 2100,
            sleepScore: 4,
            sorenessScore: 2,
          ),
        );
        expect(tips.any((t) => t.contains('Cut 150 kcal')), isTrue);
      },
    );
  });

  group('PlannerRules', () {
    test('ranks splits by weekly availability and compresses sessions to time budget', () {
      expect(PlannerRules.rankSplitsForDays(3).first, 'full_body');
      expect(PlannerRules.rankSplitsForDays(4).first, 'upper_lower');
      expect(PlannerRules.rankSplitsForDays(6).first, 'ppl_6');

      final fullDay = const <PlannedExerciseItem>[
        PlannedExerciseItem(
          slug: 'incline-dumbbell-press',
          name: 'Incline DB',
          isCompound: true,
          sets: 3,
          repMin: 8,
          repMax: 12,
          restSec: 180,
        ),
        PlannedExerciseItem(
          slug: 'machine-shoulder-press',
          name: 'Shoulder Press',
          isCompound: true,
          sets: 3,
          repMin: 8,
          repMax: 12,
          restSec: 180,
        ),
        PlannedExerciseItem(
          slug: 'pec-deck',
          name: 'Pec Deck',
          isCompound: false,
          sets: 3,
          repMin: 8,
          repMax: 12,
          restSec: 120,
        ),
        PlannedExerciseItem(
          slug: 'lateral-raise-machine',
          name: 'Lateral Raise',
          isCompound: false,
          sets: 3,
          repMin: 10,
          repMax: 15,
          restSec: 120,
        ),
        PlannedExerciseItem(
          slug: 'tricep-pushdown',
          name: 'Pushdown',
          isCompound: false,
          sets: 3,
          repMin: 8,
          repMax: 12,
          restSec: 120,
        ),
        PlannedExerciseItem(
          slug: 'tricep-extension',
          name: 'Overhead Ext',
          isCompound: false,
          sets: 3,
          repMin: 8,
          repMax: 12,
          restSec: 120,
        ),
      ];
      final compressed = PlannerRules.compressToMinutes(
        input: fullDay,
        availableMinutes: 30,
      );
      expect(compressed.exercises.first.isCompound, isTrue);
      expect(compressed.supersetCount, greaterThan(0));
      expect(compressed.estimatedMinutes, lessThanOrEqualTo(32));
    });
  });

  group('RestTimerState & ZunoPasswordPolicy', () {
    test(
      'computes countdown strictly from endEpochMs and supports +30/-30 adjust',
      () {
        final t0 = DateTime(2026, 12, 8, 8, 0, 0);
        final started = RestTimerState.start(durationSec: 180, now: t0);
        expect(
          started.remainingSeconds(t0.add(const Duration(seconds: 60))),
          120,
        );

        final bumped = started.adjust(30, t0.add(const Duration(seconds: 60)));
        expect(
          bumped.remainingSeconds(t0.add(const Duration(seconds: 60))),
          150,
        );
        expect(bumped.isFinished(t0.add(const Duration(seconds: 215))), isTrue);
        expect(RestTimerState.formatMmSs(95), '01:35');
      },
    );

    test('rejects short and common passwords while scoring strong ones', () {
      expect(ZunoPasswordPolicy.validate('short'), isNotNull);
      expect(ZunoPasswordPolicy.validate('password123'), isNotNull);
      expect(ZunoPasswordPolicy.validate('Barbell#Squat99'), isNull);
      expect(ZunoPasswordPolicy.strengthScore('Barbell#Squat99'), 4);
    });
  });
}
