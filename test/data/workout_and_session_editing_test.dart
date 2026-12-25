import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_theme.dart';
import 'package:zuno/core/widgets/exercise_3d_assets.dart';
import 'package:zuno/core/widgets/exercise_demo_painters.dart';
import 'package:zuno/core/widgets/exercise_equipment_icon.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/calorie_calculator.dart';
import 'package:zuno/domain/planner_rules.dart';
import 'package:zuno/domain/progression_engine.dart';
import 'package:zuno/domain/recovery_and_checkin.dart';
import 'package:zuno/features/coach/side_coach_sheet.dart';
import 'package:zuno/features/tutorial/uno_tutorial_overlay.dart';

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
      // Verify T-Bar Row Machine uses dedicated plate-loaded machine, NOT cables!
      expect(
        resolveEquipmentGlyph(slug: 'chest-supported-row', equipment: 'machine'),
        EquipmentGlyph.chestSupportedTbar,
      );
      expect(
        resolveExerciseMotion(
          slug: 'chest-supported-row',
          equipment: 'machine',
          primaryMuscle: 'back',
        ),
        ExerciseMotionPattern.chestSupportedTbarMachine,
      );
      expect(
        resolveExerciseMotion(
          slug: 'machine-seated-row',
          equipment: 'machine',
          primaryMuscle: 'back',
        ),
        ExerciseMotionPattern.plateLoadedSeatedRow,
      );
      expect(
        resolveEquipmentGlyph(slug: 'pec-deck', equipment: 'machine'),
        EquipmentGlyph.pecDeckMachine,
      );
      expect(
        resolveExerciseMotion(
          slug: 'hack-squat',
          equipment: 'machine',
          primaryMuscle: 'quads',
        ),
        ExerciseMotionPattern.hackSquatSled,
      );
    });

    test('saveSettings persists full remote payload including onboarding_completed', () async {
      final db = ZunoDatabase.inMemory();
      addTearDown(db.close);
      final repo = WorkoutRepository(db: db, userId: 'sync-user');

      await repo.saveSettings(
        const UserSettingsTableCompanion(
          preferredName: Value('Carl'),
          trainingDaysPerWeek: Value(4),
          trainingWeekdaysJson: Value('[1,2,4,5]'),
          onboardingCompleted: Value(true),
        ),
      );
      final saved = await repo.getSettings();
      expect(saved, isNotNull);
      expect(saved!.onboardingCompleted, isTrue);

      final payload = WorkoutRepository.userSettingsToRemotePayload(saved);
      expect(payload.containsKey('id'), isFalse);
      expect(payload['user_id'], 'sync-user');
      expect(payload['onboarding_completed'], isTrue);
      expect(payload['training_days_per_week'], 4);
      expect(payload['training_weekdays'], <int>[1, 2, 4, 5]);
    });

    test('days-per-week split recommendations provide Upper/Lower and Anterior/Posterior for 4 days', () {
      final fourDay = PlannerRules.recommendedSplitsForDays(4);
      final ids = fourDay.map((s) => s.id).toList();
      expect(ids, containsAll(<String>['upper_lower', 'anterior_posterior']));
      for (final opt in fourDay) {
        expect(opt.reason, isNotEmpty);
        expect(opt.dayPreview, isNotEmpty);
      }
      expect(PlannerRules.recommendedSplitsForDays(5).first.id, 'ppl_ul_5');
      expect(PlannerRules.recommendedSplitsForDays(6).map((s) => s.id), contains('arnold_6'));
    });

    test('Uno free-drag edge snapping and dizzy trigger rules', () {
      const screen = Size(400, 800);
      expect(
        UnoSideCoachOverlay.nearestEdge(center: const Offset(370, 420), screen: screen),
        UnoDockEdge.right,
      );
      expect(
        UnoSideCoachOverlay.nearestEdge(center: const Offset(30, 420), screen: screen),
        UnoDockEdge.left,
      );
      expect(
        UnoSideCoachOverlay.nearestEdge(center: const Offset(200, 80), screen: screen),
        UnoDockEdge.top,
      );
      expect(
        UnoSideCoachOverlay.nearestEdge(center: const Offset(200, 710), screen: screen),
        UnoDockEdge.bottom,
      );
      expect(
        UnoSideCoachOverlay.shouldTriggerDizzy(
          totalDragDistance: 120,
          shakeReversals: 1,
          flingSpeed: 300,
        ),
        isFalse,
      );
      expect(
        UnoSideCoachOverlay.shouldTriggerDizzy(
          totalDragDistance: 200,
          shakeReversals: 5,
          flingSpeed: 400,
        ),
        isTrue,
      );
      expect(
        UnoSideCoachOverlay.shouldTriggerDizzy(
          totalDragDistance: 600,
          shakeReversals: 0,
          flingSpeed: 200,
        ),
        isTrue,
      );
    });

    test('Uno live app tutorial navigates across all 5 tabs, teaches workout flow, and hides Easter eggs', () {
      final routes = UnoTutorialController.steps.map((s) => s.route).toSet();
      expect(
        routes,
        containsAll(<String>['/today', '/plan', '/exercises-tab', '/food', '/progress']),
      );
      expect(
        UnoTutorialController.steps.any((s) => s.showFloatingTimerDemo),
        isTrue,
      );
      expect(
        UnoTutorialController.steps.any(
          (s) => s.visualMode == TutorialVisualMode.startWorkout,
        ),
        isTrue,
      );
      expect(
        UnoTutorialController.steps.any(
          (s) => s.visualMode == TutorialVisualMode.logSets,
        ),
        isTrue,
      );
      for (final step in UnoTutorialController.steps) {
        final combined = '${step.title} ${step.summary} ${step.tip}'.toLowerCase();
        expect(combined.contains('dizzy'), isFalse);
        expect(combined.contains('shake'), isFalse);
        expect(combined.contains('tickle'), isFalse);
      }
    });

    test('SessionRepository.discardSession soft-deletes abandoned workouts cleanly', () async {
      final db = ZunoDatabase.inMemory();
      addTearDown(db.close);
      final wRepo = WorkoutRepository(db: db, userId: 'test-user');
      final sRepo = SessionRepository(
        db: db,
        userId: 'test-user',
        workoutRepo: wRepo,
      );

      final sessionId = await sRepo.startEmptySession(title: 'Abandoned Lift');
      expect(await sRepo.getSession(sessionId), isNotNull);

      await sRepo.discardSession(sessionId);
      final discarded = await sRepo.getSession(sessionId);
      expect(discarded, isNotNull);
      expect(discarded!.status, 'discarded');
      expect(discarded.deletedAt, isNotNull);
      expect(await sRepo.listCompletedSessions(), isEmpty);
    });

    test('all 150 exercises resolve to existing 2-pose Start/Peak renders, icons, and full tips', () {
      expect(
        resolveExerciseIconAsset(
          slug: 'chest-supported-row',
          equipment: 'machine',
          primaryMuscle: 'back',
        ),
        'assets/exercises/chest_supported_tbar_icon.jpg',
      );
      expect(
        resolveExerciseIconAsset(
          slug: 'incline-dumbbell-press',
          equipment: 'dumbbell',
          primaryMuscle: 'chest',
        ),
        'assets/exercises/incline_db_press_icon.jpg',
      );
      final frames = resolveExerciseDemoFrames(
        slug: 'chest-supported-row',
        equipment: 'machine',
        primaryMuscle: 'back',
      );
      expect(frames, hasLength(2));
      expect(frames.first, 'assets/exercises/chest_supported_tbar_start.jpg');
      expect(frames.last, 'assets/exercises/chest_supported_tbar_peak.jpg');

      // Verify all 72 studio assets exist on disk and every scene has Start & Peak form tips.
      for (final sceneKey in kAllExerciseSceneKeys) {
        expect(
          File('assets/exercises/${sceneKey}_start.jpg').existsSync(),
          isTrue,
          reason: 'Missing ${sceneKey}_start.jpg',
        );
        expect(
          File('assets/exercises/${sceneKey}_peak.jpg').existsSync(),
          isTrue,
          reason: 'Missing ${sceneKey}_peak.jpg',
        );
        expect(
          File('assets/exercises/${sceneKey}_icon.jpg').existsSync(),
          isTrue,
          reason: 'Missing ${sceneKey}_icon.jpg',
        );
        final tips = exerciseSceneFormTips(sceneKey);
        expect(tips.startTip, isNotEmpty);
        expect(tips.peakTip, isNotEmpty);
      }

      final raw = File('assets/seed/exercises.json').readAsStringSync();
      final list = (jsonDecode(raw) as List<Object?>).cast<Map<String, Object?>>();
      expect(list.length, greaterThanOrEqualTo(150));
      for (final item in list) {
        final slug = item['slug']! as String;
        final eq = item['equipment']! as String;
        final muscle = item['primary_muscle']! as String;
        final scene = resolveExerciseSceneKey(
          slug: slug,
          equipment: eq,
          primaryMuscle: muscle,
        );
        expect(kAllExerciseSceneKeys, contains(scene));
      }
    });

    test('check-in and progression feedback avoids jargon like adherence or deload', () {
      final lowCons = RecoveryAndCheckinEngine.evaluateWeeklyCheckin(
        const WeeklyCheckinInput(
          goal: TrainingGoal.buildMuscle,
          weeklyWeightsOldestFirst: <double>[70, 70.2],
          adherencePct: 50,
          avgCaloriesKcal: 2600,
          targetCaloriesKcal: 2600,
          sleepScore: 4,
          sorenessScore: 2,
        ),
      );
      expect(lowCons.join(' ').toLowerCase().contains('adherence'), isFalse);

      final flat = <SessionLiftSummary>[
        SessionLiftSummary(
          performedAt: DateTime(2026, 12, 1),
          workingSets: const <LoggedSetSnapshot>[
            LoggedSetSnapshot(weightKg: 80, reps: 8),
          ],
        ),
        SessionLiftSummary(
          performedAt: DateTime(2026, 12, 5),
          workingSets: const <LoggedSetSnapshot>[
            LoggedSetSnapshot(weightKg: 80, reps: 8),
          ],
        ),
        SessionLiftSummary(
          performedAt: DateTime(2026, 12, 9),
          workingSets: const <LoggedSetSnapshot>[
            LoggedSetSnapshot(weightKg: 80, reps: 8),
          ],
        ),
      ];
      final stall = ProgressionEngine.detectPlateau(flat);
      expect(stall, isNotNull);
      expect(stall!.options.join(' ').toLowerCase().contains('deload'), isFalse);
    });

    testWidgets(
      'Uno chatbox clears deleted draft cleanly without prepending previous text on refocus',
      (tester) async {
        final db = ZunoDatabase.inMemory();
        addTearDown(db.close);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [zunoDatabaseProvider.overrideWithValue(db)],
            child: MaterialApp(
              theme: ZunoTheme.dark(),
              home: const Scaffold(body: CoachChatPanel()),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 200));

        final fieldFinder = find.byType(TextField);
        expect(fieldFinder, findsOneWidget);
        final initialKey = tester.widget<TextField>(fieldFinder).key;

        // Type "hi" then delete it via keyboard backspace (without tapping X)
        await tester.tap(fieldFinder);
        await tester.pump();
        await tester.enterText(fieldFinder, 'hi');
        await tester.pump();
        await tester.enterText(fieldFinder, '');
        await tester.pump();

        // Deleting to empty must rotate the TextField key to restart Android IME!
        final resetKey = tester.widget<TextField>(fieldFinder).key;
        expect(resetKey, isNot(equals(initialKey)));

        // Simulate unfocusing & tapping back into the chatbox, then typing new text
        FocusManager.instance.primaryFocus?.unfocus();
        await tester.pump();
        await tester.tap(fieldFinder);
        await tester.pump();
        await tester.enterText(fieldFinder, 'bench press swap');
        await tester.pump();

        final tf = tester.widget<TextField>(fieldFinder);
        expect(tf.controller!.text, 'bench press swap');
        expect(tf.autocorrect, isFalse);
        expect(tf.enableSuggestions, isFalse);
      },
    );
  });
}
