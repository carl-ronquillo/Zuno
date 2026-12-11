import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/calorie_calculator.dart';

/// Calorie/macro calculator with editable targets + US Navy body composition
/// estimate and lean mass tracker (docs/spec/01-product.md).
final class NutritionTargetsScreen extends ConsumerStatefulWidget {
  const NutritionTargetsScreen({super.key});

  @override
  ConsumerState<NutritionTargetsScreen> createState() =>
      _NutritionTargetsScreenState();
}

final class _NutritionTargetsScreenState
    extends ConsumerState<NutritionTargetsScreen> {
  final _weightCtrl = TextEditingController(text: '75');
  final _heightCtrl = TextEditingController(text: '175');
  final _ageCtrl = TextEditingController(text: '26');
  final _neckCtrl = TextEditingController(text: '38');
  final _waistCtrl = TextEditingController(text: '82');
  final _hipCtrl = TextEditingController(text: '96');
  final _manualBfCtrl = TextEditingController();

  BiologicalSex _sex = BiologicalSex.male;
  final TrainingGoal _goal = TrainingGoal.buildMuscle;
  final ActivityLevel _activity = ActivityLevel.moderate;
  double _proteinPerKg = 2.0;
  double _fatPerKg = 0.8;
  bool _savedBanner = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _weightCtrl.dispose();
    _heightCtrl.dispose();
    _ageCtrl.dispose();
    _neckCtrl.dispose();
    _waistCtrl.dispose();
    _hipCtrl.dispose();
    _manualBfCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final repo = ref.read(workoutRepositoryProvider);
    final s = await repo.getSettings();
    final metrics = await repo.listBodyMetrics();
    if (!mounted) return;
    setState(() {
      if (s?.heightCm != null) {
        _heightCtrl.text = s!.heightCm!.toStringAsFixed(0);
      }
      if (s?.birthYear != null) {
        _ageCtrl.text = '${DateTime.now().year - s!.birthYear!}';
      }
      if (metrics.isNotEmpty && metrics.last.weightKg != null) {
        _weightCtrl.text = metrics.last.weightKg!.toStringAsFixed(1);
      }
      _sex = switch (s?.sex) {
        'female' => BiologicalSex.female,
        'other' => BiologicalSex.other,
        _ => BiologicalSex.male,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final weight = double.tryParse(_weightCtrl.text) ?? 75;
    final height = double.tryParse(_heightCtrl.text) ?? 175;
    final age = int.tryParse(_ageCtrl.text) ?? 26;

    final plan = CalorieCalculator.calculate(
      weightKg: weight,
      heightCm: height,
      ageYears: age,
      sex: _sex,
      activity: _activity,
      goal: _goal,
      proteinPerKg: _proteinPerKg,
      fatPerKg: _fatPerKg,
    );

    final navyBf = CalorieCalculator.usNavyBodyFatPct(
      sex: _sex,
      heightCm: height,
      neckCm: double.tryParse(_neckCtrl.text) ?? 38,
      waistCm: double.tryParse(_waistCtrl.text) ?? 82,
      hipCm: double.tryParse(_hipCtrl.text),
    );
    final effectiveBf = double.tryParse(_manualBfCtrl.text) ?? navyBf;
    final leanMass = effectiveBf != null
        ? CalorieCalculator.leanMassKg(weight, effectiveBf)
        : null;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'Calorie Goals & Body',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(ZunoSpacing.s16),
        children: <Widget>[
          ZunoCard(
            elevatedTone: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Recommended Daily Goal',
                  style: ZunoTextStyles.bodyMedium(
                    colors.accentText,
                  ).copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: ZunoSpacing.s4),
                Text(
                  '${plan.targetKcal} cal / day',
                  style: ZunoTextStyles.displayLarge(colors.text),
                ),
                Text(
                  'Daily burn estimate: ${plan.tdee} cal (${plan.goalDeltaKcal >= 0 ? "+" : ""}${plan.goalDeltaKcal} for your goal)',
                  style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                Text(
                  'Protein ${plan.proteinG.round()}g  •  Carbs ${plan.carbsG.round()}g  •  Fat ${plan.fatG.round()}g',
                  style: ZunoTextStyles.headingMedium(colors.positive),
                ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s12),
          Row(
            children: <Widget>[
              Expanded(
                child: TextField(
                  controller: _weightCtrl,
                  onChanged: (_) => setState(() {}),
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'WEIGHT KG'),
                ),
              ),
              const SizedBox(width: ZunoSpacing.s8),
              Expanded(
                child: TextField(
                  controller: _heightCtrl,
                  onChanged: (_) => setState(() {}),
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'HEIGHT CM'),
                ),
              ),
              const SizedBox(width: ZunoSpacing.s8),
              Expanded(
                child: TextField(
                  controller: _ageCtrl,
                  onChanged: (_) => setState(() {}),
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'AGE'),
                ),
              ),
            ],
          ),
          const SizedBox(height: ZunoSpacing.s12),
          Text(
            'Protein per kg of body weight: ${_proteinPerKg.toStringAsFixed(1)} g',
            style: ZunoTextStyles.bodyMedium(colors.textSecondary),
          ),
          Slider(
            value: _proteinPerKg,
            min: 1.6,
            max: 2.2,
            divisions: 6,
            activeColor: colors.accent,
            onChanged: (v) => setState(() => _proteinPerKg = v),
          ),
          Text(
            'Healthy fats per kg of body weight: ${_fatPerKg.toStringAsFixed(1)} g',
            style: ZunoTextStyles.bodyMedium(colors.textSecondary),
          ),
          Slider(
            value: _fatPerKg,
            min: 0.6,
            max: 1.2,
            divisions: 6,
            activeColor: colors.accent,
            onChanged: (v) => setState(() => _fatPerKg = v),
          ),
          ZunoButton(
            label: _savedBanner ? 'Goals Saved!' : 'Save Daily Goals',
            icon: Icons.check_rounded,
            onPressed: () async {
              await ref
                  .read(workoutRepositoryProvider)
                  .saveSettings(
                    UserSettingsTableCompanion(
                      calorieTargetKcal: Value(plan.targetKcal),
                      proteinTargetG: Value(plan.proteinG),
                      fatTargetG: Value(plan.fatG),
                      carbsTargetG: Value(plan.carbsG),
                    ),
                  );
              if (mounted) setState(() => _savedBanner = true);
            },
          ),
          const SizedBox(height: ZunoSpacing.s24),
          Text(
            'Body Fat Estimate',
            style: ZunoTextStyles.headingLarge(colors.text),
          ),
          const SizedBox(height: ZunoSpacing.s8),
          Row(
            children: <Widget>[
              Expanded(
                child: TextField(
                  controller: _neckCtrl,
                  onChanged: (_) => setState(() {}),
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'NECK CM'),
                ),
              ),
              const SizedBox(width: ZunoSpacing.s8),
              Expanded(
                child: TextField(
                  controller: _waistCtrl,
                  onChanged: (_) => setState(() {}),
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'WAIST CM'),
                ),
              ),
              if (_sex == BiologicalSex.female) ...<Widget>[
                const SizedBox(width: ZunoSpacing.s8),
                Expanded(
                  child: TextField(
                    controller: _hipCtrl,
                    onChanged: (_) => setState(() {}),
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'HIP CM'),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: ZunoSpacing.s8),
          TextField(
            controller: _manualBfCtrl,
            onChanged: (_) => setState(() {}),
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'MANUAL BODY FAT % OVERRIDE (OPTIONAL)',
            ),
          ),
          const SizedBox(height: ZunoSpacing.s12),
          ZunoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'ESTIMATE ONLY',
                  style: ZunoTextStyles.labelMono(colors.caution),
                ),
                const SizedBox(height: ZunoSpacing.s4),
                Text(
                  'Body Fat: ${effectiveBf?.toStringAsFixed(1) ?? "-"}%  /  Lean Mass: ${leanMass?.toStringAsFixed(1) ?? "-"} kg',
                  style: ZunoTextStyles.headingMedium(colors.text),
                ),
                const SizedBox(height: ZunoSpacing.s12),
                ZunoButton(
                  label: 'Save Body Measurements',
                  icon: Icons.monitor_weight_outlined,
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () async {
                    final today = DateTime.now().toIso8601String().substring(
                      0,
                      10,
                    );
                    await ref
                        .read(workoutRepositoryProvider)
                        .logBodyMetric(
                          recordedOn: today,
                          weightKg: weight,
                          neckCm: double.tryParse(_neckCtrl.text),
                          waistCm: double.tryParse(_waistCtrl.text),
                          hipCm: double.tryParse(_hipCtrl.text),
                          navyBodyFatPct: navyBf,
                          manualBodyFatPct: double.tryParse(_manualBfCtrl.text),
                        );
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Body composition entry logged.'),
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
