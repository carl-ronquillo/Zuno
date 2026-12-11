import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_matrix_painter.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/nutrition_repository.dart';

/// Food search: local Filipino & cached foods first, USDA proxy lookup,
/// favorites filter, custom food creator, and dot-matrix plate proportion view.
final class FoodSearchScreen extends ConsumerStatefulWidget {
  const FoodSearchScreen({
    super.key,
    required this.dateIso,
    required this.mealType,
  });

  final String dateIso;
  final String mealType;

  @override
  ConsumerState<FoodSearchScreen> createState() => _FoodSearchScreenState();
}

final class _FoodSearchScreenState extends ConsumerState<FoodSearchScreen> {
  final _searchCtrl = TextEditingController();
  List<FoodsTableData> _results = const <FoodsTableData>[];
  bool _favoritesOnly = false;
  bool _searchingUsda = false;

  @override
  void initState() {
    super.initState();
    _searchLocal();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _searchLocal() async {
    final list = await ref
        .read(nutritionRepositoryProvider)
        .searchLocalFoods(_searchCtrl.text, favoritesOnly: _favoritesOnly);
    if (mounted) setState(() => _results = list);
  }

  Future<void> _searchUsda() async {
    setState(() => _searchingUsda = true);
    await ref
        .read(nutritionRepositoryProvider)
        .searchUsdaAndCache(_searchCtrl.text);
    await _searchLocal();
    if (mounted) setState(() => _searchingUsda = false);
  }

  Future<void> _openCreateCustomFood() async {
    final nameCtrl = TextEditingController();
    final kcalCtrl = TextEditingController(text: '200');
    final pCtrl = TextEditingController(text: '20');
    final cCtrl = TextEditingController(text: '15');
    final fCtrl = TextEditingController(text: '6');

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('CUSTOM FOOD (PER 100G)'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'NAME'),
            ),
            const SizedBox(height: ZunoSpacing.s8),
            TextField(
              controller: kcalCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'KCAL / 100G'),
            ),
            const SizedBox(height: ZunoSpacing.s8),
            Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: pCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'P'),
                  ),
                ),
                const SizedBox(width: ZunoSpacing.s4),
                Expanded(
                  child: TextField(
                    controller: cCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'C'),
                  ),
                ),
                const SizedBox(width: ZunoSpacing.s4),
                Expanded(
                  child: TextField(
                    controller: fCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'F'),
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
            child: const Text('SAVE'),
          ),
        ],
      ),
    );
    if (ok == true && nameCtrl.text.trim().isNotEmpty) {
      await ref
          .read(nutritionRepositoryProvider)
          .createCustomFood(
            name: nameCtrl.text.trim(),
            kcalPer100g: double.tryParse(kcalCtrl.text) ?? 150,
            proteinPer100g: double.tryParse(pCtrl.text) ?? 0,
            carbsPer100g: double.tryParse(cCtrl.text) ?? 0,
            fatPer100g: double.tryParse(fCtrl.text) ?? 0,
          );
      await _searchLocal();
    }
    nameCtrl.dispose();
    kcalCtrl.dispose();
    pCtrl.dispose();
    cCtrl.dispose();
    fCtrl.dispose();
  }

  Future<void> _openPortionSheet(FoodsTableData food) async {
    final loggedGrams = await showModalBottomSheet<double>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _FoodPortionSheet(food: food),
    );
    if (loggedGrams != null && loggedGrams > 0) {
      await ref
          .read(nutritionRepositoryProvider)
          .logFoodItem(
            loggedOn: widget.dateIso,
            mealType: widget.mealType,
            food: food,
            grams: loggedGrams,
          );
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'Add to ${widget.mealType[0].toUpperCase()}${widget.mealType.substring(1)}',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(ZunoSpacing.s16),
            child: Column(
              children: <Widget>[
                TextField(
                  controller: _searchCtrl,
                  onChanged: (_) => _searchLocal(),
                  decoration: InputDecoration(
                    hintText: 'Search Filipino dishes or foods...',
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: colors.textSecondary,
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                Row(
                  children: <Widget>[
                    ZunoButton(
                      label: 'Favorites',
                      icon: Icons.star_rounded,
                      compact: true,
                      fullWidth: false,
                      variant: _favoritesOnly
                          ? ZunoButtonVariant.primary
                          : ZunoButtonVariant.secondary,
                      onPressed: () {
                        setState(() => _favoritesOnly = !_favoritesOnly);
                        _searchLocal();
                      },
                    ),
                    const SizedBox(width: ZunoSpacing.s8),
                    Expanded(
                      child: ZunoButton(
                        label: 'Search Online',
                        icon: Icons.public_rounded,
                        compact: true,
                        variant: ZunoButtonVariant.secondary,
                        onPressed: _searchingUsda ? null : _searchUsda,
                      ),
                    ),
                    const SizedBox(width: ZunoSpacing.s8),
                    ZunoButton(
                      label: 'Custom',
                      icon: Icons.add_rounded,
                      compact: true,
                      fullWidth: false,
                      variant: ZunoButtonVariant.secondary,
                      onPressed: _openCreateCustomFood,
                    ),
                  ],
                ),
                if (_searchingUsda) ...<Widget>[
                  const SizedBox(height: ZunoSpacing.s8),
                  const DotScanner(),
                ],
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: ZunoSpacing.s16),
              itemCount: _results.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: ZunoSpacing.s8),
              itemBuilder: (ctx, i) {
                final f = _results[i];
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _openPortionSheet(f),
                  child: ZunoCard(
                    padding: const EdgeInsets.all(ZunoSpacing.s12),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                f.name,
                                style: ZunoTextStyles.bodyLarge(colors.text),
                              ),
                              Text(
                                '${f.cookingMethod.toUpperCase()} / ${f.kcalPer100g.round()} kcal per 100g (P${f.proteinPer100g.round()} C${f.carbsPer100g.round()} F${f.fatPer100g.round()})',
                                style: ZunoTextStyles.labelMono(
                                  colors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () async {
                            await ref
                                .read(nutritionRepositoryProvider)
                                .toggleFavorite(f.id, !f.isFavorite);
                            await _searchLocal();
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Icon(
                              f.isFavorite
                                  ? Icons.star_rounded
                                  : Icons.star_border_rounded,
                              color: f.isFavorite
                                  ? colors.accent
                                  : colors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Interactive portion editor with a dot-matrix plate proportion visual scaling
/// live with the grams slider (docs/spec/01-product.md).
final class _FoodPortionSheet extends StatefulWidget {
  const _FoodPortionSheet({required this.food});

  final FoodsTableData food;

  @override
  State<_FoodPortionSheet> createState() => _FoodPortionSheetState();
}

final class _FoodPortionSheetState extends State<_FoodPortionSheet> {
  double _grams = 150;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final f = widget.food;
    final factor = _grams / 100.0;
    final measures = (jsonDecode(f.householdMeasuresJson) as List<Object?>)
        .whereType<Map<Object?, Object?>>()
        .toList();

    // Build 9x9 dot-matrix plate scaled by portion grams (max 400g).
    final fillRatio = (_grams / 400.0).clamp(0.1, 1.0);
    final litCount = (fillRatio * 49).round();
    final plateDots = <DotCell>[];
    var idx = 0;
    for (var r = 0; r < 7; r++) {
      for (var c = 0; c < 7; c++) {
        final lit = idx < litCount;
        plateDots.add(
          DotCell(
            col: c,
            row: r,
            color: lit ? colors.accent : colors.dotIdle,
            diameter: lit ? ZunoDotMetrics.dotLarge : ZunoDotMetrics.dotSmall,
            opacity: lit ? 0.9 : 0.35,
          ),
        );
        idx++;
      }
    }

    return Padding(
      padding: const EdgeInsets.all(ZunoSpacing.s24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(f.name, style: ZunoTextStyles.headingLarge(colors.text)),
          Text(
            '${f.cookingMethod.toUpperCase()} / ${_grams.round()} g',
            style: ZunoTextStyles.labelMono(colors.accentText),
          ),
          const SizedBox(height: ZunoSpacing.s16),
          Row(
            children: <Widget>[
              DotMatrixView(columns: 7, rows: 7, pitch: 8, dots: plateDots),
              const SizedBox(width: ZunoSpacing.s16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '${(f.kcalPer100g * factor).round()} cal',
                      style: ZunoTextStyles.displayMedium(colors.text),
                    ),
                    const SizedBox(height: ZunoSpacing.s4),
                    Text(
                      'Protein ${(f.proteinPer100g * factor).toStringAsFixed(1)}g\nCarbs ${(f.carbsPer100g * factor).toStringAsFixed(1)}g\nFat ${(f.fatPer100g * factor).toStringAsFixed(1)}g',
                      style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Slider(
            value: _grams,
            min: 10,
            max: 500,
            activeColor: colors.accent,
            onChanged: (v) => setState(() => _grams = v),
          ),
          if (measures.isNotEmpty) ...<Widget>[
            Wrap(
              spacing: ZunoSpacing.s8,
              children: <Widget>[
                for (final m in measures)
                  ZunoButton(
                    label: '${m['label']} (${m['grams']}g)',
                    fullWidth: false,
                    variant: ZunoButtonVariant.secondary,
                    onPressed: () => setState(
                      () => _grams = ((m['grams'] as num?)?.toDouble() ?? 100)
                          .clamp(10, 500),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: ZunoSpacing.s12),
          ],
          ZunoButton(
            label: 'Log ${_grams.round()} g',
            onPressed: () => Navigator.pop(context, _grams),
          ),
        ],
      ),
    );
  }
}
