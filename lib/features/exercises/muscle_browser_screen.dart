import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_body_map.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/workout_repository.dart';

/// Muscle browser with live body map highlight, Most Known / Best Picks / All
/// filters, and equipment filter (docs/spec/01-product.md).
final class MuscleBrowserScreen extends ConsumerStatefulWidget {
  const MuscleBrowserScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<MuscleBrowserScreen> createState() =>
      _MuscleBrowserScreenState();
}

final class _MuscleBrowserScreenState
    extends ConsumerState<MuscleBrowserScreen> {
  static const List<String> _muscles = <String>[
    'chest',
    'back',
    'shoulders',
    'biceps',
    'triceps',
    'quads',
    'hamstrings',
    'glutes',
    'calves',
    'abs',
    'forearms',
  ];

  static const List<String> _equipmentOptions = <String>[
    'all',
    'barbell',
    'dumbbell',
    'machine',
    'cable',
    'bodyweight',
    'smith',
  ];

  String _selectedMuscle = 'chest';
  String _selectedEquipment = 'all';
  int _tab = 0; // 0 = Most Known, 1 = Best Picks, 2 = All
  List<ExercisesTableData> _items = const <ExercisesTableData>[];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final list = await ref
        .read(workoutRepositoryProvider)
        .listExercises(
          primaryMuscle: _selectedMuscle,
          equipment: _selectedEquipment == 'all' ? null : _selectedEquipment,
          mostKnownOnly: _tab == 0,
          bestPickOnly: _tab == 1,
        );
    if (mounted) {
      setState(() {
        _items = list;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'MUSCLE BROWSER',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(ZunoSpacing.s16),
            child: ZunoCard(
              child: Row(
                children: <Widget>[
                  DotBodyMap(primaryMuscle: _selectedMuscle, pitch: 5),
                  const SizedBox(width: ZunoSpacing.s16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          _selectedMuscle.toUpperCase(),
                          style: ZunoTextStyles.headingLarge(colors.text),
                        ),
                        const SizedBox(height: ZunoSpacing.s4),
                        Text(
                          '${_items.length} movements shown',
                          style: ZunoTextStyles.labelMono(colors.textSecondary),
                        ),
                        const SizedBox(height: ZunoSpacing.s8),
                        Wrap(
                          spacing: ZunoSpacing.s4,
                          runSpacing: ZunoSpacing.s4,
                          children: <Widget>[
                            for (final entry in <(int, String)>[
                              (0, 'KNOWN'),
                              (1, 'BEST'),
                              (2, 'ALL'),
                            ])
                              ZunoButton(
                                label: entry.$2,
                                fullWidth: false,
                                variant: _tab == entry.$1
                                    ? ZunoButtonVariant.primary
                                    : ZunoButtonVariant.secondary,
                                onPressed: () {
                                  setState(() => _tab = entry.$1);
                                  _load();
                                },
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: ZunoSpacing.s16),
              itemCount: _muscles.length,
              separatorBuilder: (_, _) => const SizedBox(width: ZunoSpacing.s8),
              itemBuilder: (ctx, i) {
                final m = _muscles[i];
                return ZunoButton(
                  label: m.toUpperCase(),
                  fullWidth: false,
                  variant: _selectedMuscle == m
                      ? ZunoButtonVariant.primary
                      : ZunoButtonVariant.secondary,
                  onPressed: () {
                    setState(() => _selectedMuscle = m);
                    _load();
                  },
                );
              },
            ),
          ),
          const SizedBox(height: ZunoSpacing.s8),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: ZunoSpacing.s16),
              itemCount: _equipmentOptions.length,
              separatorBuilder: (_, _) => const SizedBox(width: ZunoSpacing.s8),
              itemBuilder: (ctx, i) {
                final eq = _equipmentOptions[i];
                return ZunoButton(
                  label: eq.toUpperCase(),
                  fullWidth: false,
                  variant: _selectedEquipment == eq
                      ? ZunoButtonVariant.primary
                      : ZunoButtonVariant.text,
                  onPressed: () {
                    setState(() => _selectedEquipment = eq);
                    _load();
                  },
                );
              },
            ),
          ),
          const SizedBox(height: ZunoSpacing.s8),
          Expanded(
            child: _loading
                ? const Center(child: DotScanner())
                : ListView.separated(
                    padding: const EdgeInsets.all(ZunoSpacing.s16),
                    itemCount: _items.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: ZunoSpacing.s8),
                    itemBuilder: (ctx, i) {
                      final ex = _items[i];
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => context.push('/exercises/${ex.slug}'),
                        child: ZunoCard(
                          padding: const EdgeInsets.all(ZunoSpacing.s12),
                          child: Row(
                            children: <Widget>[
                              DotBodyMap(
                                primaryMuscle: ex.primaryMuscle,
                                pitch: 3,
                                heroTag: 'bodymap.${ex.slug}',
                              ),
                              const SizedBox(width: ZunoSpacing.s12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      ex.name,
                                      style: ZunoTextStyles.headingMedium(
                                        colors.text,
                                      ),
                                    ),
                                    Text(
                                      '${ex.equipment.toUpperCase()} / ${ex.movementType.toUpperCase()} / ${ex.defaultRepMin}-${ex.defaultRepMax} REPS',
                                      style: ZunoTextStyles.labelMono(
                                        colors.textSecondary,
                                      ),
                                    ),
                                  ],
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
