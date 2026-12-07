import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/uno_mascot.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/coach_repository.dart';
import 'package:zuno/data/repositories/nutrition_repository.dart';

/// Photo meal estimator: compresses & strips EXIF on device, runs `estimate-food`,
/// computes calories in code from matched DB foods, lets user adjust grams or
/// swap matches, highlights low-confidence items, and logs on confirm.
final class PhotoEstimateScreen extends ConsumerStatefulWidget {
  const PhotoEstimateScreen({super.key, required this.dateIso});

  final String dateIso;

  @override
  ConsumerState<PhotoEstimateScreen> createState() =>
      _PhotoEstimateScreenState();
}

final class _PhotoEstimateScreenState
    extends ConsumerState<PhotoEstimateScreen> {
  static const List<String> _statusLines = <String>[
    'Reading the plate',
    'Matching foods',
    'Counting calories',
  ];

  final ImagePicker _picker = ImagePicker();
  String _mealType = 'lunch';
  bool _analyzing = false;
  int _statusIdx = 0;
  Timer? _statusTimer;
  List<EstimatedPlateItem> _items = <EstimatedPlateItem>[];
  String? _error;

  @override
  void dispose() {
    _statusTimer?.cancel();
    super.dispose();
  }

  Future<void> _pick(ImageSource source) async {
    final file = await _picker.pickImage(
      source: source,
      maxWidth: 1600,
      imageQuality: 85,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();

    setState(() {
      _analyzing = true;
      _error = null;
      _statusIdx = 0;
    });
    _statusTimer?.cancel();
    _statusTimer = Timer.periodic(const Duration(milliseconds: 1100), (_) {
      if (mounted) {
        setState(() => _statusIdx = (_statusIdx + 1) % _statusLines.length);
      }
    });

    try {
      final results = await ref
          .read(coachRepositoryProvider)
          .estimateMealPhoto(bytes);
      if (mounted) {
        setState(() {
          _items = results;
          _analyzing = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString().replaceFirst('Bad state: ', '');
          _analyzing = false;
        });
      }
    } finally {
      _statusTimer?.cancel();
    }
  }

  Future<void> _swapMatchedFood(int index) async {
    final all = await ref
        .read(nutritionRepositoryProvider)
        .searchLocalFoods('');
    if (!mounted) return;
    final picked = await showModalBottomSheet<FoodsTableData>(
      context: context,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(ZunoSpacing.s16),
        child: ListView(
          children: <Widget>[
            Text(
              'SWAP DATABASE MATCH',
              style: ZunoTextStyles.headingLarge(ZunoColors.of(ctx).text),
            ),
            const SizedBox(height: ZunoSpacing.s12),
            for (final f in all.take(20))
              Padding(
                padding: const EdgeInsets.only(bottom: ZunoSpacing.s8),
                child: ZunoButton(
                  label: '${f.name} (${f.cookingMethod})',
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () => Navigator.pop(ctx, f),
                ),
              ),
          ],
        ),
      ),
    );
    if (picked != null && mounted) {
      setState(() {
        _items[index] = _items[index].copyWith(matchedFood: picked);
      });
    }
  }

  Future<void> _confirmAndLog() async {
    final repo = ref.read(nutritionRepositoryProvider);
    for (final item in _items) {
      if (item.matchedFood == null) continue;
      await repo.logFoodItem(
        loggedOn: widget.dateIso,
        mealType: _mealType,
        food: item.matchedFood!,
        grams: item.estimatedGrams,
        isEstimate: true,
        confidence: item.confidence,
      );
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    var totalKcal = 0.0;
    for (final item in _items) {
      if (item.matchedFood != null) {
        totalKcal +=
            item.matchedFood!.kcalPer100g * (item.estimatedGrams / 100.0);
      }
    }

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'PHOTO ESTIMATE',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(ZunoSpacing.s16),
        children: <Widget>[
          ZunoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'ESTIMATE NOTICE',
                  style: ZunoTextStyles.labelMono(colors.caution),
                ),
                const SizedBox(height: ZunoSpacing.s4),
                Text(
                  'EXIF data is stripped on-device. AI names each item and grams; calories come from your food database. Cap: 5 photos/day. Photos auto-delete after 7 days.',
                  style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s12),
          Row(
            children: <Widget>[
              Expanded(
                child: ZunoButton(
                  label: 'CAMERA',
                  onPressed: _analyzing
                      ? null
                      : () => _pick(ImageSource.camera),
                ),
              ),
              const SizedBox(width: ZunoSpacing.s8),
              Expanded(
                child: ZunoButton(
                  label: 'GALLERY',
                  variant: ZunoButtonVariant.secondary,
                  onPressed: _analyzing
                      ? null
                      : () => _pick(ImageSource.gallery),
                ),
              ),
            ],
          ),
          if (_analyzing) ...<Widget>[
            const SizedBox(height: ZunoSpacing.s24),
            ZunoCard(
              child: Row(
                children: <Widget>[
                  const UnoMascot(expression: UnoExpression.thinking, size: 56),
                  const SizedBox(width: ZunoSpacing.s16),
                  Expanded(
                    child: Text(
                      _statusLines[_statusIdx],
                      style: ZunoTextStyles.headingMedium(colors.text),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (_error != null) ...<Widget>[
            const SizedBox(height: ZunoSpacing.s16),
            ZunoCard(
              child: Row(
                children: <Widget>[
                  const UnoMascot(expression: UnoExpression.sorry, size: 48),
                  const SizedBox(width: ZunoSpacing.s12),
                  Expanded(
                    child: Text(
                      _error!,
                      style: ZunoTextStyles.bodyMedium(colors.accentText),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (_items.isNotEmpty) ...<Widget>[
            const SizedBox(height: ZunoSpacing.s16),
            Text(
              'REVIEW ESTIMATE (${totalKcal.round()} KCAL TOTAL)',
              style: ZunoTextStyles.headingLarge(colors.text),
            ),
            const SizedBox(height: ZunoSpacing.s8),
            Wrap(
              spacing: ZunoSpacing.s8,
              children: <Widget>[
                for (final m in const <String>[
                  'breakfast',
                  'lunch',
                  'dinner',
                  'snack',
                ])
                  ZunoButton(
                    label: m.toUpperCase(),
                    fullWidth: false,
                    variant: _mealType == m
                        ? ZunoButtonVariant.primary
                        : ZunoButtonVariant.secondary,
                    onPressed: () => setState(() => _mealType = m),
                  ),
              ],
            ),
            const SizedBox(height: ZunoSpacing.s12),
            for (var i = 0; i < _items.length; i++) ...<Widget>[
              _EstimatedItemCard(
                item: _items[i],
                onGramsChanged: (g) => setState(() {
                  _items[i] = _items[i].copyWith(estimatedGrams: g);
                }),
                onSwap: () => _swapMatchedFood(i),
              ),
              const SizedBox(height: ZunoSpacing.s8),
            ],
            const SizedBox(height: ZunoSpacing.s12),
            ZunoButton(
              label: 'CONFIRM & LOG ESTIMATE',
              onPressed: _confirmAndLog,
            ),
          ],
        ],
      ),
    );
  }
}

final class _EstimatedItemCard extends StatelessWidget {
  const _EstimatedItemCard({
    required this.item,
    required this.onGramsChanged,
    required this.onSwap,
  });

  final EstimatedPlateItem item;
  final ValueChanged<double> onGramsChanged;
  final VoidCallback onSwap;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final food = item.matchedFood;
    final factor = item.estimatedGrams / 100.0;
    final kcal = food != null ? (food.kcalPer100g * factor).round() : 0;
    final isLow = item.confidence == 'low';

    return ZunoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Text(
                  food?.name ?? item.detectedName,
                  style: ZunoTextStyles.headingMedium(colors.text),
                ),
              ),
              Text(
                '${item.confidence.toUpperCase()} CONF',
                style: ZunoTextStyles.labelMono(
                  isLow ? colors.caution : colors.positive,
                ),
              ),
            ],
          ),
          Text(
            'Detected: ${item.detectedName} (${item.cookingMethod}) -> $kcal kcal at ${item.estimatedGrams.round()}g',
            style: ZunoTextStyles.bodyMedium(colors.textSecondary),
          ),
          Slider(
            value: item.estimatedGrams.clamp(10, 600),
            min: 10,
            max: 600,
            activeColor: isLow ? colors.caution : colors.accent,
            onChanged: onGramsChanged,
          ),
          ZunoButton(
            label: 'SWAP FOOD MATCH',
            variant: ZunoButtonVariant.secondary,
            onPressed: onSwap,
          ),
        ],
      ),
    );
  }
}
