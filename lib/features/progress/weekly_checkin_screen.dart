import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/calorie_calculator.dart';
import 'package:zuno/domain/recovery_and_checkin.dart';

/// Weekly check-in logging weight, waist, sleep, energy, soreness, stress,
/// adherence, and average calories with rule-based tips computed in code.
final class WeeklyCheckinScreen extends ConsumerStatefulWidget {
  const WeeklyCheckinScreen({super.key});

  @override
  ConsumerState<WeeklyCheckinScreen> createState() =>
      _WeeklyCheckinScreenState();
}

final class _WeeklyCheckinScreenState
    extends ConsumerState<WeeklyCheckinScreen> {
  final _weightCtrl = TextEditingController();
  final _waistCtrl = TextEditingController();
  final _adherenceCtrl = TextEditingController(text: '90');
  final _caloriesCtrl = TextEditingController(text: '2400');

  int _sleep = 4;
  int _energy = 4;
  int _soreness = 2;
  int _stress = 2;
  List<String> _generatedTips = const <String>[];
  List<WeeklyCheckinsTableData> _history = const <WeeklyCheckinsTableData>[];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _weightCtrl.dispose();
    _waistCtrl.dispose();
    _adherenceCtrl.dispose();
    _caloriesCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final repo = ref.read(workoutRepositoryProvider);
    final history = await repo.listWeeklyCheckins();
    final settings = await repo.getSettings();
    if (mounted) {
      setState(() {
        _history = history;
        if (settings?.calorieTargetKcal != null) {
          _caloriesCtrl.text = '${settings!.calorieTargetKcal}';
        }
      });
    }
  }

  Future<void> _submit() async {
    final repo = ref.read(workoutRepositoryProvider);
    final settings = await repo.getSettings();
    final weight = double.tryParse(_weightCtrl.text);
    final waist = double.tryParse(_waistCtrl.text);
    final adherence = (int.tryParse(_adherenceCtrl.text) ?? 85).clamp(0, 100);
    final avgCals = int.tryParse(_caloriesCtrl.text) ?? 2400;

    final goal = switch (settings?.goal) {
      'lose_fat' => TrainingGoal.loseFat,
      'maintain' => TrainingGoal.maintain,
      'strength' => TrainingGoal.strength,
      _ => TrainingGoal.buildMuscle,
    };

    final pastWeights = _history.reversed
        .map((c) => c.weightKg)
        .whereType<double>()
        .toList();
    if (weight != null) pastWeights.add(weight);

    final tips = RecoveryAndCheckinEngine.evaluateWeeklyCheckin(
      WeeklyCheckinInput(
        goal: goal,
        weeklyWeightsOldestFirst: pastWeights,
        adherencePct: adherence,
        avgCaloriesKcal: avgCals,
        targetCaloriesKcal: settings?.calorieTargetKcal ?? 2400,
        sleepScore: _sleep,
        sorenessScore: _soreness,
      ),
    );

    final today = DateTime.now().toIso8601String().substring(0, 10);
    await repo.saveWeeklyCheckin(
      WeeklyCheckinsTableCompanion(
        weekStart: Value(today),
        weightKg: Value(weight),
        waistCm: Value(waist),
        sleepScore: Value(_sleep),
        energyScore: Value(_energy),
        sorenessScore: Value(_soreness),
        stressScore: Value(_stress),
        adherencePct: Value(adherence),
        avgCaloriesKcal: Value(avgCals),
        ruleTipsJson: Value(jsonEncode(tips)),
      ),
    );

    if (weight != null) {
      await repo.logBodyMetric(
        recordedOn: today,
        weightKg: weight,
        waistCm: waist,
      );
    }

    await _load();
    if (mounted) {
      setState(() => _generatedTips = tips);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'Weekly Check-In',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          ZunoSpacing.s16,
          ZunoSpacing.s16,
          ZunoSpacing.s16,
          96,
        ),
        children: <Widget>[
          Text(
            'Log your weekly numbers to get plain-English tips for your workouts and food.',
            style: ZunoTextStyles.bodyMedium(colors.textSecondary),
          ),
          const SizedBox(height: ZunoSpacing.s12),
          Row(
            children: <Widget>[
              Expanded(
                child: TextField(
                  controller: _weightCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Body Weight (kg)',
                  ),
                ),
              ),
              const SizedBox(width: ZunoSpacing.s12),
              Expanded(
                child: TextField(
                  controller: _waistCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(labelText: 'Waist (cm)'),
                ),
              ),
            ],
          ),
          const SizedBox(height: ZunoSpacing.s12),
          Row(
            children: <Widget>[
              Expanded(
                child: TextField(
                  controller: _adherenceCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Plan Consistency (%)',
                    helperText: '0 to 100%',
                  ),
                ),
              ),
              const SizedBox(width: ZunoSpacing.s12),
              Expanded(
                child: TextField(
                  controller: _caloriesCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Avg Calories / Day',
                    helperText: 'Daily average',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: ZunoSpacing.s16),
          _ScorePicker(
            label: 'Sleep Quality',
            value: _sleep,
            onChanged: (v) => setState(() => _sleep = v),
          ),
          _ScorePicker(
            label: 'Daily Energy',
            value: _energy,
            onChanged: (v) => setState(() => _energy = v),
          ),
          _ScorePicker(
            label: 'Muscle Soreness',
            value: _soreness,
            onChanged: (v) => setState(() => _soreness = v),
          ),
          _ScorePicker(
            label: 'Stress Level',
            value: _stress,
            onChanged: (v) => setState(() => _stress = v),
          ),
          const SizedBox(height: ZunoSpacing.s16),
          ZunoButton(
            label: 'Save Check-In & Get Tips',
            icon: Icons.check_circle_rounded,
            onPressed: _submit,
          ),
          if (_generatedTips.isNotEmpty) ...<Widget>[
            const SizedBox(height: ZunoSpacing.s16),
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.94, end: 1.0),
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutBack,
              builder: (context, scale, child) =>
                  Transform.scale(scale: scale, child: child),
              child: ZunoCard(
                elevatedTone: true,
                borderColor: colors.positive.withValues(alpha: 0.5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Your Weekly Tips',
                      style: ZunoTextStyles.headingMedium(colors.positive),
                    ),
                    const SizedBox(height: ZunoSpacing.s8),
                    for (final t in _generatedTips)
                      Padding(
                        padding: const EdgeInsets.only(bottom: ZunoSpacing.s8),
                        child: Text(
                          '• $t',
                          style: ZunoTextStyles.bodyMedium(colors.text),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
          if (_history.isNotEmpty) ...<Widget>[
            const SizedBox(height: ZunoSpacing.s24),
            Text(
              'Past Check-Ins',
              style: ZunoTextStyles.headingMedium(colors.text),
            ),
            const SizedBox(height: ZunoSpacing.s8),
            for (final h in _history.take(8))
              Padding(
                padding: const EdgeInsets.only(bottom: ZunoSpacing.s8),
                child: ZunoCard(
                  padding: const EdgeInsets.all(ZunoSpacing.s12),
                  child: Text(
                    '${h.weekStart}  •  ${h.weightKg?.toStringAsFixed(1) ?? "-"} kg  •  ${h.adherencePct ?? 0}% consistent  •  ${h.avgCaloriesKcal ?? 0} cal',
                    style: ZunoTextStyles.bodyMedium(colors.text),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

final class _ScorePicker extends StatelessWidget {
  const _ScorePicker({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: ZunoSpacing.s8),
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: ZunoTextStyles.labelMono(colors.textSecondary),
            ),
          ),
          for (var n = 1; n <= 5; n++) ...<Widget>[
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: ZunoSpacing.s4),
                child: ZunoButton(
                  label: '$n',
                  variant: value == n
                      ? ZunoButtonVariant.primary
                      : ZunoButtonVariant.secondary,
                  onPressed: () => onChanged(n),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
