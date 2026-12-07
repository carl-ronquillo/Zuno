import 'package:flutter_test/flutter_test.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/nutrition_repository.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';

void main() {
  late ZunoDatabase db;
  late WorkoutRepository wRepo;
  late SessionRepository sRepo;
  late NutritionRepository nRepo;

  setUp(() {
    db = ZunoDatabase.inMemory();
    wRepo = WorkoutRepository(db: db, userId: 'test-user');
    sRepo = SessionRepository(db: db, userId: 'test-user', workoutRepo: wRepo);
    nRepo = NutritionRepository(
      db: db,
      userId: 'test-user',
      isSupabaseConfigured: false,
    );
  });

  tearDown(() async {
    await db.close();
  });

  test('offline workout logging queues outbox and auto-detects PRs', () async {
    final planId = await wRepo.applySplitTemplate(
      template: <String, Object?>{
        'name': 'Test PPL',
        'split_type': 'ppl_3',
        'days': <Object?>[
          <String, Object?>{
            'name': 'Push',
            'session_type': 'upper',
            'exercises': <Object?>[
              <String, Object?>{
                'slug': 'incline-dumbbell-press',
                'sets': 2,
                'rep_min': 8,
                'rep_max': 12,
                'rest_sec': 180,
              },
            ],
          },
        ],
      },
      chosenWeekdays: const <int>[1],
    );

    final days = await wRepo.getPlanDays(planId);
    expect(days.length, 1);

    final s1Id = await sRepo.startSessionFromPlanDay(days.first);
    final s1Ex = await sRepo.getSessionExercises(s1Id);
    final firstPr = await sRepo.logSet(
      sessionExercise: s1Ex.first,
      weightKg: 30,
      reps: 10,
      displayUnit: 'kg',
    );
    expect(firstPr, isFalse); // No prior baseline yet

    final s2Id = await sRepo.startSessionFromPlanDay(days.first);
    final s2Ex = await sRepo.getSessionExercises(s2Id);
    final secondPr = await sRepo.logSet(
      sessionExercise: s2Ex.first,
      weightKg: 35,
      reps: 10,
      displayUnit: 'kg',
    );
    expect(secondPr, isTrue); // Exceeds previous Epley e1RM

    final finished = await sRepo.finishSession(sessionId: s2Id);
    expect(finished.status, 'completed');
    expect(finished.prCount, 1);
    expect(finished.totalVolumeKg, 350.0);

    final outboxCount = await db.countPendingOutbox();
    expect(outboxCount, greaterThanOrEqualTo(3));
  });

  test('offline nutrition logging calculates daily macros and soft-deletes cleanly', () async {
    await nRepo.createCustomFood(
      name: 'Grilled Chicken Breast',
      kcalPer100g: 165,
      proteinPer100g: 31,
      carbsPer100g: 0,
      fatPer100g: 3.6,
    );
    final foods = await nRepo.searchLocalFoods('chicken');
    expect(foods.length, 1);

    await nRepo.logFoodItem(
      loggedOn: '2026-12-08',
      mealType: 'lunch',
      food: foods.first,
      grams: 200,
    );

    final totals = await nRepo.getDailyTotals('2026-12-08');
    expect(totals.kcal, closeTo(330, 0.2));
    expect(totals.proteinG, closeTo(62, 0.2));

    final lunchItems = totals.itemsByMeal['lunch']!;
    expect(lunchItems.length, 1);

    await nRepo.deleteMealItem(lunchItems.first.id);
    final afterDelete = await nRepo.getDailyTotals('2026-12-08');
    expect(afterDelete.kcal, 0);
  });
}
