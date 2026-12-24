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

/// Fast, intermediate-first 6-step survey:
/// 1. Name
/// 2. 3D Body Model + Body Stats
/// 3. Main Goal + Daily Activity
/// 4. Gym Days Per Week + Preferred Weekdays & Workout Length
/// 5. Curated Split Choices (with clear reasons) + Gym Equipment
/// 6. Ready Summary + Unit Preference
final class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

final class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const int _totalSteps = 6;
  static const double _defaultIntermediateYears = 2.0;

  int _step = 0;
  final _nameCtrl = TextEditingController();
  final _injuriesCtrl = TextEditingController();

  BiologicalSex _sex = BiologicalSex.male;
  int _age = 24;
  int _heightCm = 172;
  int _weightKg = 70;
  TrainingGoal _goal = TrainingGoal.buildMuscle;
  ActivityLevel _activity = ActivityLevel.moderate;
  int _daysPerWeek = 4;
  Set<int> _weekdays = <int>{1, 2, 4, 5};
  String _selectedSplitId = 'upper_lower';
  bool _showAllSplits = false;
  String _equipment = 'full_gym';
  String _unit = 'kg';
  int _sessionMinutes = 60;
  bool _customTimeOpen = false;
  bool _alreadyOnboarded = false;
  bool _saving = false;

  static const List<(int, String)> _presetDurations = <(int, String)>[
    (30, '30 min'),
    (60, '1 hr'),
    (90, '1 hr 30 min'),
    (120, '2 hrs or more'),
  ];

  @override
  void initState() {
    super.initState();
    unawaited(_loadExistingProfile());
  }

  Future<void> _loadExistingProfile() async {
    final repo = ref.read(workoutRepositoryProvider);
    final existing = await repo.getSettings();
    final metrics = await repo.listBodyMetrics();
    if (!mounted || existing == null) return;

    final savedMin = existing.sessionLengthMin ?? 60;
    final isPreset = _presetDurations.any((e) => e.$1 == savedMin);
    List<int> parsedWeekdays = const <int>[];
    try {
      final raw = jsonDecode(existing.trainingWeekdaysJson);
      if (raw is List<Object?>) {
        parsedWeekdays = raw.whereType<num>().map((n) => n.toInt()).toList();
      }
    } catch (_) {}

    setState(() {
      _alreadyOnboarded = existing.onboardingCompleted;
      if (existing.preferredName != null &&
          existing.preferredName!.trim().isNotEmpty) {
        _nameCtrl.text = existing.preferredName!.trim();
      }
      _injuriesCtrl.text = existing.injuriesNotes;
      _sex = existing.sex == 'female'
          ? BiologicalSex.female
          : BiologicalSex.male;
      if (existing.birthYear != null) {
        _age = (DateTime.now().year - existing.birthYear!).clamp(14, 80);
      }
      if (existing.heightCm != null) {
        _heightCm = existing.heightCm!.round().clamp(135, 220);
      }
      if (metrics.isNotEmpty && metrics.last.weightKg != null) {
        _weightKg = metrics.last.weightKg!.round().clamp(35, 200);
      }
      _goal = switch (existing.goal) {
        'lose_fat' => TrainingGoal.loseFat,
        'maintain' => TrainingGoal.maintain,
        'strength' => TrainingGoal.strength,
        _ => TrainingGoal.buildMuscle,
      };
      _activity = switch (existing.activityLevel) {
        'sedentary' => ActivityLevel.sedentary,
        'light' => ActivityLevel.light,
        'active' => ActivityLevel.active,
        'very_active' => ActivityLevel.veryActive,
        _ => ActivityLevel.moderate,
      };
      _daysPerWeek = (existing.trainingDaysPerWeek ?? 4).clamp(2, 6);
      if (parsedWeekdays.isNotEmpty) {
        _weekdays = parsedWeekdays.toSet();
      }
      final recs = PlannerRules.recommendedSplitsForDays(_daysPerWeek);
      if (!recs.any((r) => r.id == _selectedSplitId)) {
        _selectedSplitId = recs.first.id;
      }
      _equipment = existing.equipmentAccess ?? 'full_gym';
      _unit = existing.unitSystem;
      _sessionMinutes = savedMin.clamp(15, 240);
      _customTimeOpen = !isPreset;
    });
  }

  static String formatDurationLabel(int minutes) {
    if (minutes < 60) return '$minutes min';
    final hrs = minutes ~/ 60;
    final rem = minutes % 60;
    final hrWord = hrs == 1 ? 'hr' : 'hrs';
    if (rem == 0) return '$hrs $hrWord';
    return '$hrs $hrWord $rem min';
  }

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

  void _selectDaysPerWeek(int days) {
    unawaited(HapticFeedback.selectionClick());
    final recs = PlannerRules.recommendedSplitsForDays(days);
    setState(() {
      _daysPerWeek = days;
      _weekdays = PlannerRules.defaultWeekdaysForCount(days);
      if (!recs.any((r) => r.id == _selectedSplitId)) {
        _selectedSplitId = recs.first.id;
      }
      _showAllSplits = false;
    });
  }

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
        experienceYears: const Value(_defaultIntermediateYears),
        goal: Value(switch (_goal) {
          TrainingGoal.buildMuscle => 'build_muscle',
          TrainingGoal.loseFat => 'lose_fat',
          TrainingGoal.maintain => 'maintain',
          TrainingGoal.strength => 'strength',
        }),
        trainingDaysPerWeek: Value(_daysPerWeek.clamp(1, 7)),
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
        onboardingCompleted: Value(complete || _alreadyOnboarded),
      ),
    );

    if (complete) {
      final today = DateTime.now().toIso8601String().substring(0, 10);
      await repo.logBodyMetric(
        recordedOn: today,
        weightKg: _weightKg.toDouble(),
      );
      final templates = await repo.loadSplitTemplates();
      final chosen = templates.firstWhere(
        (t) => t['id'] == _selectedSplitId,
        orElse: () => templates.firstWhere(
          (t) => t['id'] == PlannerRules.rankSplitsForDays(_daysPerWeek).first,
          orElse: () => templates.first,
        ),
      );
      await repo.applySplitTemplate(
        template: chosen,
        chosenWeekdays: sortedDays,
      );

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
    final splitInfo = PlannerRules.splitInfoById(_selectedSplitId);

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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: ZunoSpacing.s16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOutCubic,
                  tween: Tween<double>(end: (_step + 1) / _totalSteps),
                  builder: (context, progress, _) {
                    return LinearProgressIndicator(
                      value: progress,
                      minHeight: 6,
                      backgroundColor: colors.surface2,
                      valueColor: AlwaysStoppedAnimation<Color>(colors.accent),
                    );
                  },
                ),
              ),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                child: ListView(
                  key: ValueKey<int>(_step),
                  padding: const EdgeInsets.all(ZunoSpacing.s24),
                  children: <Widget>[
                    if (_step == 0) ..._buildNameStep(colors),
                    if (_step == 1) ..._buildBodyModelAndStatsStep(colors),
                    if (_step == 2) ..._buildGoalAndActivityStep(colors),
                    if (_step == 3) ..._buildDaysPerWeekStep(colors),
                    if (_step == 4) ..._buildSplitAndGearStep(colors),
                    if (_step == 5) ..._buildReadyStep(colors, plan, splitInfo),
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
                    : 'Continue',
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
        UnoTvMascot(pose: pose, size: 80),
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
      _unoBanner("Hey! I'm Uno. Let's build your plan!", UnoPose.idle),
      const SizedBox(height: ZunoSpacing.s24),
      Text(
        'What should we call you?',
        style: ZunoTextStyles.headingLarge(colors.text),
      ),
      const SizedBox(height: 6),
      Text(
        'Just your first name or nickname so your Home screen feels personal.',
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

  List<Widget> _buildBodyModelAndStatsStep(ZunoColors colors) {
    return <Widget>[
      _unoBanner('Pick your 3D model and quick stats!', UnoPose.pointing),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'Your 3D body model',
        style: ZunoTextStyles.headingLarge(colors.text),
      ),
      const SizedBox(height: 4),
      Text(
        'Sets your 3D muscle map and daily calorie targets. You can switch anytime.',
        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s16),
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
      const SizedBox(height: ZunoSpacing.s16),
      _StatSliderCard(
        label: 'Age',
        valueText: '$_age yrs',
        value: _age.toDouble(),
        min: 15,
        max: 75,
        onChanged: (v) => setState(() => _age = v.round()),
      ),
      const SizedBox(height: ZunoSpacing.s8),
      _StatSliderCard(
        label: 'Height',
        valueText: '$_heightCm cm',
        value: _heightCm.toDouble(),
        min: 140,
        max: 210,
        onChanged: (v) => setState(() => _heightCm = v.round()),
      ),
      const SizedBox(height: ZunoSpacing.s8),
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

  List<Widget> _buildGoalAndActivityStep(ZunoColors colors) {
    final goals = <(TrainingGoal, String, String, IconData)>[
      (
        TrainingGoal.buildMuscle,
        'Build Muscle',
        'Add size and muscle definition with a steady calorie surplus.',
        Icons.fitness_center_rounded,
      ),
      (
        TrainingGoal.loseFat,
        'Lose Fat',
        'Drop body fat steadily while keeping your strength.',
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

    final activities = <(ActivityLevel, String)>[
      (ActivityLevel.sedentary, 'Desk job'),
      (ActivityLevel.light, 'Lightly active'),
      (ActivityLevel.moderate, 'Moderately active'),
      (ActivityLevel.active, 'On my feet all day'),
    ];

    return <Widget>[
      _unoBanner('What are we training for?', UnoPose.pointing),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'Your main goal',
        style: ZunoTextStyles.headingLarge(colors.text),
      ),
      const SizedBox(height: ZunoSpacing.s12),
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

  List<Widget> _buildDaysPerWeekStep(ZunoColors colors) {
    const dayLabels = <int, String>{
      1: 'Mon',
      2: 'Tue',
      3: 'Wed',
      4: 'Thu',
      5: 'Fri',
      6: 'Sat',
      7: 'Sun',
    };
    const dayDescriptions = <int, String>{
      2: 'Busy schedule, 2 solid full-body workouts',
      3: 'Great recovery with 3 focused sessions',
      4: 'Sweet spot for Upper/Lower or Anterior/Posterior',
      5: 'High focus with PPL + Upper/Lower or Body Parts',
      6: 'High volume 6-day PPL or Arnold rotation',
    };

    return <Widget>[
      _unoBanner('How often do you hit the gym?', UnoPose.idle),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'Days per week you plan to train',
        style: ZunoTextStyles.headingLarge(colors.text),
      ),
      const SizedBox(height: 6),
      Text(
        'Next, I will match the best common workout splits for your schedule.',
        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s16),
      Row(
        children: <Widget>[
          for (final d in const <int>[2, 3, 4, 5, 6]) ...<Widget>[
            Expanded(
              child: _DayCountCard(
                days: d,
                selected: _daysPerWeek == d,
                onTap: () => _selectDaysPerWeek(d),
              ),
            ),
            if (d != 6) const SizedBox(width: ZunoSpacing.s8),
          ],
        ],
      ),
      const SizedBox(height: ZunoSpacing.s12),
      ZunoCard(
        padding: const EdgeInsets.all(ZunoSpacing.s12),
        elevatedTone: true,
        child: Row(
          children: <Widget>[
            Icon(Icons.auto_awesome_rounded, color: colors.accent, size: 20),
            const SizedBox(width: ZunoSpacing.s8),
            Expanded(
              child: Text(
                dayDescriptions[_daysPerWeek] ?? '',
                style: ZunoTextStyles.bodyMedium(colors.text),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'Your usual gym days',
        style: ZunoTextStyles.headingMedium(colors.text),
      ),
      const SizedBox(height: 4),
      Text(
        'Tap to adjust which days of the week you prefer.',
        style: ZunoTextStyles.bodyMedium(
          colors.textSecondary,
        ).copyWith(fontSize: 12.5),
      ),
      const SizedBox(height: ZunoSpacing.s8),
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
      const SizedBox(height: 4),
      Text(
        'Pick how long you usually spend at the gym, or set your own custom time.',
        style: ZunoTextStyles.bodyMedium(
          colors.textSecondary,
        ).copyWith(fontSize: 12.5),
      ),
      const SizedBox(height: ZunoSpacing.s8),
      Wrap(
        spacing: ZunoSpacing.s8,
        runSpacing: ZunoSpacing.s8,
        children: <Widget>[
          for (final entry in _presetDurations)
            ZunoPillChip(
              label: entry.$2,
              selected: !_customTimeOpen && _sessionMinutes == entry.$1,
              onTap: () {
                unawaited(HapticFeedback.selectionClick());
                setState(() {
                  _sessionMinutes = entry.$1;
                  _customTimeOpen = false;
                });
              },
            ),
          ZunoPillChip(
            label: _customTimeOpen
                ? 'Custom (${formatDurationLabel(_sessionMinutes)})'
                : 'Custom',
            icon: Icons.tune_rounded,
            selected: _customTimeOpen,
            onTap: () {
              unawaited(HapticFeedback.selectionClick());
              setState(() => _customTimeOpen = true);
            },
          ),
        ],
      ),
      AnimatedSize(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        child: _customTimeOpen
            ? Padding(
                padding: const EdgeInsets.only(top: ZunoSpacing.s12),
                child: ZunoCard(
                  padding: const EdgeInsets.all(ZunoSpacing.s12),
                  elevatedTone: true,
                  borderColor: colors.accent.withValues(alpha: 0.55),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            'Custom Workout Length',
                            style: ZunoTextStyles.bodyMedium(
                              colors.textSecondary,
                            ).copyWith(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            formatDurationLabel(_sessionMinutes),
                            style: ZunoTextStyles.headingMedium(
                              colors.accentText,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: <Widget>[
                          _TimeStepBtn(
                            label: '-15m',
                            onTap: () {
                              unawaited(HapticFeedback.selectionClick());
                              setState(() {
                                _sessionMinutes = (_sessionMinutes - 15).clamp(
                                  15,
                                  240,
                                );
                              });
                            },
                          ),
                          Expanded(
                            child: Slider(
                              value: _sessionMinutes.toDouble().clamp(15, 240),
                              min: 15,
                              max: 240,
                              divisions: 45,
                              activeColor: colors.accent,
                              onChanged: (v) => setState(
                                () => _sessionMinutes = (v / 5).round() * 5,
                              ),
                            ),
                          ),
                          _TimeStepBtn(
                            label: '+15m',
                            onTap: () {
                              unawaited(HapticFeedback.selectionClick());
                              setState(() {
                                _sessionMinutes = (_sessionMinutes + 15).clamp(
                                  15,
                                  240,
                                );
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            : const SizedBox.shrink(),
      ),
    ];
  }

  List<Widget> _buildSplitAndGearStep(ZunoColors colors) {
    final recommended = PlannerRules.recommendedSplitsForDays(_daysPerWeek);
    final options = _showAllSplits
        ? PlannerRules.allSplitOptions
        : recommended;

    return <Widget>[
      _unoBanner(
        'Here are the best $_daysPerWeek-day splits. Pick your favorite!',
        UnoPose.pointing,
      ),
      const SizedBox(height: ZunoSpacing.s16),
      Text(
        'Choose your workout split',
        style: ZunoTextStyles.headingLarge(colors.text),
      ),
      const SizedBox(height: 6),
      Text(
        'Each split is built for intermediate lifters. The final call is always yours.',
        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s12),
      for (final split in options) ...<Widget>[
        _SplitChoiceCard(
          info: split,
          selected: _selectedSplitId == split.id,
          onTap: () {
            unawaited(HapticFeedback.selectionClick());
            setState(() => _selectedSplitId = split.id);
          },
        ),
        const SizedBox(height: ZunoSpacing.s12),
      ],
      Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          onPressed: () => setState(() => _showAllSplits = !_showAllSplits),
          icon: Icon(
            _showAllSplits
                ? Icons.expand_less_rounded
                : Icons.grid_view_rounded,
            size: 18,
            color: colors.accentText,
          ),
          label: Text(
            _showAllSplits
                ? 'Show only top $_daysPerWeek-day picks'
                : 'See all workout splits',
            style: ZunoTextStyles.bodyMedium(
              colors.accentText,
            ).copyWith(fontWeight: FontWeight.w700),
          ),
        ),
      ),
      const SizedBox(height: ZunoSpacing.s12),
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
          labelText: 'Any sore joints or lifts to avoid? (optional)',
        ),
      ),
    ];
  }

  List<Widget> _buildReadyStep(
    ZunoColors colors,
    CaloriePlan plan,
    SplitOptionInfo splitInfo,
  ) {
    final name = _nameCtrl.text.trim();
    return <Widget>[
      Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const UnoTvMascot(pose: UnoPose.happy, size: 110),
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
        'Your workout plan is ready',
        textAlign: TextAlign.center,
        style: ZunoTextStyles.headingLarge(colors.text),
      ),
      const SizedBox(height: 6),
      Text(
        'You can edit sets, reps, exercises, or switch splits anytime.',
        textAlign: TextAlign.center,
        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
      ),
      const SizedBox(height: ZunoSpacing.s16),
      ZunoCard(
        elevatedTone: true,
        borderColor: colors.accent.withValues(alpha: 0.45),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Selected Split',
              style: ZunoTextStyles.bodyMedium(
                colors.textSecondary,
              ).copyWith(fontSize: 12.5),
            ),
            const SizedBox(height: 2),
            Text(
              '${splitInfo.title}  •  ${formatDurationLabel(_sessionMinutes)}',
              style: ZunoTextStyles.headingLarge(colors.text),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: <Widget>[
                for (final day in splitInfo.dayPreview)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surface2,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      day,
                      style: ZunoTextStyles.labelMono(colors.text),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: ZunoSpacing.s16),
            Text(
              'Daily Calorie & Protein Target',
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
        'Starting weight unit (mix kg, lbs & plates freely per lift)',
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

final class _DayCountCard extends StatelessWidget {
  const _DayCountCard({
    required this.days,
    required this.selected,
    required this.onTap,
  });

  final int days;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return ZunoCard(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
      elevatedTone: selected,
      borderColor: selected ? colors.accent : null,
      onTap: onTap,
      child: Column(
        children: <Widget>[
          Text(
            '$days',
            style: ZunoTextStyles.displayMedium(
              selected ? colors.accentText : colors.text,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'days',
            style: ZunoTextStyles.bodyMedium(
              selected ? colors.text : colors.textSecondary,
            ).copyWith(fontSize: 11.5, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

final class _SplitChoiceCard extends StatelessWidget {
  const _SplitChoiceCard({
    required this.info,
    required this.selected,
    required this.onTap,
  });

  final SplitOptionInfo info;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return ZunoCard(
      padding: const EdgeInsets.all(ZunoSpacing.s16),
      elevatedTone: selected,
      borderColor: selected ? colors.accent : null,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  info.title,
                  style: ZunoTextStyles.headingMedium(colors.text),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: selected
                      ? colors.accent.withValues(alpha: 0.18)
                      : colors.surface2,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  info.badge,
                  style: ZunoTextStyles.labelMono(
                    selected ? colors.accentText : colors.textSecondary,
                  ).copyWith(fontSize: 10.5),
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                size: 20,
                color: selected ? colors.accent : colors.textSecondary,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            info.reason,
            style: ZunoTextStyles.bodyMedium(
              colors.textSecondary,
            ).copyWith(height: 1.38),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: <Widget>[
              for (final d in info.dayPreview)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? colors.accent.withValues(alpha: 0.12)
                        : colors.surface2,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    d,
                    style: ZunoTextStyles.labelMono(
                      selected ? colors.accentText : colors.text,
                    ).copyWith(fontSize: 10.5),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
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
            height: 145,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => Icon(
              Icons.accessibility_new_rounded,
              size: 72,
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
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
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

final class _TimeStepBtn extends StatelessWidget {
  const _TimeStepBtn({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: colors.surface1,
          borderRadius: ZunoRadius.smBorder,
          border: Border.all(color: colors.line),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: ZunoTextStyles.bodyMedium(
            colors.text,
          ).copyWith(fontSize: 12.5, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
