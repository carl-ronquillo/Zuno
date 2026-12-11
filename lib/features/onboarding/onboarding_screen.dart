import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/uno_3d_companion.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/calorie_calculator.dart';
import 'package:zuno/domain/planner_rules.dart';
import 'package:zuno/features/auth/auth_state.dart';

/// Multi-step onboarding survey (first approved login).
/// Shows progress, allows back, and saves directly to Drift as you go.
final class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

final class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  int _step = 0;
  final _nameCtrl = TextEditingController();
  final _birthYearCtrl = TextEditingController(text: '1998');
  final _heightCtrl = TextEditingController(text: '175');
  final _weightCtrl = TextEditingController(text: '75');
  final _expCtrl = TextEditingController(text: '2');
  final _injuriesCtrl = TextEditingController();
  final _restCtrl = TextEditingController(text: '180');

  BiologicalSex _sex = BiologicalSex.male;
  TrainingGoal _goal = TrainingGoal.buildMuscle;
  ActivityLevel _activity = ActivityLevel.moderate;
  String _equipment = 'full_gym';
  String _unit = 'kg';
  int _sessionMinutes = 60;
  final Set<int> _weekdays = <int>{1, 2, 4, 5}; // Mon, Tue, Thu, Fri
  bool _saving = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _birthYearCtrl.dispose();
    _heightCtrl.dispose();
    _weightCtrl.dispose();
    _expCtrl.dispose();
    _injuriesCtrl.dispose();
    _restCtrl.dispose();
    super.dispose();
  }

  CaloriePlan _computePlan() {
    final nowYear = DateTime.now().year;
    final birthYear = int.tryParse(_birthYearCtrl.text) ?? 1998;
    final age = (nowYear - birthYear).clamp(16, 85);
    final weight = double.tryParse(_weightCtrl.text) ?? 75;
    final height = double.tryParse(_heightCtrl.text) ?? 175;
    return CalorieCalculator.calculate(
      weightKg: weight,
      heightCm: height,
      ageYears: age,
      sex: _sex,
      activity: _activity,
      goal: _goal,
    );
  }

  Future<void> _saveProgress({bool complete = false}) async {
    final repo = ref.read(workoutRepositoryProvider);
    final plan = _computePlan();
    final sortedDays = _weekdays.toList()..sort();

    await repo.saveSettings(
      UserSettingsTableCompanion(
        preferredName: Value(
          _nameCtrl.text.trim().isEmpty ? null : _nameCtrl.text.trim(),
        ),
        birthYear: Value(int.tryParse(_birthYearCtrl.text) ?? 1998),
        sex: Value(_sex.name),
        heightCm: Value(double.tryParse(_heightCtrl.text) ?? 175),
        experienceYears: Value(double.tryParse(_expCtrl.text) ?? 2),
        goal: Value(switch (_goal) {
          TrainingGoal.buildMuscle => 'build_muscle',
          TrainingGoal.loseFat => 'lose_fat',
          TrainingGoal.maintain => 'maintain',
          TrainingGoal.strength => 'strength',
        }),
        trainingDaysPerWeek: Value(sortedDays.length.clamp(1, 7)),
        trainingWeekdaysJson: Value(jsonEncode(sortedDays)),
        sessionLengthMin: Value(_sessionMinutes),
        equipmentAccess: Value(_equipment),
        injuriesNotes: Value(_injuriesCtrl.text.trim()),
        unitSystem: Value(_unit),
        defaultRestSec: Value(
          (int.tryParse(_restCtrl.text) ?? 180).clamp(30, 600),
        ),
        activityLevel: Value(switch (_activity) {
          ActivityLevel.sedentary => 'sedentary',
          ActivityLevel.light => 'light',
          ActivityLevel.moderate => 'moderate',
          ActivityLevel.active => 'active',
          ActivityLevel.veryActive => 'very_active',
        }),
        calorieTargetKcal: Value(plan.targetKcal),
        proteinTargetG: Value(plan.proteinG),
        fatTargetG: Value(plan.fatG),
        carbsTargetG: Value(plan.carbsG),
        onboardingCompleted: Value(complete),
      ),
    );

    if (complete) {
      final weight = double.tryParse(_weightCtrl.text);
      if (weight != null && weight > 0) {
        final today = DateTime.now().toIso8601String().substring(0, 10);
        await repo.logBodyMetric(recordedOn: today, weightKg: weight);
      }
      final existingPlan = await repo.getActivePlan();
      if (existingPlan == null) {
        final templates = await repo.loadSplitTemplates();
        final ranked = PlannerRules.rankSplitsForDays(sortedDays.length);
        final topId = ranked.first;
        final chosen = templates.firstWhere(
          (t) => t['id'] == topId,
          orElse: () => templates.first,
        );
        await repo.applySplitTemplate(
          template: chosen,
          chosenWeekdays: sortedDays,
        );
      }
      ref.read(authControllerProvider.notifier).markOnboardingCompleted();
    }
  }

  Future<void> _next() async {
    setState(() => _saving = true);
    try {
      if (_step < 3) {
        await _saveProgress();
        setState(() => _step++);
      } else {
        await _saveProgress(complete: true);
        if (mounted) context.go('/today');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final plan = _computePlan();
    final ranked = PlannerRules.rankSplitsForDays(_weekdays.length);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'Profile Setup (${_step + 1} of 4)',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
        leading: _step > 0
            ? IconButton(
                icon: Icon(Icons.arrow_back_rounded, color: colors.text),
                onPressed: () => setState(() => _step--),
              )
            : null,
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: ZunoSpacing.s16),
            child: DotProgressRow(progress: (_step + 1) / 4, dotCount: 12),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(ZunoSpacing.s16),
              children: <Widget>[
                if (_step == 0) ..._buildBodyStep(colors),
                if (_step == 1) ..._buildGoalStep(colors),
                if (_step == 2) ..._buildScheduleStep(colors),
                if (_step == 3)
                  ..._buildSummaryStep(colors, plan, ranked.first),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(ZunoSpacing.s16),
            child: ZunoButton(
              label: _step == 3 ? 'Save & Start Training' : 'Continue',
              onPressed: _saving ? null : _next,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildBodyStep(ZunoColors colors) {
    return <Widget>[
      Row(
        children: <Widget>[
          const Uno3dCompanion(pose: Uno3dPose.idle, size: 68),
          const SizedBox(width: ZunoSpacing.s12),
          Expanded(
            child: Text(
              "Let's personalize your workouts, calorie goals, and 3D body model.",
              style: ZunoTextStyles.bodyMedium(colors.text),
            ),
          ),
        ],
      ),
      const SizedBox(height: ZunoSpacing.s16),
      TextField(
        controller: _nameCtrl,
        decoration: const InputDecoration(labelText: 'PREFERRED NAME'),
      ),
      const SizedBox(height: ZunoSpacing.s12),
      Row(
        children: <Widget>[
          Expanded(
            child: TextField(
              controller: _birthYearCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'BIRTH YEAR'),
            ),
          ),
          const SizedBox(width: ZunoSpacing.s12),
          Expanded(
            child: TextField(
              controller: _expCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'YEARS LIFTING'),
            ),
          ),
        ],
      ),
      const SizedBox(height: ZunoSpacing.s12),
      Row(
        children: <Widget>[
          Expanded(
            child: TextField(
              controller: _heightCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'HEIGHT (CM)'),
            ),
          ),
          const SizedBox(width: ZunoSpacing.s12),
          Expanded(
            child: TextField(
              controller: _weightCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'WEIGHT (KG)'),
            ),
          ),
        ],
      ),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'Gender (sets your 3D body model & calorie estimate)',
        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s8),
      Row(
        children: <Widget>[
          for (final s in BiologicalSex.values) ...<Widget>[
            Expanded(
              child: ZunoButton(
                label: s.name.toUpperCase(),
                variant: _sex == s
                    ? ZunoButtonVariant.primary
                    : ZunoButtonVariant.secondary,
                onPressed: () => setState(() => _sex = s),
              ),
            ),
            if (s != BiologicalSex.values.last)
              const SizedBox(width: ZunoSpacing.s8),
          ],
        ],
      ),
    ];
  }

  List<Widget> _buildGoalStep(ZunoColors colors) {
    return <Widget>[
      Text(
        'PRIMARY GOAL',
        style: ZunoTextStyles.labelMono(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s8),
      for (final g in <(TrainingGoal, String)>[
        (TrainingGoal.buildMuscle, 'BUILD MUSCLE (+250 KCAL)'),
        (TrainingGoal.loseFat, 'LOSE FAT (-400 KCAL)'),
        (TrainingGoal.maintain, 'MAINTAIN WEIGHT'),
        (TrainingGoal.strength, 'STRENGTH (+150 KCAL)'),
      ]) ...<Widget>[
        ZunoButton(
          label: g.$2,
          variant: _goal == g.$1
              ? ZunoButtonVariant.primary
              : ZunoButtonVariant.secondary,
          onPressed: () => setState(() => _goal = g.$1),
        ),
        const SizedBox(height: ZunoSpacing.s8),
      ],
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'ACTIVITY OUTSIDE GYM',
        style: ZunoTextStyles.labelMono(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s8),
      Wrap(
        spacing: ZunoSpacing.s8,
        runSpacing: ZunoSpacing.s8,
        children: <Widget>[
          for (final a in ActivityLevel.values)
            ZunoButton(
              label: a.name.toUpperCase(),
              fullWidth: false,
              variant: _activity == a
                  ? ZunoButtonVariant.primary
                  : ZunoButtonVariant.secondary,
              onPressed: () => setState(() => _activity = a),
            ),
        ],
      ),
    ];
  }

  List<Widget> _buildScheduleStep(ZunoColors colors) {
    const dayLabels = <int, String>{
      1: 'M',
      2: 'T',
      3: 'W',
      4: 'TH',
      5: 'F',
      6: 'SA',
      7: 'SU',
    };
    return <Widget>[
      Text(
        'TRAINING WEEKDAYS (${_weekdays.length} DAYS/WK)',
        style: ZunoTextStyles.labelMono(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s8),
      Wrap(
        spacing: ZunoSpacing.s8,
        runSpacing: ZunoSpacing.s8,
        children: <Widget>[
          for (final entry in dayLabels.entries)
            ZunoButton(
              label: entry.value,
              fullWidth: false,
              variant: _weekdays.contains(entry.key)
                  ? ZunoButtonVariant.primary
                  : ZunoButtonVariant.secondary,
              onPressed: () => setState(() {
                if (_weekdays.contains(entry.key) && _weekdays.length > 1) {
                  _weekdays.remove(entry.key);
                } else {
                  _weekdays.add(entry.key);
                }
              }),
            ),
        ],
      ),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'EQUIPMENT ACCESS',
        style: ZunoTextStyles.labelMono(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s8),
      Row(
        children: <Widget>[
          for (final eq in <(String, String)>[
            ('full_gym', 'FULL GYM'),
            ('limited', 'LIMITED'),
            ('home', 'HOME'),
          ]) ...<Widget>[
            Expanded(
              child: ZunoButton(
                label: eq.$2,
                variant: _equipment == eq.$1
                    ? ZunoButtonVariant.primary
                    : ZunoButtonVariant.secondary,
                onPressed: () => setState(() => _equipment = eq.$1),
              ),
            ),
            if (eq.$1 != 'home') const SizedBox(width: ZunoSpacing.s8),
          ],
        ],
      ),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'SESSION LENGTH: $_sessionMinutes MIN',
        style: ZunoTextStyles.labelMono(colors.textSecondary),
      ),
      Slider(
        value: _sessionMinutes.toDouble(),
        min: 30,
        max: 120,
        divisions: 9,
        activeColor: colors.accent,
        onChanged: (v) => setState(() => _sessionMinutes = v.round()),
      ),
      const SizedBox(height: ZunoSpacing.s8),
      TextField(
        controller: _injuriesCtrl,
        decoration: const InputDecoration(
          labelText: 'INJURIES OR MOVEMENTS TO AVOID (OPTIONAL)',
        ),
      ),
    ];
  }

  List<Widget> _buildSummaryStep(
    ZunoColors colors,
    CaloriePlan plan,
    String topSplit,
  ) {
    return <Widget>[
      Text(
        'UNITS & DEFAULT REST',
        style: ZunoTextStyles.labelMono(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s8),
      Row(
        children: <Widget>[
          for (final u in <String>['kg', 'lbs', 'plates']) ...<Widget>[
            Expanded(
              child: ZunoButton(
                label: u.toUpperCase(),
                variant: _unit == u
                    ? ZunoButtonVariant.primary
                    : ZunoButtonVariant.secondary,
                onPressed: () => setState(() => _unit = u),
              ),
            ),
            if (u != 'plates') const SizedBox(width: ZunoSpacing.s8),
          ],
        ],
      ),
      const SizedBox(height: ZunoSpacing.s12),
      TextField(
        controller: _restCtrl,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(labelText: 'DEFAULT REST (SECONDS)'),
      ),
      const SizedBox(height: ZunoSpacing.s16),
      ZunoCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'DAILY TARGET ESTIMATE',
              style: ZunoTextStyles.labelMono(colors.textSecondary),
            ),
            const SizedBox(height: ZunoSpacing.s8),
            Text(
              '${plan.targetKcal} KCAL',
              style: ZunoTextStyles.displayLarge(colors.text),
            ),
            const SizedBox(height: ZunoSpacing.s4),
            Text(
              'BMR ${plan.bmr} x ${plan.activityFactor} = TDEE ${plan.tdee}',
              style: ZunoTextStyles.labelMono(colors.textSecondary),
            ),
            const SizedBox(height: ZunoSpacing.s12),
            Text(
              'P ${plan.proteinG.round()}g  /  C ${plan.carbsG.round()}g  /  F ${plan.fatG.round()}g',
              style: ZunoTextStyles.headingMedium(colors.accent),
            ),
            const SizedBox(height: ZunoSpacing.s8),
            Text(
              'Best fit split for ${_weekdays.length} days: ${topSplit.replaceAll('_', ' ').toUpperCase()}. Editable anytime.',
              style: ZunoTextStyles.bodyMedium(colors.textSecondary),
            ),
          ],
        ),
      ),
    ];
  }
}
