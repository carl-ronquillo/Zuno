import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_ring_timer.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/nutrition_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';

/// Nutrition diary: calorie ring, macro bars, fiber & sodium highlights,
/// per-meal breakdown, copy yesterday, quick add, barcode, and photo estimate.
final class NutritionScreen extends ConsumerStatefulWidget {
  const NutritionScreen({super.key});

  @override
  ConsumerState<NutritionScreen> createState() => _NutritionScreenState();
}

final class _NutritionScreenState extends ConsumerState<NutritionScreen> {
  DateTime _date = DateTime.now();
  DailyNutritionTotals? _totals;
  UserSettingsTableData? _settings;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  String _iso(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> _load() async {
    setState(() => _loading = true);
    final totals = await ref
        .read(nutritionRepositoryProvider)
        .getDailyTotals(_iso(_date));
    final settings = await ref.read(workoutRepositoryProvider).getSettings();
    if (mounted) {
      setState(() {
        _totals = totals;
        _settings = settings;
        _loading = false;
      });
    }
  }

  Future<void> _quickAdd(String mealType) async {
    final labelCtrl = TextEditingController();
    final kcalCtrl = TextEditingController();
    final protCtrl = TextEditingController(text: '30');
    final carbCtrl = TextEditingController(text: '40');
    final fatCtrl = TextEditingController(text: '10');

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('QUICK ADD (${mealType.toUpperCase()})'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            TextField(
              controller: labelCtrl,
              decoration: const InputDecoration(labelText: 'LABEL'),
            ),
            const SizedBox(height: ZunoSpacing.s8),
            TextField(
              controller: kcalCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'KCAL'),
            ),
            const SizedBox(height: ZunoSpacing.s8),
            Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: protCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'P (g)'),
                  ),
                ),
                const SizedBox(width: ZunoSpacing.s4),
                Expanded(
                  child: TextField(
                    controller: carbCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'C (g)'),
                  ),
                ),
                const SizedBox(width: ZunoSpacing.s4),
                Expanded(
                  child: TextField(
                    controller: fatCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'F (g)'),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('CANCEL'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('ADD'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref
          .read(nutritionRepositoryProvider)
          .quickAddMacros(
            loggedOn: _iso(_date),
            mealType: mealType,
            label: labelCtrl.text.trim(),
            kcal: double.tryParse(kcalCtrl.text) ?? 350,
            proteinG: double.tryParse(protCtrl.text) ?? 0,
            carbsG: double.tryParse(carbCtrl.text) ?? 0,
            fatG: double.tryParse(fatCtrl.text) ?? 0,
          );
      await _load();
    }
    labelCtrl.dispose();
    kcalCtrl.dispose();
    protCtrl.dispose();
    carbCtrl.dispose();
    fatCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    if (_loading || _totals == null) return const Center(child: DotScanner());

    final t = _totals!;
    final targetKcal = _settings?.calorieTargetKcal ?? 2400;
    final targetP = _settings?.proteinTargetG ?? 150;
    final targetC = _settings?.carbsTargetG ?? 260;
    final targetF = _settings?.fatTargetG ?? 65;

    return ListView(
      padding: const EdgeInsets.all(ZunoSpacing.s16),
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            ZunoButton(
              label: '<',
              fullWidth: false,
              variant: ZunoButtonVariant.secondary,
              onPressed: () {
                setState(() => _date = _date.subtract(const Duration(days: 1)));
                _load();
              },
            ),
            Text(_iso(_date), style: ZunoTextStyles.displayMedium(colors.text)),
            ZunoButton(
              label: '>',
              fullWidth: false,
              variant: ZunoButtonVariant.secondary,
              onPressed: () {
                setState(() => _date = _date.add(const Duration(days: 1)));
                _load();
              },
            ),
          ],
        ),
        const SizedBox(height: ZunoSpacing.s12),
        ZunoCard(
          child: Row(
            children: <Widget>[
              DotRingGauge(
                size: 136,
                progress: targetKcal > 0 ? t.kcal / targetKcal : 0,
                centerText: '${t.kcal.round()}',
                subtitle: 'OF $targetKcal',
              ),
              const SizedBox(width: ZunoSpacing.s16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    _MacroLine(label: 'PRO', cur: t.proteinG, target: targetP),
                    const SizedBox(height: ZunoSpacing.s8),
                    _MacroLine(label: 'CARB', cur: t.carbsG, target: targetC),
                    const SizedBox(height: ZunoSpacing.s8),
                    _MacroLine(label: 'FAT', cur: t.fatG, target: targetF),
                    const SizedBox(height: ZunoSpacing.s8),
                    Text(
                      'FIBER ${t.fiberG.round()}g  /  SODIUM ${t.sodiumMg.round()}mg',
                      style: ZunoTextStyles.labelMono(
                        t.sodiumMg > 2300
                            ? colors.caution
                            : colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s12),
        Row(
          children: <Widget>[
            Expanded(
              child: ZunoButton(
                label: 'PHOTO ESTIMATE',
                onPressed: () async {
                  await context.push('/food/photo?date=${_iso(_date)}');
                  await _load();
                },
              ),
            ),
            const SizedBox(width: ZunoSpacing.s8),
            ZunoButton(
              label: 'SCAN',
              fullWidth: false,
              variant: ZunoButtonVariant.secondary,
              onPressed: () async {
                await context.push('/food/barcode?date=${_iso(_date)}');
                await _load();
              },
            ),
          ],
        ),
        const SizedBox(height: ZunoSpacing.s8),
        Row(
          children: <Widget>[
            Expanded(
              child: ZunoButton(
                label: 'COPY YESTERDAY',
                variant: ZunoButtonVariant.secondary,
                onPressed: () async {
                  final yesterday = _iso(
                    _date.subtract(const Duration(days: 1)),
                  );
                  await ref
                      .read(nutritionRepositoryProvider)
                      .copyDayToDate(yesterday, _iso(_date));
                  await _load();
                },
              ),
            ),
            const SizedBox(width: ZunoSpacing.s8),
            Expanded(
              child: ZunoButton(
                label: 'TARGETS / BODY',
                variant: ZunoButtonVariant.secondary,
                onPressed: () async {
                  await context.push('/food/targets');
                  await _load();
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: ZunoSpacing.s16),
        for (final meal in const <String>[
          'breakfast',
          'lunch',
          'dinner',
          'snack',
        ]) ...<Widget>[
          ZunoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      meal.toUpperCase(),
                      style: ZunoTextStyles.headingMedium(colors.text),
                    ),
                    Row(
                      children: <Widget>[
                        ZunoButton(
                          label: '+ FOOD',
                          fullWidth: false,
                          variant: ZunoButtonVariant.secondary,
                          onPressed: () async {
                            await context.push(
                              '/food/search?date=${_iso(_date)}&meal=$meal',
                            );
                            await _load();
                          },
                        ),
                        const SizedBox(width: ZunoSpacing.s4),
                        ZunoButton(
                          label: 'QUICK',
                          fullWidth: false,
                          variant: ZunoButtonVariant.text,
                          onPressed: () => _quickAdd(meal),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: ZunoSpacing.s8),
                if ((t.itemsByMeal[meal] ?? <MealItemsTableData>[]).isEmpty)
                  Text(
                    'Nothing logged yet.',
                    style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                  )
                else
                  for (final item in t.itemsByMeal[meal]!)
                    Padding(
                      padding: const EdgeInsets.only(bottom: ZunoSpacing.s4),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              '${item.foodNameSnapshot} (${item.grams.round()}g)${item.isEstimate ? " [EST]" : ""}',
                              style: ZunoTextStyles.bodyMedium(colors.text),
                            ),
                          ),
                          Text(
                            '${item.kcal.round()} kcal',
                            style: ZunoTextStyles.labelMono(
                              colors.textSecondary,
                            ),
                          ),
                          const SizedBox(width: ZunoSpacing.s8),
                          GestureDetector(
                            onTap: () async {
                              await ref
                                  .read(nutritionRepositoryProvider)
                                  .deleteMealItem(item.id);
                              await _load();
                            },
                            child: Text(
                              'X',
                              style: ZunoTextStyles.labelMono(
                                colors.accentText,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s12),
        ],
      ],
    );
  }
}

final class _MacroLine extends StatelessWidget {
  const _MacroLine({
    required this.label,
    required this.cur,
    required this.target,
  });

  final String label;
  final double cur;
  final double target;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(label, style: ZunoTextStyles.labelMono(colors.textSecondary)),
            Text(
              '${cur.round()} / ${target.round()}g',
              style: ZunoTextStyles.labelMono(colors.text),
            ),
          ],
        ),
        const SizedBox(height: ZunoSpacing.s4),
        DotProgressRow(progress: target > 0 ? cur / target : 0, dotCount: 10),
      ],
    );
  }
}
