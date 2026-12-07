import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/workout_repository.dart';

/// Edit exercises in a split day: add, swap for equivalent, or remove.
final class PlanDayEditorScreen extends ConsumerStatefulWidget {
  const PlanDayEditorScreen({super.key, required this.planDayId});

  final String planDayId;

  @override
  ConsumerState<PlanDayEditorScreen> createState() =>
      _PlanDayEditorScreenState();
}

final class _PlanDayEditorScreenState
    extends ConsumerState<PlanDayEditorScreen> {
  List<(PlanExercisesTableData, ExercisesTableData?)> _rows =
      const <(PlanExercisesTableData, ExercisesTableData?)>[];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final repo = ref.read(workoutRepositoryProvider);
    final items = await repo.getPlanExercises(widget.planDayId);
    final merged = <(PlanExercisesTableData, ExercisesTableData?)>[];
    for (final p in items) {
      merged.add((p, await repo.getExerciseBySlug(p.exerciseSlug)));
    }
    if (mounted) {
      setState(() {
        _rows = merged;
        _loading = false;
      });
    }
  }

  Future<void> _pickAndAddExercise() async {
    final repo = ref.read(workoutRepositoryProvider);
    final all = await repo.listExercises();
    if (!mounted) return;
    final picked = await showModalBottomSheet<ExercisesTableData>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) =>
          _ExercisePickerSheet(exercises: all, title: 'ADD EXERCISE'),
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
          _ExercisePickerSheet(exercises: swaps, title: 'SWAP EQUIVALENT'),
    );
    if (picked != null) {
      await repo.swapPlanExercise(item.id, picked.slug);
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'EDIT DAY',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: _loading
          ? const Center(child: DotScanner())
          : Column(
              children: <Widget>[
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(ZunoSpacing.s16),
                    itemCount: _rows.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: ZunoSpacing.s12),
                    itemBuilder: (context, index) {
                      final (planEx, catalog) = _rows[index];
                      return ZunoCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => context.push(
                                '/exercises/${planEx.exerciseSlug}',
                              ),
                              child: Text(
                                catalog?.name ?? planEx.exerciseSlug,
                                style: ZunoTextStyles.headingMedium(
                                  colors.text,
                                ),
                              ),
                            ),
                            const SizedBox(height: ZunoSpacing.s4),
                            Text(
                              '${planEx.targetSets} x ${planEx.targetRepMin} to ${planEx.targetRepMax}  /  REST ${planEx.restSec}s',
                              style: ZunoTextStyles.labelMono(
                                colors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: ZunoSpacing.s12),
                            Row(
                              children: <Widget>[
                                Expanded(
                                  child: ZunoButton(
                                    label: 'SWAP',
                                    variant: ZunoButtonVariant.secondary,
                                    onPressed: () =>
                                        _swapExercise(planEx, catalog),
                                  ),
                                ),
                                const SizedBox(width: ZunoSpacing.s8),
                                Expanded(
                                  child: ZunoButton(
                                    label: 'REMOVE',
                                    variant: ZunoButtonVariant.text,
                                    onPressed: () async {
                                      await ref
                                          .read(workoutRepositoryProvider)
                                          .removePlanExercise(planEx.id);
                                      await _load();
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(ZunoSpacing.s16),
                  child: ZunoButton(
                    label: 'ADD EXERCISE',
                    onPressed: _pickAndAddExercise,
                  ),
                ),
              ],
            ),
    );
  }
}

final class _ExercisePickerSheet extends StatefulWidget {
  const _ExercisePickerSheet({required this.exercises, required this.title});

  final List<ExercisesTableData> exercises;
  final String title;

  @override
  State<_ExercisePickerSheet> createState() => _ExercisePickerSheetState();
}

final class _ExercisePickerSheetState extends State<_ExercisePickerSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final filtered = widget.exercises.where((e) {
      if (_query.isEmpty) return true;
      return e.name.toLowerCase().contains(_query) ||
          e.primaryMuscle.toLowerCase().contains(_query);
    }).toList();

    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.72,
      child: Padding(
        padding: const EdgeInsets.all(ZunoSpacing.s16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(widget.title, style: ZunoTextStyles.headingLarge(colors.text)),
            const SizedBox(height: ZunoSpacing.s12),
            TextField(
              onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
              decoration: const InputDecoration(labelText: 'FILTER EXERCISES'),
            ),
            const SizedBox(height: ZunoSpacing.s12),
            Expanded(
              child: ListView.separated(
                itemCount: filtered.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: ZunoSpacing.s8),
                itemBuilder: (ctx, i) {
                  final e = filtered[i];
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => Navigator.pop(ctx, e),
                    child: ZunoCard(
                      padding: const EdgeInsets.all(ZunoSpacing.s12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  e.name,
                                  style: ZunoTextStyles.bodyLarge(colors.text),
                                ),
                                Text(
                                  '${e.primaryMuscle.toUpperCase()} / ${e.equipment.toUpperCase()}',
                                  style: ZunoTextStyles.labelMono(
                                    colors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (e.isBestPick)
                            Text(
                              'BEST',
                              style: ZunoTextStyles.labelMono(
                                colors.accentText,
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
      ),
    );
  }
}
