import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/exercise_equipment_icon.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/workout_repository.dart';

/// Edit a workout routine day: rename the day, edit sets, rep range, and rest
/// timer inline on every exercise, reorder exercises, swap, or add new ones.
final class PlanDayEditorScreen extends ConsumerStatefulWidget {
  const PlanDayEditorScreen({super.key, required this.planDayId});

  final String planDayId;

  @override
  ConsumerState<PlanDayEditorScreen> createState() =>
      _PlanDayEditorScreenState();
}

final class _PlanDayEditorScreenState
    extends ConsumerState<PlanDayEditorScreen> {
  PlanDaysTableData? _day;
  List<(PlanExercisesTableData, ExercisesTableData?)> _rows =
      const <(PlanExercisesTableData, ExercisesTableData?)>[];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(workoutRepositoryProvider);
    final day = await repo.getPlanDayById(widget.planDayId);
    final items = await repo.getPlanExercises(widget.planDayId);
    final merged = <(PlanExercisesTableData, ExercisesTableData?)>[];
    for (final p in items) {
      merged.add((p, await repo.getExerciseBySlug(p.exerciseSlug)));
    }
    if (mounted) {
      setState(() {
        _day = day;
        _rows = merged;
        _loading = false;
      });
    }
  }

  Future<void> _renameDay() async {
    final ctrl = TextEditingController(text: _day?.name ?? '');
    final newName = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Rename Workout Day'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Workout name',
            hintText: 'e.g. Push Day, Upper Body',
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (newName != null && newName.isNotEmpty) {
      await ref
          .read(workoutRepositoryProvider)
          .renamePlanDay(widget.planDayId, newName);
      await _load();
    }
  }

  Future<void> _updateTargets(
    PlanExercisesTableData item, {
    int? sets,
    int? repMin,
    int? repMax,
    int? restSec,
  }) async {
    unawaited(HapticFeedback.selectionClick());
    final nextMin = (repMin ?? item.targetRepMin).clamp(1, 50);
    final nextMax = (repMax ?? item.targetRepMax).clamp(nextMin, 60);
    await ref
        .read(workoutRepositoryProvider)
        .updatePlanExercise(
          planExerciseId: item.id,
          targetSets: sets ?? item.targetSets,
          repMin: nextMin,
          repMax: nextMax,
          restSec: restSec ?? item.restSec,
        );
    await _load();
  }

  Future<void> _moveRow(int index, int delta) async {
    final target = index + delta;
    if (target < 0 || target >= _rows.length) return;
    unawaited(HapticFeedback.selectionClick());
    final ids = _rows.map((r) => r.$1.id).toList();
    final moved = ids.removeAt(index);
    ids.insert(target, moved);
    await ref.read(workoutRepositoryProvider).reorderPlanExercises(ids);
    await _load();
  }

  Future<void> _pickAndAddExercise() async {
    final repo = ref.read(workoutRepositoryProvider);
    final all = await repo.listExercises();
    if (!mounted) return;
    final picked = await showModalBottomSheet<ExercisesTableData>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) =>
          ExercisePickerSheet(exercises: all, title: 'Add Exercise'),
    );
    if (picked != null) {
      await repo.addExerciseToPlanDay(
        planDayId: widget.planDayId,
        exerciseSlug: picked.slug,
        repMin: picked.defaultRepMin,
        repMax: picked.defaultRepMax,
      );
      await _load();
    }
  }

  Future<void> _swapExercise(
    PlanExercisesTableData item,
    ExercisesTableData? current,
  ) async {
    final repo = ref.read(workoutRepositoryProvider);
    final swaps = <ExercisesTableData>[];
    if (current != null) {
      final rawSlugs = (jsonDecode(current.swapSlugsJson) as List<Object?>).map(
        (e) => e.toString(),
      );
      for (final s in rawSlugs) {
        final found = await repo.getExerciseBySlug(s);
        if (found != null) swaps.add(found);
      }
      final sameMuscle = await repo.listExercises(
        primaryMuscle: current.primaryMuscle,
      );
      for (final ex in sameMuscle) {
        if (ex.slug != current.slug && !swaps.any((s) => s.slug == ex.slug)) {
          swaps.add(ex);
        }
      }
    }
    if (!mounted) return;
    final picked = await showModalBottomSheet<ExercisesTableData>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) =>
          ExercisePickerSheet(exercises: swaps, title: 'Swap Exercise'),
    );
    if (picked != null) {
      await repo.swapPlanExercise(item.id, picked.slug);
      await _load();
    }
  }

  String _formatRest(int sec) {
    final m = sec ~/ 60;
    final s = sec % 60;
    if (m == 0) return '${s}s';
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: GestureDetector(
          onTap: _renameDay,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Flexible(
                child: Text(
                  _day?.name ?? 'Edit Workout',
                  overflow: TextOverflow.ellipsis,
                  style: ZunoTextStyles.headingLarge(colors.text),
                ),
              ),
              const SizedBox(width: 6),
              Icon(Icons.edit_rounded, size: 18, color: colors.textSecondary),
            ],
          ),
        ),
      ),
      body: _loading
          ? const Center(child: DotScanner())
          : Column(
              children: <Widget>[
                Expanded(
                  child: _rows.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(ZunoSpacing.s24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Icon(
                                  Icons.fitness_center_rounded,
                                  size: 42,
                                  color: colors.textSecondary,
                                ),
                                const SizedBox(height: ZunoSpacing.s12),
                                Text(
                                  'No exercises in this day yet',
                                  style: ZunoTextStyles.headingMedium(
                                    colors.text,
                                  ),
                                ),
                                const SizedBox(height: ZunoSpacing.s4),
                                Text(
                                  'Tap Add Exercise below to build your routine.',
                                  textAlign: TextAlign.center,
                                  style: ZunoTextStyles.bodyMedium(
                                    colors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(
                            ZunoSpacing.s16,
                            ZunoSpacing.s16,
                            ZunoSpacing.s16,
                            24,
                          ),
                          itemCount: _rows.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: ZunoSpacing.s12),
                          itemBuilder: (context, index) {
                            final (planEx, catalog) = _rows[index];
                            return ZunoCard(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      ExerciseEquipmentIcon(
                                        slug: planEx.exerciseSlug,
                                        equipment:
                                            catalog?.equipment ?? 'barbell',
                                        size: 40,
                                      ),
                                      const SizedBox(width: ZunoSpacing.s12),
                                      Expanded(
                                        child: GestureDetector(
                                          behavior: HitTestBehavior.opaque,
                                          onTap: () => context.push(
                                            '/exercises/${planEx.exerciseSlug}',
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Text(
                                                catalog?.name ??
                                                    planEx.exerciseSlug,
                                                style:
                                                    ZunoTextStyles.headingMedium(
                                                      colors.text,
                                                    ),
                                              ),
                                              if (catalog != null)
                                                Text(
                                                  '${catalog.primaryMuscle[0].toUpperCase()}${catalog.primaryMuscle.substring(1)}  •  ${catalog.equipment[0].toUpperCase()}${catalog.equipment.substring(1)}',
                                                  style:
                                                      ZunoTextStyles.bodyMedium(
                                                        colors.textSecondary,
                                                      ).copyWith(
                                                        fontSize: 12.5,
                                                      ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      // Reorder arrows
                                      IconButton(
                                        icon: Icon(
                                          Icons.arrow_upward_rounded,
                                          size: 18,
                                          color: index > 0
                                              ? colors.textSecondary
                                              : colors.line,
                                        ),
                                        constraints: const BoxConstraints(
                                          minWidth: 34,
                                          minHeight: 34,
                                        ),
                                        padding: EdgeInsets.zero,
                                        onPressed: index > 0
                                            ? () => _moveRow(index, -1)
                                            : null,
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          Icons.arrow_downward_rounded,
                                          size: 18,
                                          color: index < _rows.length - 1
                                              ? colors.textSecondary
                                              : colors.line,
                                        ),
                                        constraints: const BoxConstraints(
                                          minWidth: 34,
                                          minHeight: 34,
                                        ),
                                        padding: EdgeInsets.zero,
                                        onPressed: index < _rows.length - 1
                                            ? () => _moveRow(index, 1)
                                            : null,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: ZunoSpacing.s12),
                                  // Inline editable steppers: Sets, Min Reps, Max Reps, Rest
                                  Row(
                                    children: <Widget>[
                                      Expanded(
                                        child: _StepperBox(
                                          label: 'Sets',
                                          valueText: '${planEx.targetSets}',
                                          onMinus: () => _updateTargets(
                                            planEx,
                                            sets: (planEx.targetSets - 1).clamp(
                                              1,
                                              20,
                                            ),
                                          ),
                                          onPlus: () => _updateTargets(
                                            planEx,
                                            sets: (planEx.targetSets + 1).clamp(
                                              1,
                                              20,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: ZunoSpacing.s8),
                                      Expanded(
                                        child: _StepperBox(
                                          label: 'Min Reps',
                                          valueText: '${planEx.targetRepMin}',
                                          onMinus: () => _updateTargets(
                                            planEx,
                                            repMin: (planEx.targetRepMin - 1)
                                                .clamp(1, 50),
                                          ),
                                          onPlus: () => _updateTargets(
                                            planEx,
                                            repMin: (planEx.targetRepMin + 1)
                                                .clamp(1, 50),
                                            repMax:
                                                planEx.targetRepMax <
                                                    planEx.targetRepMin + 1
                                                ? planEx.targetRepMin + 1
                                                : planEx.targetRepMax,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: ZunoSpacing.s8),
                                  Row(
                                    children: <Widget>[
                                      Expanded(
                                        child: _StepperBox(
                                          label: 'Max Reps',
                                          valueText: '${planEx.targetRepMax}',
                                          onMinus: () => _updateTargets(
                                            planEx,
                                            repMax: (planEx.targetRepMax - 1)
                                                .clamp(planEx.targetRepMin, 60),
                                          ),
                                          onPlus: () => _updateTargets(
                                            planEx,
                                            repMax: (planEx.targetRepMax + 1)
                                                .clamp(planEx.targetRepMin, 60),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: ZunoSpacing.s8),
                                      Expanded(
                                        child: _StepperBox(
                                          label: 'Rest',
                                          valueText: _formatRest(
                                            planEx.restSec,
                                          ),
                                          onMinus: () => _updateTargets(
                                            planEx,
                                            restSec: (planEx.restSec - 15)
                                                .clamp(30, 600),
                                          ),
                                          onPlus: () => _updateTargets(
                                            planEx,
                                            restSec: (planEx.restSec + 15)
                                                .clamp(30, 600),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: ZunoSpacing.s12),
                                  Row(
                                    children: <Widget>[
                                      Expanded(
                                        child: ZunoButton(
                                          label: 'Swap',
                                          icon: Icons.swap_horiz_rounded,
                                          compact: true,
                                          variant: ZunoButtonVariant.secondary,
                                          onPressed: () =>
                                              _swapExercise(planEx, catalog),
                                        ),
                                      ),
                                      const SizedBox(width: ZunoSpacing.s8),
                                      Expanded(
                                        child: ZunoButton(
                                          label: 'Guide',
                                          icon: Icons.info_outline_rounded,
                                          compact: true,
                                          variant: ZunoButtonVariant.secondary,
                                          onPressed: () => context.push(
                                            '/exercises/${planEx.exerciseSlug}',
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: ZunoSpacing.s8),
                                      ZunoButton(
                                        label: 'Remove',
                                        compact: true,
                                        fullWidth: false,
                                        variant: ZunoButtonVariant.text,
                                        onPressed: () async {
                                          await ref
                                              .read(workoutRepositoryProvider)
                                              .removePlanExercise(planEx.id);
                                          await _load();
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      ZunoSpacing.s16,
                      ZunoSpacing.s8,
                      ZunoSpacing.s16,
                      ZunoSpacing.s16,
                    ),
                    child: ZunoButton(
                      label: 'Add Exercise',
                      icon: Icons.add_rounded,
                      onPressed: _pickAndAddExercise,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

final class _StepperBox extends StatelessWidget {
  const _StepperBox({
    required this.label,
    required this.valueText,
    required this.onMinus,
    required this.onPlus,
  });

  final String label;
  final String valueText;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: colors.surface2,
        borderRadius: ZunoRadius.smBorder,
        border: Border.all(color: colors.line),
      ),
      child: Column(
        children: <Widget>[
          Text(
            label,
            style: ZunoTextStyles.bodyMedium(colors.textSecondary)
                .copyWith(fontSize: 11.5),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              _TinyStepBtn(icon: Icons.remove_rounded, onTap: onMinus),
              Text(valueText, style: ZunoTextStyles.headingMedium(colors.text)),
              _TinyStepBtn(icon: Icons.add_rounded, onTap: onPlus),
            ],
          ),
        ],
      ),
    );
  }
}

final class _TinyStepBtn extends StatelessWidget {
  const _TinyStepBtn({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: colors.surface1,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: colors.line),
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: 17, color: colors.text),
      ),
    );
  }
}

/// Reusable searchable exercise picker modal used by PlanDayEditorScreen and
/// SessionChecklistScreen (mid-workout "+ Add Exercise").
final class ExercisePickerSheet extends StatefulWidget {
  const ExercisePickerSheet({
    super.key,
    required this.exercises,
    required this.title,
  });

  final List<ExercisesTableData> exercises;
  final String title;

  @override
  State<ExercisePickerSheet> createState() => _ExercisePickerSheetState();
}

final class _ExercisePickerSheetState extends State<ExercisePickerSheet> {
  String _query = '';
  String _muscleFilter = 'all';

  static const List<String> _muscles = <String>[
    'all',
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
  ];

  String _cap(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final filtered = widget.exercises.where((e) {
      final matchesMuscle =
          _muscleFilter == 'all' || e.primaryMuscle == _muscleFilter;
      if (!matchesMuscle) return false;
      if (_query.isEmpty) return true;
      return e.name.toLowerCase().contains(_query) ||
          e.primaryMuscle.toLowerCase().contains(_query) ||
          e.equipment.toLowerCase().contains(_query);
    }).toList();

    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.78,
      child: Padding(
        padding: const EdgeInsets.all(ZunoSpacing.s16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(widget.title, style: ZunoTextStyles.headingLarge(colors.text)),
            const SizedBox(height: ZunoSpacing.s12),
            TextField(
              onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
              decoration: InputDecoration(
                hintText: 'Search by exercise or muscle...',
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: colors.textSecondary,
                  size: 20,
                ),
              ),
            ),
            const SizedBox(height: ZunoSpacing.s8),
            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _muscles.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: ZunoSpacing.s8),
                itemBuilder: (_, i) {
                  final m = _muscles[i];
                  return ZunoPillChip(
                    label: m == 'all' ? 'All' : _cap(m),
                    selected: _muscleFilter == m,
                    onTap: () => setState(() => _muscleFilter = m),
                  );
                },
              ),
            ),
            const SizedBox(height: ZunoSpacing.s12),
            Expanded(
              child: ListView.separated(
                itemCount: filtered.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: ZunoSpacing.s8),
                itemBuilder: (ctx, i) {
                  final e = filtered[i];
                  return ZunoCard(
                    padding: const EdgeInsets.all(ZunoSpacing.s12),
                    onTap: () => Navigator.pop(ctx, e),
                    child: Row(
                      children: <Widget>[
                        ExerciseEquipmentIcon(
                          slug: e.slug,
                          equipment: e.equipment,
                          size: 40,
                        ),
                        const SizedBox(width: ZunoSpacing.s12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                e.name,
                                style: ZunoTextStyles.bodyLarge(colors.text)
                                    .copyWith(fontWeight: FontWeight.w600),
                              ),
                              Text(
                                '${_cap(e.primaryMuscle)}  •  ${_cap(e.equipment)}  •  ${e.defaultRepMin}-${e.defaultRepMax} reps',
                                style: ZunoTextStyles.bodyMedium(
                                  colors.textSecondary,
                                ).copyWith(fontSize: 12.5),
                              ),
                            ],
                          ),
                        ),
                        if (e.isBestPick)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: colors.accent.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Top Pick',
                              style:
                                  ZunoTextStyles.bodyMedium(colors.accentText)
                                      .copyWith(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                      ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
