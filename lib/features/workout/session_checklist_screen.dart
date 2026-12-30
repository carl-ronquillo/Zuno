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
  bool _showWarmup = false;
  bool _loading = true;
  Timer? _clockTick;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(
      SessionRepository.saveActiveWorkoutRoute(
        sessionId: widget.sessionId,
        route: '/workout/${widget.sessionId}',
      ),
    );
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
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.hidden) {
      unawaited(
        SessionRepository.saveActiveWorkoutRoute(
          sessionId: widget.sessionId,
          route: '/workout/${widget.sessionId}',
        ),
      );
      unawaited(ctrl.onAppBackgrounded());
    } else if (state == AppLifecycleState.resumed) {
      unawaited(ctrl.hideOverlay());
      unawaited(_load());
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

  Future<void> _confirmExitWorkout(int completedSetsTotal) async {
    final colors = ZunoColors.of(context);
    final choice = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: colors.surface1,
        shape: RoundedRectangleBorder(
          borderRadius: ZunoRadius.mdBorder,
          side: BorderSide(color: colors.line),
        ),
        title: Text(
          'Stop this workout?',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
        content: Text(
          completedSetsTotal == 0
              ? 'You just started this workout. Would you like to stop and go back to Home, or keep lifting?'
              : 'You have logged $completedSetsTotal ${completedSetsTotal == 1 ? 'set' : 'sets'}. Would you like to keep lifting, finish and save, or stop and discard this workout?',
          style: ZunoTextStyles.bodyMedium(colors.textSecondary),
        ),
        actions: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              ZunoButton(
                label: 'Keep Lifting',
                icon: Icons.fitness_center_rounded,
                compact: true,
                onPressed: () => Navigator.pop(ctx, 'keep'),
              ),
              if (completedSetsTotal > 0) ...<Widget>[
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: 'Finish & Save Workout',
                  icon: Icons.check_circle_rounded,
                  compact: true,
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () => Navigator.pop(ctx, 'finish'),
                ),
              ],
              const SizedBox(height: ZunoSpacing.s8),
              ZunoButton(
                label: 'Stop & Discard Workout',
                compact: true,
                variant: ZunoButtonVariant.text,
                onPressed: () => Navigator.pop(ctx, 'discard'),
              ),
            ],
          ),
        ],
      ),
    );
    if (!mounted || choice == null || choice == 'keep') return;
    if (choice == 'finish') {
      await ref.read(restTimerProvider.notifier).skip();
      await ref
          .read(sessionRepositoryProvider)
          .finishSession(sessionId: widget.sessionId);
      if (mounted) {
        context.go('/workout/${widget.sessionId}/summary');
      }
      return;
    }
    if (choice == 'discard') {
      await ref.read(restTimerProvider.notifier).skip();
      await ref
          .read(sessionRepositoryProvider)
          .discardSession(widget.sessionId);
      if (mounted) {
        if (context.canPop()) {
          context.pop();
        } else {
          context.go('/today');
        }
      }
    }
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

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          unawaited(_confirmExitWorkout(completedSetsTotal));
        }
      },
      child: Scaffold(
        backgroundColor: colors.background,
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back_rounded, color: colors.text),
            tooltip: 'Leave workout',
            onPressed: () => _confirmExitWorkout(completedSetsTotal),
          ),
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
                      label: 'Total Lifted',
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
                  // Clear 1-tap guided next-exercise banner for effortless lifting!
                  if (ordered.isNotEmpty) ...<Widget>[
                    Builder(
                      builder: (context) {
                        final nextEx = ordered.first;
                        final nextLogged =
                            _setsByExercise[nextEx.id] ??
                            const <SetsTableData>[];
                        final nextWorking = nextLogged
                            .where((s) => !s.isWarmup)
                            .length;
                        final allDone = ordered.every((e) {
                          final logs =
                              _setsByExercise[e.id] ?? const <SetsTableData>[];
                          return e.status == 'done' ||
                              logs.where((s) => !s.isWarmup).length >=
                                  e.targetSets;
                        });
                        return ZunoCard(
                          elevatedTone: true,
                          borderColor:
                              (allDone ? colors.positive : colors.accent)
                                  .withValues(alpha: 0.45),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                allDone
                                    ? 'ALL EXERCISES COMPLETE!'
                                    : (completedSetsTotal == 0
                                          ? 'STEP 1: START YOUR FIRST LIFT'
                                          : 'UP NEXT'),
                                style: ZunoTextStyles.labelMono(
                                  allDone ? colors.positive : colors.accentText,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                allDone
                                    ? 'Great work! Tap Finish Workout below to save.'
                                    : nextEx.exerciseNameSnapshot,
                                style: ZunoTextStyles.headingLarge(colors.text),
                              ),
                              if (!allDone) ...<Widget>[
                                const SizedBox(height: 2),
                                Text(
                                  '$nextWorking of ${nextEx.targetSets} sets done  •  Target ${nextEx.targetRepMin}-${nextEx.targetRepMax} reps',
                                  style: ZunoTextStyles.bodyMedium(
                                    colors.textSecondary,
                                  ),
                                ),
                              ],
                              const SizedBox(height: ZunoSpacing.s12),
                              ZunoButton(
                                label: allDone
                                    ? 'Finish Workout'
                                    : (nextWorking > 0
                                          ? 'Continue Exercise'
                                          : 'Start Exercise'),
                                icon: allDone
                                    ? Icons.check_circle_rounded
                                    : Icons.play_arrow_rounded,
                                onPressed: () async {
                                  if (allDone) {
                                    await ref
                                        .read(restTimerProvider.notifier)
                                        .skip();
                                    await ref
                                        .read(sessionRepositoryProvider)
                                        .finishSession(
                                          sessionId: widget.sessionId,
                                        );
                                    if (context.mounted) {
                                      context.go(
                                        '/workout/${widget.sessionId}/summary',
                                      );
                                    }
                                  } else {
                                    await context.push(
                                      '/workout/${widget.sessionId}/exercise/${nextEx.id}',
                                    );
                                    await _load();
                                  }
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: ZunoSpacing.s12),
                  ],
                  // Compact optional warm-up toggle (never pushes exercises off-screen)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ZunoPillChip(
                      label: _showWarmup
                          ? 'Hide Warm-up Tips'
                          : 'Show Quick Warm-up Tips',
                      icon: Icons.local_fire_department_rounded,
                      selected: _showWarmup,
                      onTap: () => setState(() => _showWarmup = !_showWarmup),
                    ),
                  ),
                  const SizedBox(height: ZunoSpacing.s8),
                  if (_showWarmup) ...<Widget>[
                    ZunoCard(
                      elevatedTone: true,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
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
                  for (var idx = 0; idx < ordered.length; idx++) ...<Widget>[
                    Builder(
                      builder: (context) {
                        final item = ordered[idx];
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
                                        size: 54,
                                      ),
                                      Positioned(
                                        left: -5,
                                        top: -5,
                                        child: Container(
                                          width: 20,
                                          height: 20,
                                          decoration: BoxDecoration(
                                            color: isDone
                                                ? colors.positive
                                                : colors.accent,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: colors.surface1,
                                              width: 1.5,
                                            ),
                                          ),
                                          alignment: Alignment.center,
                                          child: isDone
                                              ? const Icon(
                                                  Icons.check_rounded,
                                                  size: 12,
                                                  color: ZunoPalette.pureWhite,
                                                )
                                              : Text(
                                                  '${idx + 1}',
                                                  style: const TextStyle(
                                                    fontSize: 10.5,
                                                    fontWeight: FontWeight.w800,
                                                    color:
                                                        ZunoPalette.pureWhite,
                                                  ),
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
                                        const SizedBox(height: 2),
                                        Text(
                                          isDone
                                              ? 'Done! $workingCount sets logged'
                                              : '$workingCount of ${item.targetSets} sets  •  ${item.targetRepMin}-${item.targetRepMax} reps',
                                          style: ZunoTextStyles.bodyMedium(
                                            isDone
                                                ? colors.positive
                                                : colors.textSecondary,
                                          ).copyWith(fontSize: 13),
                                        ),
                                      ],
                                    ),
                                  ),
                                  PopupMenuButton<String>(
                                    icon: Icon(
                                      Icons.more_vert_rounded,
                                      color: colors.textSecondary,
                                    ),
                                    onSelected: (val) {
                                      if (val == 'targets') {
                                        unawaited(_editTargets(item));
                                      } else if (val == 'swap') {
                                        unawaited(_swapEquipment(item));
                                      }
                                    },
                                    itemBuilder: (_) =>
                                        const <PopupMenuEntry<String>>[
                                          PopupMenuItem<String>(
                                            value: 'targets',
                                            child: Text(
                                              'Edit Sets, Reps & Rest',
                                            ),
                                          ),
                                          PopupMenuItem<String>(
                                            value: 'swap',
                                            child: Text('Swap Exercise'),
                                          ),
                                        ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: ZunoSpacing.s12),
                              ZunoButton(
                                label: isDone
                                    ? 'View or Edit Sets'
                                    : (workingCount > 0
                                          ? 'Log Next Set'
                                          : 'Log Sets'),
                                icon: isDone
                                    ? Icons.edit_rounded
                                    : Icons.check_circle_outline_rounded,
                                compact: true,
                                variant: isDone
                                    ? ZunoButtonVariant.secondary
                                    : ZunoButtonVariant.primary,
                                onPressed: () async {
                                  await context.push(
                                    '/workout/${widget.sessionId}/exercise/${item.id}',
                                  );
                                  await _load();
                                },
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
          style: ZunoTextStyles.bodyMedium(colors.textSecondary)
              .copyWith(fontSize: 12),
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
