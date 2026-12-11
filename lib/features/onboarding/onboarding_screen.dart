import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/exercise_equipment_icon.dart';
import 'package:zuno/core/widgets/uno_tv_mascot.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/calorie_calculator.dart';
import 'package:zuno/domain/planner_rules.dart';
import 'package:zuno/features/auth/auth_state.dart';
import 'package:zuno/features/tutorial/uno_tutorial_overlay.dart';

/// Friendly, visual 7-step onboarding modeled after top fitness planners:
/// One clear question per screen, interactive 3D Male/Female model picker,
/// visual goal & equipment cards, thumb-friendly sliders, and animated 2D Uno.
final class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

final class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const int _totalSteps = 7;

  int _step = 0;
  final _nameCtrl = TextEditingController();
  final _injuriesCtrl = TextEditingController();

  BiologicalSex _sex = BiologicalSex.male;
  int _age = 24;
  int _heightCm = 172;
  int _weightKg = 70;
  double _experienceYears = 1.0;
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
    _injuriesCtrl.dispose();
    super.dispose();
  }

  CaloriePlan _computePlan() {
    return CalorieCalculator.calculate(
      weightKg: _weightKg.toDouble(),
      heightCm: _heightCm.toDouble(),
      ageYears: _age,
      sex: _sex,
      activity: _activity,
      goal: _goal,
    );
  }

  String _friendlySplitName(String id) => switch (id) {
    'ppl_6' => 'Push / Pull / Legs (6 days)',
    'upper_lower_4' => 'Upper / Lower (4 days)',
    'full_body_3' => 'Full Body (3 days)',
    'arnold_6' => 'Chest-Back / Shoulders-Arms / Legs',
    'bro_split_5' => '5-Day Muscle Focus',
    _ => id.replaceAll('_', ' '),
  };

  Future<void> _saveProgress({bool complete = false}) async {
    final repo = ref.read(workoutRepositoryProvider);
    final plan = _computePlan();
    final sortedDays = _weekdays.toList()..sort();
    final birthYear = DateTime.now().year - _age;

    await repo.saveSettings(
      UserSettingsTableCompanion(
        preferredName: Value(
          _nameCtrl.text.trim().isEmpty ? null : _nameCtrl.text.trim(),
        ),
        birthYear: Value(birthYear),
        sex: Value(_sex.name),
        heightCm: Value(_heightCm.toDouble()),
        experienceYears: Value(_experienceYears),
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
        defaultRestSec: const Value(150),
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
      final today = DateTime.now().toIso8601String().substring(0, 10);
      await repo.logBodyMetric(
        recordedOn: today,
        weightKg: _weightKg.toDouble(),
      );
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
      // Queue Uno's first-use app guide on arrival at Home
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(kUnoTutorialSeenKey) == null) {
        await prefs.setBool(kUnoTutorialSeenKey, false);
      }
      ref.read(authControllerProvider.notifier).markOnboardingCompleted();
    }
  }

  Future<void> _next() async {
    unawaited(HapticFeedback.selectionClick());
    setState(() => _saving = true);
    try {
      if (_step < _totalSteps - 1) {
        await _saveProgress();
        if (mounted) setState(() => _step++);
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
        leading: _step > 0
            ? IconButton(
                icon: Icon(Icons.arrow_back_rounded, color: colors.text),
                onPressed: () => setState(() => _step--),
              )
            : null,
        title: Text(
          'Step ${_step + 1} of $_totalSteps',
          style: ZunoTextStyles.bodyMedium(
            colors.textSecondary,
          ).copyWith(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: <Widget>[
            // Crisp progress bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: ZunoSpacing.s16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: (_step + 1) / _totalSteps,
                  minHeight: 6,
                  backgroundColor: colors.surface2,
                  valueColor: AlwaysStoppedAnimation<Color>(colors.accent),
                ),
              ),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: ListView(
                  key: ValueKey<int>(_step),
                  padding: const EdgeInsets.all(ZunoSpacing.s24),
                  children: <Widget>[
                    if (_step == 0) ..._buildNameStep(colors),
                    if (_step == 1) ..._buildBodyModelStep(colors),
                    if (_step == 2) ..._buildBodyStatsStep(colors),
                    if (_step == 3) ..._buildGoalStep(colors),
                    if (_step == 4) ..._buildExperienceStep(colors),
                    if (_step == 5) ..._buildScheduleAndGearStep(colors),
                    if (_step == 6)
                      ..._buildReadyStep(colors, plan, ranked.first),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                ZunoSpacing.s24,
                ZunoSpacing.s8,
                ZunoSpacing.s24,
                ZunoSpacing.s16,
              ),
              child: ZunoButton(
                label: _step == _totalSteps - 1
                    ? 'Start My Plan'
                    : (_step == 0 && _nameCtrl.text.trim().isEmpty
                          ? 'Continue'
                          : 'Continue'),
                icon: _step == _totalSteps - 1
                    ? Icons.rocket_launch_rounded
                    : Icons.arrow_forward_rounded,
                onPressed: _saving ? null : _next,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _unoBanner(String bubble, UnoPose pose) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        UnoTvMascot(pose: pose, size: 84),
        const SizedBox(width: 4),
        Flexible(
          child: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: UnoSpeechBubble(text: bubble, tailOnBottomRight: false),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildNameStep(ZunoColors colors) {
    return <Widget>[
      _unoBanner("Hey! I'm Uno. Let's set you up!", UnoPose.idle),
      const SizedBox(height: ZunoSpacing.s24),
      Text(
        'What should we call you?',
        style: ZunoTextStyles.headingLarge(colors.text),
      ),
      const SizedBox(height: 6),
      Text(
        'Just a first name or nickname so your Home screen feels personal.',
        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s24),
      TextField(
        controller: _nameCtrl,
        onChanged: (_) => setState(() {}),
        textCapitalization: TextCapitalization.words,
        style: ZunoTextStyles.headingMedium(colors.text),
        decoration: const InputDecoration(
          hintText: 'Your name (optional)',
          prefixIcon: Icon(Icons.person_outline_rounded),
        ),
      ),
    ];
  }

  List<Widget> _buildBodyModelStep(ZunoColors colors) {
    return <Widget>[
      _unoBanner('Pick your 3D body model!', UnoPose.pointing),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'Choose your profile & 3D body',
        style: ZunoTextStyles.headingLarge(colors.text),
      ),
      const SizedBox(height: 6),
      Text(
        'This sets your 3D muscle map and daily calorie estimate. You can change it anytime in Settings.',
        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s24),
      Row(
        children: <Widget>[
          Expanded(
            child: _GenderVisualCard(
              label: 'Male',
              assetPath: 'assets/models/body_male_front.png',
              selected: _sex != BiologicalSex.female,
              onTap: () {
                unawaited(HapticFeedback.selectionClick());
                setState(() => _sex = BiologicalSex.male);
              },
            ),
          ),
          const SizedBox(width: ZunoSpacing.s12),
          Expanded(
            child: _GenderVisualCard(
              label: 'Female',
              assetPath: 'assets/models/body_female_front.png',
              selected: _sex == BiologicalSex.female,
              onTap: () {
                unawaited(HapticFeedback.selectionClick());
                setState(() => _sex = BiologicalSex.female);
              },
            ),
          ),
        ],
      ),
    ];
  }

  List<Widget> _buildBodyStatsStep(ZunoColors colors) {
    return <Widget>[
      _unoBanner('Quick numbers for your goals', UnoPose.idle),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'About your body',
        style: ZunoTextStyles.headingLarge(colors.text),
      ),
      const SizedBox(height: 6),
      Text(
        'Rough numbers are totally fine. Used to estimate your daily calories and protein.',
        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s24),
      _StatSliderCard(
        label: 'Age',
        valueText: '$_age years',
        value: _age.toDouble(),
        min: 15,
        max: 75,
        onChanged: (v) => setState(() => _age = v.round()),
      ),
      const SizedBox(height: ZunoSpacing.s12),
      _StatSliderCard(
        label: 'Height',
        valueText: '$_heightCm cm',
        value: _heightCm.toDouble(),
        min: 140,
        max: 210,
        onChanged: (v) => setState(() => _heightCm = v.round()),
      ),
      const SizedBox(height: ZunoSpacing.s12),
      _StatSliderCard(
        label: 'Weight',
        valueText: '$_weightKg kg',
        value: _weightKg.toDouble(),
        min: 40,
        max: 150,
        onChanged: (v) => setState(() => _weightKg = v.round()),
      ),
    ];
  }

  List<Widget> _buildGoalStep(ZunoColors colors) {
    final goals = <(TrainingGoal, String, String, IconData)>[
      (
        TrainingGoal.buildMuscle,
        'Build Muscle',
        'Add size and muscle definition with a gentle calorie surplus.',
        Icons.fitness_center_rounded,
      ),
      (
        TrainingGoal.loseFat,
        'Lose Fat',
        'Drop body fat steadily while keeping your hard-earned strength.',
        Icons.local_fire_department_rounded,
      ),
      (
        TrainingGoal.strength,
        'Get Stronger',
        'Push heavier numbers on your main compound lifts.',
        Icons.bolt_rounded,
      ),
      (
        TrainingGoal.maintain,
        'Stay Fit & Maintain',
        'Keep your current weight, energy, and steady gym habit.',
        Icons.favorite_rounded,
      ),
    ];

    return <Widget>[
      _unoBanner('What are we aiming for?', UnoPose.pointing),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'What is your main goal?',
        style: ZunoTextStyles.headingLarge(colors.text),
      ),
      const SizedBox(height: ZunoSpacing.s16),
      for (final g in goals) ...<Widget>[
        _RichChoiceCard(
          title: g.$2,
          subtitle: g.$3,
          icon: g.$4,
          selected: _goal == g.$1,
          onTap: () {
            unawaited(HapticFeedback.selectionClick());
            setState(() => _goal = g.$1);
          },
        ),
        const SizedBox(height: ZunoSpacing.s12),
      ],
    ];
  }

  List<Widget> _buildExperienceStep(ZunoColors colors) {
    final levels = <(double, String, String, IconData)>[
      (
        0.5,
        'Just Starting',
        'New to lifting or getting back into a steady routine.',
        Icons.spa_rounded,
      ),
      (
        2.0,
        'Intermediate',
        'Comfortable with gym exercises and ready to level up.',
        Icons.trending_up_rounded,
      ),
      (
        4.5,
        'Experienced',
        'Lifting consistently for years and tracking progress closely.',
        Icons.emoji_events_rounded,
      ),
    ];

    final activities = <(ActivityLevel, String)>[
      (ActivityLevel.sedentary, 'Desk job'),
      (ActivityLevel.light, 'Lightly active'),
      (ActivityLevel.moderate, 'Moderately active'),
      (ActivityLevel.active, 'On my feet all day'),
    ];

    return <Widget>[
      _unoBanner('Tell me your pace!', UnoPose.idle),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'How experienced are you?',
        style: ZunoTextStyles.headingLarge(colors.text),
      ),
      const SizedBox(height: ZunoSpacing.s12),
      for (final lvl in levels) ...<Widget>[
        _RichChoiceCard(
          title: lvl.$2,
          subtitle: lvl.$3,
          icon: lvl.$4,
          selected: (_experienceYears - lvl.$1).abs() < 0.8,
          onTap: () {
            unawaited(HapticFeedback.selectionClick());
            setState(() => _experienceYears = lvl.$1);
          },
        ),
        const SizedBox(height: ZunoSpacing.s8),
      ],
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'How active is your day outside the gym?',
        style: ZunoTextStyles.headingMedium(colors.text),
      ),
      const SizedBox(height: ZunoSpacing.s8),
      Wrap(
        spacing: ZunoSpacing.s8,
        runSpacing: ZunoSpacing.s8,
        children: <Widget>[
          for (final a in activities)
            ZunoPillChip(
              label: a.$2,
              selected: _activity == a.$1,
              onTap: () {
                unawaited(HapticFeedback.selectionClick());
                setState(() => _activity = a.$1);
              },
            ),
        ],
      ),
    ];
  }

  List<Widget> _buildScheduleAndGearStep(ZunoColors colors) {
    const dayLabels = <int, String>{
      1: 'Mon',
      2: 'Tue',
      3: 'Wed',
      4: 'Thu',
      5: 'Fri',
      6: 'Sat',
      7: 'Sun',
    };
    final topSplit = PlannerRules.rankSplitsForDays(_weekdays.length).first;

    return <Widget>[
      _unoBanner('Pick your gym days!', UnoPose.pointing),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'Which days do you train?',
        style: ZunoTextStyles.headingLarge(colors.text),
      ),
      const SizedBox(height: 6),
      Text(
        '${_weekdays.length} days/week -> ${_friendlySplitName(topSplit)}',
        style: ZunoTextStyles.bodyMedium(
          colors.accentText,
        ).copyWith(fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: ZunoSpacing.s12),
      Wrap(
        spacing: ZunoSpacing.s8,
        runSpacing: ZunoSpacing.s8,
        children: <Widget>[
          for (final entry in dayLabels.entries)
            ZunoPillChip(
              label: entry.value,
              selected: _weekdays.contains(entry.key),
              onTap: () {
                unawaited(HapticFeedback.selectionClick());
                setState(() {
                  if (_weekdays.contains(entry.key) && _weekdays.length > 1) {
                    _weekdays.remove(entry.key);
                  } else {
                    _weekdays.add(entry.key);
                  }
                });
              },
            ),
        ],
      ),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'Typical workout time',
        style: ZunoTextStyles.headingMedium(colors.text),
      ),
      const SizedBox(height: ZunoSpacing.s8),
      Wrap(
        spacing: ZunoSpacing.s8,
        children: <Widget>[
          for (final m in const <int>[30, 45, 60, 75])
            ZunoPillChip(
              label: '$m min',
              selected: _sessionMinutes == m,
              onTap: () => setState(() => _sessionMinutes = m),
            ),
        ],
      ),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'Where do you work out?',
        style: ZunoTextStyles.headingMedium(colors.text),
      ),
      const SizedBox(height: ZunoSpacing.s8),
      for (final eq in <(String, String, String, String, String)>[
        (
          'full_gym',
          'Full Commercial Gym',
          'Barbells, dumbbells, cables, and machines',
          'barbell-row',
          'barbell',
        ),
        (
          'limited',
          'Dumbbells & Bench',
          'Home gym or condo gym with basic gear',
          'dumbbell-curl',
          'dumbbell',
        ),
        (
          'home',
          'Bodyweight at Home',
          'Minimal or zero gym equipment',
          'push-up-weighted',
          'bodyweight',
        ),
      ]) ...<Widget>[
        ZunoCard(
          padding: const EdgeInsets.all(ZunoSpacing.s12),
          borderColor: _equipment == eq.$1 ? colors.accent : null,
          elevatedTone: _equipment == eq.$1,
          onTap: () {
            unawaited(HapticFeedback.selectionClick());
            setState(() => _equipment = eq.$1);
          },
          child: Row(
            children: <Widget>[
              ExerciseEquipmentIcon(slug: eq.$4, equipment: eq.$5, size: 42),
              const SizedBox(width: ZunoSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      eq.$2,
                      style: ZunoTextStyles.headingMedium(colors.text),
                    ),
                    Text(
                      eq.$3,
                      style: ZunoTextStyles.bodyMedium(
                        colors.textSecondary,
                      ).copyWith(fontSize: 12.5),
                    ),
                  ],
                ),
              ),
              if (_equipment == eq.$1)
                Icon(Icons.check_circle_rounded, color: colors.accent),
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s8),
      ],
      const SizedBox(height: ZunoSpacing.s8),
      TextField(
        controller: _injuriesCtrl,
        decoration: const InputDecoration(
          labelText: 'Any sore joints or exercises to avoid? (optional)',
        ),
      ),
    ];
  }

  List<Widget> _buildReadyStep(
    ZunoColors colors,
    CaloriePlan plan,
    String topSplit,
  ) {
    final name = _nameCtrl.text.trim();
    return <Widget>[
      Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const UnoTvMascot(pose: UnoPose.happy, size: 112),
            const SizedBox(width: 4),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: UnoSpeechBubble(
                text: name.isEmpty ? 'All set!' : 'Ready, $name!',
                tailOnBottomRight: false,
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'Your starter plan is ready',
        textAlign: TextAlign.center,
        style: ZunoTextStyles.headingLarge(colors.text),
      ),
      const SizedBox(height: 6),
      Text(
        'Everything below is fully editable anytime.',
        textAlign: TextAlign.center,
        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s16),
      ZunoCard(
        elevatedTone: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Recommended Routine',
              style: ZunoTextStyles.bodyMedium(
                colors.textSecondary,
              ).copyWith(fontSize: 12.5),
            ),
            const SizedBox(height: 2),
            Text(
              _friendlySplitName(topSplit),
              style: ZunoTextStyles.headingLarge(colors.text),
            ),
            const SizedBox(height: ZunoSpacing.s16),
            Text(
              'Daily Calorie & Protein Goal',
              style: ZunoTextStyles.bodyMedium(
                colors.textSecondary,
              ).copyWith(fontSize: 12.5),
            ),
            const SizedBox(height: 2),
            Text(
              '${plan.targetKcal} calories / day',
              style: ZunoTextStyles.displayMedium(colors.accentText),
            ),
            const SizedBox(height: 4),
            Text(
              'Protein ${plan.proteinG.round()}g  •  Carbs ${plan.carbsG.round()}g  •  Fat ${plan.fatG.round()}g',
              style: ZunoTextStyles.bodyMedium(
                colors.positive,
              ).copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'Starting weight unit (you can mix kg, lbs & plates freely)',
        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s8),
      Row(
        children: <Widget>[
          for (final entry in <(String, String)>[
            ('kg', 'kg'),
            ('lbs', 'lbs'),
            ('plates', 'Plates'),
          ]) ...<Widget>[
            Expanded(
              child: ZunoButton(
                label: entry.$2,
                compact: true,
                variant: _unit == entry.$1
                    ? ZunoButtonVariant.primary
                    : ZunoButtonVariant.secondary,
                onPressed: () => setState(() => _unit = entry.$1),
              ),
            ),
            if (entry.$1 != 'plates') const SizedBox(width: ZunoSpacing.s8),
          ],
        ],
      ),
    ];
  }
}

final class _GenderVisualCard extends StatelessWidget {
  const _GenderVisualCard({
    required this.label,
    required this.assetPath,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String assetPath;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return ZunoCard(
      padding: const EdgeInsets.all(ZunoSpacing.s12),
      elevatedTone: selected,
      borderColor: selected ? colors.accent : null,
      onTap: onTap,
      child: Column(
        children: <Widget>[
          Align(
            alignment: Alignment.topRight,
            child: Icon(
              selected
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              size: 20,
              color: selected ? colors.accent : colors.textSecondary,
            ),
          ),
          Image.asset(
            assetPath,
            height: 175,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => Icon(
              Icons.accessibility_new_rounded,
              size: 80,
              color: colors.textSecondary,
            ),
          ),
          const SizedBox(height: ZunoSpacing.s8),
          Text(
            label,
            style: ZunoTextStyles.headingMedium(
              selected ? colors.accentText : colors.text,
            ),
          ),
        ],
      ),
    );
  }
}

final class _StatSliderCard extends StatelessWidget {
  const _StatSliderCard({
    required this.label,
    required this.valueText,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  final String label;
  final String valueText;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return ZunoCard(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(label, style: ZunoTextStyles.bodyLarge(colors.text)),
              Text(
                valueText,
                style: ZunoTextStyles.headingLarge(colors.accentText),
              ),
            ],
          ),
          Slider(
            value: value,
            min: min,
            max: max,
            activeColor: colors.accent,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

final class _RichChoiceCard extends StatelessWidget {
  const _RichChoiceCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return ZunoCard(
      padding: const EdgeInsets.all(ZunoSpacing.s12),
      elevatedTone: selected,
      borderColor: selected ? colors.accent : null,
      onTap: onTap,
      child: Row(
        children: <Widget>[
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: selected
                  ? colors.accent.withValues(alpha: 0.16)
                  : colors.surface2,
              borderRadius: ZunoRadius.smBorder,
            ),
            child: Icon(
              icon,
              color: selected ? colors.accent : colors.textSecondary,
              size: 22,
            ),
          ),
          const SizedBox(width: ZunoSpacing.s12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: ZunoTextStyles.headingMedium(colors.text)),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: ZunoTextStyles.bodyMedium(
                    colors.textSecondary,
                  ).copyWith(fontSize: 12.5),
                ),
              ],
            ),
          ),
          if (selected)
            Icon(Icons.check_circle_rounded, color: colors.accent, size: 22),
        ],
      ),
    );
  }
}
