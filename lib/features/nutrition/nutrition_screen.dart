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

/// Daily Food Diary in clear everyday language:
/// Calorie ring, Protein / Carbs / Fat progress bars, photo estimate,
/// barcode scanner, copy yesterday, and per-meal logs.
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

  String _friendlyDay(DateTime d) {
    final now = DateTime.now();
    final todayIso = _iso(now);
    final yesterdayIso = _iso(now.subtract(const Duration(days: 1)));
    final curIso = _iso(d);
    if (curIso == todayIso) return 'Today';
    if (curIso == yesterdayIso) return 'Yesterday';
    const months = <String>[
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[d.month - 1]} ${d.day}, ${d.year}';
  }

  (IconData, Color) _mealVisual(String meal, ZunoColors colors) =>
      switch (meal) {
        'breakfast' => (Icons.wb_sunny_rounded, colors.caution),
        'lunch' => (Icons.lunch_dining_rounded, colors.positive),
        'dinner' => (Icons.dinner_dining_rounded, colors.accent),
        _ => (Icons.local_cafe_rounded, const Color(0xFF4C9AFF)),
      };

  String _mealTitle(String meal) => switch (meal) {
    'breakfast' => 'Breakfast',
    'lunch' => 'Lunch',
    'dinner' => 'Dinner',
    'snack' => 'Snacks',
    _ => meal,
  };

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
        title: Text('Quick Add (${_mealTitle(mealType)})'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            TextField(
              controller: labelCtrl,
              decoration: const InputDecoration(
                labelText: 'Food name',
                hintText: 'e.g. Chicken breast & rice',
              ),
            ),
            const SizedBox(height: ZunoSpacing.s8),
            TextField(
              controller: kcalCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Calories'),
            ),
            const SizedBox(height: ZunoSpacing.s8),
            Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: protCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Protein (g)'),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: TextField(
                    controller: carbCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Carbs (g)'),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: TextField(
                    controller: fatCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Fat (g)'),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    if (ok == true) {
      final parsedKcal = (double.tryParse(kcalCtrl.text) ?? 350).clamp(
        0.0,
        10000.0,
      );
      final parsedProt = (double.tryParse(protCtrl.text) ?? 0).clamp(
        0.0,
        1000.0,
      );
      final parsedCarbs = (double.tryParse(carbCtrl.text) ?? 0).clamp(
        0.0,
        1000.0,
      );
      final parsedFat = (double.tryParse(fatCtrl.text) ?? 0).clamp(0.0, 500.0);
      await ref
          .read(nutritionRepositoryProvider)
          .quickAddMacros(
            loggedOn: _iso(_date),
            mealType: mealType,
            label: labelCtrl.text.trim(),
            kcal: parsedKcal,
            proteinG: parsedProt,
            carbsG: parsedCarbs,
            fatG: parsedFat,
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
    final isToday = _iso(_date) == _iso(DateTime.now());
    final kcalDiff = targetKcal - t.kcal.round();
    final proteinLeft = (targetP - t.proteinG.round()).clamp(0, 999);
    final remainingLine = kcalDiff >= 0
        ? (proteinLeft > 0
              ? '$kcalDiff cal left  •  ${proteinLeft}g protein to go'
              : '$kcalDiff cal left  •  Protein goal hit!')
        : (proteinLeft > 0
              ? '${kcalDiff.abs()} cal over goal  •  ${proteinLeft}g protein left'
              : 'Daily calories & protein hit (+${kcalDiff.abs()} cal)');

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        ZunoSpacing.s16,
        ZunoSpacing.s12,
        ZunoSpacing.s16,
        96,
      ),
      children: <Widget>[
        // Date Navigation Row with quick jump back to Today
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            IconButton(
              icon: Icon(Icons.chevron_left_rounded, color: colors.text),
              tooltip: 'Previous day',
              onPressed: () {
                setState(() => _date = _date.subtract(const Duration(days: 1)));
                _load();
              },
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  _friendlyDay(_date),
                  style: ZunoTextStyles.headingLarge(colors.text),
                ),
                if (!isToday) ...<Widget>[
                  const SizedBox(width: ZunoSpacing.s8),
                  ZunoPillChip(
                    label: 'Today',
                    selected: true,
                    onTap: () {
                      setState(() => _date = DateTime.now());
                      _load();
                    },
                  ),
                ],
              ],
            ),
            IconButton(
              icon: Icon(Icons.chevron_right_rounded, color: colors.text),
              tooltip: 'Next day',
              onPressed: () {
                setState(() => _date = _date.add(const Duration(days: 1)));
                _load();
              },
            ),
          ],
        ),
        const SizedBox(height: ZunoSpacing.s8),
        // Daily Calories & Macros Card
        ZunoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                children: <Widget>[
                  DotRingGauge(
                    size: 132,
                    progress: targetKcal > 0 ? t.kcal / targetKcal : 0,
                    centerText: '${t.kcal.round()}',
                    subtitle: 'of $targetKcal cal',
                  ),
                  const SizedBox(width: ZunoSpacing.s16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        _MacroLine(
                          label: 'Protein',
                          cur: t.proteinG,
                          target: targetP,
                          barColor: colors.accent,
                        ),
                        const SizedBox(height: ZunoSpacing.s8),
                        _MacroLine(
                          label: 'Carbs',
                          cur: t.carbsG,
                          target: targetC,
                          barColor: colors.positive,
                        ),
                        const SizedBox(height: ZunoSpacing.s8),
                        _MacroLine(
                          label: 'Fat',
                          cur: t.fatG,
                          target: targetF,
                          barColor: colors.caution,
                        ),
                        const SizedBox(height: ZunoSpacing.s8),
                        Text(
                          'Fiber ${t.fiberG.round()}g  •  Sodium ${t.sodiumMg.round()}mg',
                          style: ZunoTextStyles.bodyMedium(
                            t.sodiumMg > 2300
                                ? colors.caution
                                : colors.textSecondary,
                          ).copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: ZunoSpacing.s12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: kcalDiff < -150
                      ? colors.caution.withValues(alpha: 0.12)
                      : (proteinLeft == 0
                            ? colors.positive.withValues(alpha: 0.12)
                            : colors.surface2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: <Widget>[
                    Icon(
                      proteinLeft == 0
                          ? Icons.check_circle_rounded
                          : Icons.flag_rounded,
                      size: 15,
                      color: kcalDiff < -150
                          ? colors.caution
                          : (proteinLeft == 0
                                ? colors.positive
                                : colors.accentText),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        remainingLine,
                        style: ZunoTextStyles.bodyMedium(
                          colors.text,
                        ).copyWith(fontSize: 12.5, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s12),
        // Fast Logging Shortcuts
        Row(
          children: <Widget>[
            Expanded(
              child: ZunoButton(
                label: 'Meal Photo',
                icon: Icons.camera_alt_rounded,
                compact: true,
                onPressed: () async {
                  await context.push('/food/photo?date=${_iso(_date)}');
                  await _load();
                },
              ),
            ),
            const SizedBox(width: ZunoSpacing.s8),
            Expanded(
              child: ZunoButton(
                label: 'Scan Barcode',
                icon: Icons.qr_code_scanner_rounded,
                compact: true,
                variant: ZunoButtonVariant.secondary,
                onPressed: () async {
                  await context.push('/food/barcode?date=${_iso(_date)}');
                  await _load();
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: ZunoSpacing.s8),
        Row(
          children: <Widget>[
            Expanded(
              child: ZunoButton(
                label: 'Copy Yesterday',
                icon: Icons.copy_rounded,
                compact: true,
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
                label: 'My Goals',
                icon: Icons.track_changes_rounded,
                compact: true,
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
          Builder(
            builder: (context) {
              final items = t.itemsByMeal[meal] ?? <MealItemsTableData>[];
              final mealKcal = items.fold<double>(0, (s, i) => s + i.kcal);
              final mealProt = items.fold<double>(0, (s, i) => s + i.proteinG);
              final (mealIcon, mealColor) = _mealVisual(meal, colors);
              return ZunoCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: mealColor.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: mealColor.withValues(alpha: 0.3),
                                ),
                              ),
                              child: Icon(mealIcon, color: mealColor, size: 19),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  _mealTitle(meal),
                                  style: ZunoTextStyles.headingMedium(
                                    colors.text,
                                  ),
                                ),
                                if (items.isNotEmpty)
                                  Text(
                                    '${mealKcal.round()} cal  •  ${mealProt.round()}g protein',
                                    style: ZunoTextStyles.bodyMedium(
                                      colors.textSecondary,
                                    ).copyWith(fontSize: 12),
                                  ),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          children: <Widget>[
                            ZunoButton(
                              label: 'Add Food',
                              icon: Icons.add_rounded,
                              compact: true,
                              fullWidth: false,
                              variant: ZunoButtonVariant.secondary,
                              onPressed: () async {
                                await context.push(
                                  '/food/search?date=${_iso(_date)}&meal=$meal',
                                );
                                await _load();
                              },
                            ),
                            const SizedBox(width: 6),
                            ZunoButton(
                              label: 'Quick',
                              compact: true,
                              fullWidth: false,
                              variant: ZunoButtonVariant.text,
                              onPressed: () => _quickAdd(meal),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: ZunoSpacing.s8),
                    if (items.isEmpty)
                      Text(
                        'Nothing logged yet',
                        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                      )
                    else
                      for (final item in items)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            children: <Widget>[
                              Expanded(
                                child: Text(
                                  '${item.foodNameSnapshot} (${item.grams.round()}g)${item.isEstimate ? " • Estimate" : ""}',
                                  style: ZunoTextStyles.bodyMedium(colors.text),
                                ),
                              ),
                              Text(
                                '${item.kcal.round()} cal',
                                style: ZunoTextStyles.bodyMedium(
                                  colors.textSecondary,
                                ).copyWith(fontSize: 13),
                              ),
                              const SizedBox(width: 6),
                              GestureDetector(
                                onTap: () async {
                                  await ref
                                      .read(nutritionRepositoryProvider)
                                      .deleteMealItem(item.id);
                                  await _load();
                                },
                                child: Icon(
                                  Icons.close_rounded,
                                  size: 18,
                                  color: colors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                  ],
                ),
              );
            },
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
    required this.barColor,
  });

  final String label;
  final double cur;
  final double target;
  final Color barColor;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              label,
              style: ZunoTextStyles.bodyMedium(colors.textSecondary)
                  .copyWith(fontSize: 12.5),
            ),
            Text(
              '${cur.round()} / ${target.round()}g',
              style: ZunoTextStyles.bodyMedium(colors.text)
                  .copyWith(fontSize: 12.5, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: target > 0 ? (cur / target).clamp(0.0, 1.0) : 0,
            minHeight: 6,
            backgroundColor: colors.surface2,
            valueColor: AlwaysStoppedAnimation<Color>(barColor),
          ),
        ),
      ],
    );
  }
}
