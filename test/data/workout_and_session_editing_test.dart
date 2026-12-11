import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuno/core/widgets/exercise_demo_painters.dart';
import 'package:zuno/core/widgets/exercise_equipment_icon.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/features/coach/side_coach_sheet.dart';

void main() {
  group('Editable plans, live sets, 3D gender default, and Coach Uno overlay', () {
    test('updatePlanExercise edits sets, rep range, and rest seconds', () async {
      final db = ZunoDatabase.inMemory();
      addTearDown(db.close);
      final repo = WorkoutRepository(db: db, userId: 'test-user');

      final planId = await db
          .into(db.plansTable)
          .insert(
            PlansTableCompanion.insert(
              id: 'plan-1',
              userId: 'test-user',
              name: 'Custom Plan',
              splitType: 'custom',
              daysPerWeek: const Value(3),
              isActive: const Value(true),
            ),
          );
      expect(planId, greaterThan(0));

      final dayId = await repo.createPlanDay(
        planId: 'plan-1',
        name: 'Push Day',
      );
      await repo.addExerciseToPlanDay(
        planDayId: dayId,
        exerciseSlug: 'flat-barbell-bench-press',
        targetSets: 3,
        repMin: 6,
        repMax: 8,
      );

      final initial = await repo.getPlanExercises(dayId);
      expect(initial, hasLength(1));
      expect(initial.first.targetSets, 3);

      await repo.updatePlanExercise(
        planExerciseId: initial.first.id,
        targetSets: 5,
        repMin: 8,
        repMax: 12,
        restSec: 120,
      );

      final updated = await repo.getPlanExercises(dayId);
      expect(updated.first.targetSets, 5);
      expect(updated.first.targetRepMin, 8);
      expect(updated.first.targetRepMax, 12);
      expect(updated.first.restSec, 120);
    });

    test('SessionRepository.updateSet edits logged weight and reps', () async {
      final db = ZunoDatabase.inMemory();
      addTearDown(db.close);
      final wRepo = WorkoutRepository(db: db, userId: 'test-user');
      final sRepo = SessionRepository(
        db: db,
        userId: 'test-user',
        workoutRepo: wRepo,
      );

      final sessionId = await sRepo.startEmptySession(title: 'Quick Lift');
      await db.into(db.exercisesTable).insert(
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
      final ex = await (db.select(db.exercisesTable)
            ..where((t) => t.slug.equals('flat-barbell-bench-press')))
          .getSingle();

      final sExId = await sRepo.addExerciseToSession(
        sessionId: sessionId,
        exercise: ex,
      );
      final sessionEx = (await sRepo.getSessionExercises(sessionId)).firstWhere(
        (e) => e.id == sExId,
      );

      await sRepo.logSet(
        sessionExercise: sessionEx,
        weightKg: 60,
        reps: 8,
        displayUnit: 'kg',
      );
      final logged = await sRepo.getSetsForExercise(sExId);
      expect(logged, hasLength(1));
      expect(logged.first.weightKg, 60);
      expect(logged.first.reps, 8);

      await sRepo.updateSet(
        setId: logged.first.id,
        weightKg: 65,
        reps: 10,
        displayUnit: 'kg',
        isWarmup: true,
      );
      final edited = await sRepo.getSetsForExercise(sExId);
      expect(edited.first.weightKg, 65);
      expect(edited.first.reps, 10);
      expect(edited.first.isWarmup, isTrue);
    });

    test('bodyModelGenderProvider defaults to male and switches to female', () async {
      final db = ZunoDatabase.inMemory();
      addTearDown(db.close);
      final container = ProviderContainer(
        overrides: [zunoDatabaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);

      // Default before settings exist -> male
      expect(container.read(bodyModelGenderProvider), 'male');

      // Watch stream and update to female
      final sub = container.listen(bodyModelGenderProvider, (_, _) {});
      addTearDown(sub.close);

      final repo = container.read(workoutRepositoryProvider);
      await repo.saveSettings(
        const UserSettingsTableCompanion(sex: Value('female')),
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(container.read(bodyModelGenderProvider), 'female');

      // Setting 'other' falls back to male default
      await repo.saveSettings(
        const UserSettingsTableCompanion(sex: Value('other')),
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(container.read(bodyModelGenderProvider), 'male');
    });

    test('UnoSideCoachOverlay shows mid-workout and hides on auth/admin', () {
      expect(UnoSideCoachOverlay.shouldShowForRoute('/'), isFalse);
      expect(UnoSideCoachOverlay.shouldShowForRoute('/login'), isFalse);
      expect(UnoSideCoachOverlay.shouldShowForRoute('/onboarding'), isFalse);
      expect(
        UnoSideCoachOverlay.shouldShowForRoute('/admin/dashboard'),
        isFalse,
      );
      expect(UnoSideCoachOverlay.shouldShowForRoute('/today'), isTrue);
      expect(UnoSideCoachOverlay.shouldShowForRoute('/plan'), isTrue);
      expect(
        UnoSideCoachOverlay.shouldShowForRoute('/workout/abc/exercise/xyz'),
        isTrue,
      );
      expect(UnoSideCoachOverlay.shouldShowForRoute('/food'), isTrue);
    });

    test('equipment icons and motion patterns accurately match exercises', () {
      expect(
        resolveEquipmentGlyph(slug: 'meadows-row', equipment: 'barbell'),
        EquipmentGlyph.tbarLandmine,
      );
      expect(
        resolveEquipmentGlyph(slug: 'lat-pulldown-wide', equipment: 'cable'),
        EquipmentGlyph.cablePulley,
      );
      expect(
        resolveEquipmentGlyph(
          slug: 'flat-barbell-bench-press',
          equipment: 'barbell',
        ),
        EquipmentGlyph.benchPress,
      );
      expect(
        resolveEquipmentGlyph(slug: 'ez-bar-curl', equipment: 'barbell'),
        EquipmentGlyph.ezBar,
      );
      expect(
        resolveExerciseMotion(
          slug: 'meadows-row',
          equipment: 'barbell',
          primaryMuscle: 'back',
        ),
        ExerciseMotionPattern.tbarLandmineRow,
      );
      expect(
        resolveExerciseMotion(
          slug: 'seated-cable-row',
          equipment: 'cable',
          primaryMuscle: 'back',
        ),
        ExerciseMotionPattern.seatedCableRow,
      );
      expect(
        resolveExerciseMotion(
          slug: 'incline-dumbbell-press',
          equipment: 'dumbbell',
          primaryMuscle: 'chest',
        ),
        ExerciseMotionPattern.benchPressIncline,
      );
      expect(biomechanicalProgress(0.0), closeTo(1.0, 0.01));
      expect(biomechanicalProgress(0.5), closeTo(0.0, 0.01));
      expect(biomechanicalProgress(0.95), closeTo(1.0, 0.01));
    });
  });
}
