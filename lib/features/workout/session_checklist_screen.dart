import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/exercise_equipment_icon.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/rest_timer_state.dart';
import 'package:zuno/features/planner/day_editor_screen.dart';
import 'package:zuno/features/workout/rest_timer_controller.dart';

/// Hevy-style live workout checklist:
/// - Live workout elapsed clock, completed sets count, and total weight lifted
/// - Tap any exercise in any order; done exercises sink to the bottom cleanly
/// - Edit sets/reps/rest mid-workout, swap busy machines, or add new exercises
final class SessionChecklistScreen extends ConsumerStatefulWidget {
  const SessionChecklistScreen({super.key, required this.sessionId});

  final String sessionId;

  @override
  ConsumerState<SessionChecklistScreen> createState() =>
      _SessionChecklistScreenState();
}

final class _SessionChecklistScreenState
    extends ConsumerState<SessionChecklistScreen>
    with WidgetsBindingObserver {
  WorkoutSessionsTableData? _session;
  List<SessionExercisesTableData> _exercises =
      const <SessionExercisesTableData>[];
  Map<String, List<SetsTableData>> _setsByExercise =
      const <String, List<SetsTableData>>{};
  Map<String, ExercisesTableData> _catalogBySlug =
      const <String, ExercisesTableData>{};
  bool _showWarmup = true;
  bool _loading = true;
  Timer? _clockTick;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
    _clockTick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final ctrl = ref.read(restTimerProvider.notifier);
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      unawaited(ctrl.onAppBackgrounded());
    } else if (state == AppLifecycleState.resumed) {
      unawaited(ctrl.hideOverlay());
    }
  }

  @override
  void dispose() {
    _clockTick?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _load() async {
    final repo = ref.read(sessionRepositoryProvider);
    final s = await repo.getSession(widget.sessionId);
    final ex = await repo.getSessionExercises(widget.sessionId);
    final setsMap = <String, List<SetsTableData>>{};
    final catalogMap = <String, ExercisesTableData>{};
    final wRepo = ref.read(workoutRepositoryProvider);
    for (final item in ex) {
      setsMap[item.id] = await repo.getSetsForExercise(item.id);
      final cat = await wRepo.getExerciseBySlug(item.exerciseSlug);
      if (cat != null) catalogMap[item.exerciseSlug] = cat;
    }
    if (mounted) {
      setState(() {
        _session = s;
        _exercises = ex;
        _setsByExercise = setsMap;
        _catalogBySlug = catalogMap;
        _loading = false;
      });
    }
  }

  Future<void> _addExerciseMidWorkout() async {
    final all = await ref.read(workoutRepositoryProvider).listExercises();
    if (!mounted) return;
    final picked = await showModalBottomSheet<ExercisesTableData>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) =>
          ExercisePickerSheet(exercises: all, title: 'Add Exercise to Workout'),
    );
    if (picked == null) return;
    final newExId = await ref
        .read(sessionRepositoryProvider)
        .addExerciseToSession(sessionId: widget.sessionId, exercise: picked);
    await _load();
    if (mounted) {
      await context.push('/workout/${widget.sessionId}/exercise/$newExId');
      await _load();
    }
  }

  Future<void> _swapEquipment(SessionExercisesTableData item) async {
    final wRepo = ref.read(workoutRepositoryProvider);
    final current = await wRepo.getExerciseBySlug(item.exerciseSlug);
    final options = await wRepo.listExercises(
      primaryMuscle: current?.primaryMuscle,
    );
    if (!mounted) return;
    final picked = await showModalBottomSheet<ExercisesTableData>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) =>
          ExercisePickerSheet(exercises: options, title: 'Swap Exercise'),
    );
    if (picked != null) {
      await ref
          .read(sessionRepositoryProvider)
          .swapSessionExercise(item.id, picked);
      await _load();
    }
  }

  Future<void> _editTargets(SessionExercisesTableData item) async {
    final setsCtrl = TextEditingController(text: '${item.targetSets}');
    final minCtrl = TextEditingController(text: '${item.targetRepMin}');
    final maxCtrl = TextEditingController(text: '${item.targetRepMax}');
    final restCtrl = TextEditingController(text: '${item.restSec}');
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Edit ${item.exerciseNameSnapshot}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: setsCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Sets'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: restCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Rest (sec)'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: minCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Min Reps'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: maxCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Max Reps'),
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
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref
          .read(sessionRepositoryProvider)
          .updateSessionExerciseTargets(
            sessionExerciseId: item.id,
            targetSets: int.tryParse(setsCtrl.text) ?? item.targetSets,
            repMin: int.tryParse(minCtrl.text) ?? item.targetRepMin,
            repMax: int.tryParse(maxCtrl.text) ?? item.targetRepMax,
            restSec: int.tryParse(restCtrl.text) ?? item.restSec,
          );
      await _load();
    }
    setsCtrl.dispose();
    minCtrl.dispose();
    maxCtrl.dispose();
    restCtrl.dispose();
  }

  List<String> _warmupTipsFor(String sessionType) {
    return switch (sessionType) {
      'upper' => const <String>[
        '3 minutes of light arm circles or easy rowing.',
        '2 sets of 15 band pull-aparts or shoulder rolls.',
        '2 light warm-up sets on your first exercise before heavy weight.',
      ],
      'lower' => const <String>[
        '3 minutes of brisk walking or easy cycling.',
        '10 bodyweight squats and 10 hip hinges to loosen up.',
        '2 light warm-up sets before your first heavy leg exercise.',
      ],
      _ => const <String>[
        '3 minutes of light movement to warm up your joints.',
        '2 light warm-up sets before your first heavy exercise.',
      ],
    };
  }

  String _formatElapsed(DateTime? startedAt) {
    if (startedAt == null) return '00:00';
    final sec = DateTime.now().difference(startedAt).inSeconds.clamp(0, 35999);
    final m = (sec ~/ 60).toString().padLeft(2, '0');
    final s = (sec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final timerState = ref.watch(restTimerProvider);
    if (_loading) {
      return const Scaffold(body: Center(child: DotScanner()));
    }

    final ordered = <SessionExercisesTableData>[
      ..._exercises.where((e) => e.status != 'done' && e.status != 'skipped'),
      ..._exercises.where((e) => e.status == 'done' || e.status == 'skipped'),
    ];

    var completedSetsTotal = 0;
    var plannedSetsTotal = 0;
    var totalVolumeKg = 0.0;
    for (final ex in _exercises) {
      plannedSetsTotal += ex.targetSets;
      final sets = _setsByExercise[ex.id] ?? const <SetsTableData>[];
      for (final s in sets) {
        if (!s.isWarmup) {
          completedSetsTotal++;
          totalVolumeKg += s.weightKg * s.reps;
        }
      }
    }

    final now = DateTime.now();
    final remSec = timerState.remainingSeconds(now);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          _session?.title ?? 'Workout',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: ZunoSpacing.s12),
            child: Center(
              child: ZunoButton(
                label: 'Finish',
                compact: true,
                fullWidth: false,
                onPressed: () async {
                  await ref.read(restTimerProvider.notifier).skip();
                  await ref
                      .read(sessionRepositoryProvider)
                      .finishSession(sessionId: widget.sessionId);
                  if (context.mounted) {
                    context.go('/workout/${widget.sessionId}/summary');
                  }
                },
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          // Hevy-style live stats strip
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: ZunoSpacing.s16,
              vertical: ZunoSpacing.s12,
            ),
            decoration: BoxDecoration(
              color: colors.surface1,
              border: Border(bottom: BorderSide(color: colors.line)),
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: _LiveStat(
                    label: 'Duration',
                    value: _formatElapsed(_session?.startedAt),
                    accent: true,
                  ),
                ),
                Expanded(
                  child: _LiveStat(
                    label: 'Volume',
                    value: '${totalVolumeKg.round()} kg',
                  ),
                ),
                Expanded(
                  child: _LiveStat(
                    label: 'Sets',
                    value: '$completedSetsTotal / $plannedSetsTotal',
                  ),
                ),
              ],
            ),
          ),
          // Active rest timer banner if running
          if (timerState.isActive)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: ZunoSpacing.s16,
                vertical: ZunoSpacing.s8,
              ),
              color: colors.accent.withValues(alpha: 0.14),
              child: Row(
                children: <Widget>[
                  Icon(Icons.timer_rounded, color: colors.accent, size: 20),
                  const SizedBox(width: ZunoSpacing.s8),
                  Text(
                    'Rest: ${RestTimerState.formatMmSs(remSec)}',
                    style: ZunoTextStyles.headingMedium(colors.accentText),
                  ),
                  const Spacer(),
                  ZunoPillChip(
                    label: '-30s',
                    selected: false,
                    onTap: () =>
                        ref.read(restTimerProvider.notifier).adjust(-30),
                  ),
                  const SizedBox(width: 6),
                  ZunoPillChip(
                    label: '+30s',
                    selected: false,
                    onTap: () =>
                        ref.read(restTimerProvider.notifier).adjust(30),
                  ),
                  const SizedBox(width: 6),
                  ZunoPillChip(
                    label: 'Skip',
                    selected: true,
                    onTap: () => ref.read(restTimerProvider.notifier).skip(),
                  ),
                ],
              ),
            ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                ZunoSpacing.s16,
                ZunoSpacing.s12,
                ZunoSpacing.s16,
                96,
              ),
              children: <Widget>[
                if (_showWarmup) ...<Widget>[
                  ZunoCard(
                    elevatedTone: true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                Icon(
                                  Icons.local_fire_department_rounded,
                                  color: colors.accent,
                                  size: 18,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'Quick Warm-up',
                                  style: ZunoTextStyles.headingMedium(
                                    colors.text,
                                  ),
                                ),
                              ],
                            ),
                            GestureDetector(
                              onTap: () => setState(() => _showWarmup = false),
                              child: Text(
                                'Hide',
                                style: ZunoTextStyles.bodyMedium(
                                  colors.accentText,
                                ).copyWith(fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: ZunoSpacing.s8),
                        for (final tip in _warmupTipsFor(
                          _session?.sessionType ?? 'full',
                        ))
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text(
                              '• $tip',
                              style: ZunoTextStyles.bodyMedium(
                                colors.textSecondary,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: ZunoSpacing.s12),
                ],
                if (ordered.isEmpty)
                  ZunoCard(
                    child: Column(
                      children: <Widget>[
                        Icon(
                          Icons.fitness_center_rounded,
                          size: 36,
                          color: colors.textSecondary,
                        ),
                        const SizedBox(height: ZunoSpacing.s8),
                        Text(
                          'Ready to start lifting?',
                          style: ZunoTextStyles.headingMedium(colors.text),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Tap Add Exercise below to log your first movement.',
                          textAlign: TextAlign.center,
                          style: ZunoTextStyles.bodyMedium(
                            colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                for (final item in ordered) ...<Widget>[
                  Builder(
                    builder: (context) {
                      final logged =
                          _setsByExercise[item.id] ?? const <SetsTableData>[];
                      final workingCount = logged
                          .where((s) => !s.isWarmup)
                          .length;
                      final isDone =
                          item.status == 'done' ||
                          workingCount >= item.targetSets;
                      return ZunoCard(
                        borderColor: isDone
                            ? colors.positive.withValues(alpha: 0.45)
                            : null,
                        onTap: () async {
                          await context.push(
                            '/workout/${widget.sessionId}/exercise/${item.id}',
                          );
                          await _load();
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                Stack(
                                  clipBehavior: Clip.none,
                                  children: <Widget>[
                                    ExerciseEquipmentIcon(
                                      slug: item.exerciseSlug,
                                      equipment:
                                          _catalogBySlug[item.exerciseSlug]
                                              ?.equipment ??
                                          'barbell',
                                      size: 42,
                                    ),
                                    if (isDone)
                                      Positioned(
                                        right: -4,
                                        bottom: -4,
                                        child: Container(
                                          width: 18,
                                          height: 18,
                                          decoration: BoxDecoration(
                                            color: colors.positive,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: colors.surface1,
                                              width: 1.5,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.check_rounded,
                                            size: 11,
                                            color: ZunoPalette.pureWhite,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(width: ZunoSpacing.s12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        item.exerciseNameSnapshot,
                                        style: ZunoTextStyles.headingMedium(
                                          colors.text,
                                        ),
                                      ),
                                      Text(
                                        '$workingCount of ${item.targetSets} sets done  •  ${item.targetRepMin}-${item.targetRepMax} reps',
                                        style: ZunoTextStyles.bodyMedium(
                                          isDone
                                              ? colors.positive
                                              : colors.textSecondary,
                                        ).copyWith(fontSize: 13),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  color: colors.textSecondary,
                                ),
                              ],
                            ),
                            const SizedBox(height: ZunoSpacing.s12),
                            Row(
                              children: <Widget>[
                                Expanded(
                                  child: ZunoButton(
                                    label: workingCount > 0
                                        ? 'Edit Sets'
                                        : 'Log Sets',
                                    icon: Icons.edit_note_rounded,
                                    compact: true,
                                    variant: workingCount > 0
                                        ? ZunoButtonVariant.secondary
                                        : ZunoButtonVariant.primary,
                                    onPressed: () async {
                                      await context.push(
                                        '/workout/${widget.sessionId}/exercise/${item.id}',
                                      );
                                      await _load();
                                    },
                                  ),
                                ),
                                const SizedBox(width: 6),
                                ZunoButton(
                                  label: 'Targets',
                                  compact: true,
                                  fullWidth: false,
                                  variant: ZunoButtonVariant.secondary,
                                  onPressed: () => _editTargets(item),
                                ),
                                const SizedBox(width: 6),
                                ZunoButton(
                                  label: 'Swap',
                                  compact: true,
                                  fullWidth: false,
                                  variant: ZunoButtonVariant.secondary,
                                  onPressed: () => _swapEquipment(item),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: ZunoSpacing.s12),
                ],
                const SizedBox(height: ZunoSpacing.s4),
                ZunoButton(
                  label: 'Add Exercise',
                  icon: Icons.add_rounded,
                  variant: ZunoButtonVariant.secondary,
                  onPressed: _addExerciseMidWorkout,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

final class _LiveStat extends StatelessWidget {
  const _LiveStat({
    required this.label,
    required this.value,
    this.accent = false,
  });

  final String label;
  final String value;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: ZunoTextStyles.bodyMedium(
            colors.textSecondary,
          ).copyWith(fontSize: 12),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: ZunoTextStyles.headingMedium(
            accent ? colors.accentText : colors.text,
          ),
        ),
      ],
    );
  }
}
