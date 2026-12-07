import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/rest_timer_state.dart';
import 'package:zuno/features/workout/rest_timer_controller.dart';

/// Core unordered session checklist:
/// - Warm-up prompt (skippable in one tap).
/// - Tap any exercise in any order. Done items sink to the bottom, stay editable.
/// - One-tap Do Later and Swap Equipment actions.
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
  bool _showWarmup = true;
  bool _loading = true;
  Timer? _clockTick;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
    _clockTick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && ref.read(restTimerProvider).isActive) {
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
    if (mounted) {
      setState(() {
        _session = s;
        _exercises = ex;
        _loading = false;
      });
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
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(ZunoSpacing.s16),
        child: ListView(
          children: <Widget>[
            Text(
              'SWAP EQUIPMENT',
              style: ZunoTextStyles.headingLarge(ZunoColors.of(ctx).text),
            ),
            const SizedBox(height: ZunoSpacing.s12),
            for (final o in options.take(12))
              Padding(
                padding: const EdgeInsets.only(bottom: ZunoSpacing.s8),
                child: ZunoButton(
                  label: '${o.name} (${o.equipment.toUpperCase()})',
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () => Navigator.pop(ctx, o),
                ),
              ),
          ],
        ),
      ),
    );
    if (picked != null) {
      await ref
          .read(sessionRepositoryProvider)
          .swapSessionExercise(item.id, picked);
      await _load();
    }
  }

  List<String> _warmupTipsFor(String sessionType) {
    return switch (sessionType) {
      'upper' => const <String>[
        '3 min light rowing or arm circles to raise body temp.',
        '2 x 15 band pull-aparts and scapular push-ups.',
        '2 ramp-up sets on your first compound at 50% and 75% working load.',
      ],
      'lower' => const <String>[
        '3 min brisk incline walk or bike.',
        '10 bodyweight squats + 10 hip hinges + ankle dorsiflexion rocks.',
        '2 to 3 progressive ramp sets before first heavy squat or hinge.',
      ],
      _ => const <String>[
        '3 min light cardio + dynamic hip and shoulder prep.',
        '2 ramp-up sets before your first heavy push and lower compound.',
      ],
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final timerState = ref.watch(restTimerProvider);
    if (_loading) {
      return const Scaffold(body: Center(child: DotScanner()));
    }

    // Done exercises sink to the bottom automatically while staying editable.
    final ordered = <SessionExercisesTableData>[
      ..._exercises.where((e) => e.status != 'done' && e.status != 'skipped'),
      ..._exercises.where((e) => e.status == 'done' || e.status == 'skipped'),
    ];
    final doneCount = _exercises.where((e) => e.status == 'done').length;
    final progress = _exercises.isEmpty ? 0.0 : doneCount / _exercises.length;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          _session?.title ?? 'WORKOUT',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
        actions: <Widget>[
          if (timerState.isActive)
            Padding(
              padding: const EdgeInsets.only(right: ZunoSpacing.s16),
              child: Center(
                child: Text(
                  RestTimerState.formatMmSs(
                    timerState.remainingSeconds(DateTime.now()),
                  ),
                  style: ZunoTextStyles.displayMedium(colors.accent),
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: ZunoSpacing.s16,
              vertical: ZunoSpacing.s8,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                DotProgressRow(progress: progress, dotCount: 12),
                Text(
                  '$doneCount / ${_exercises.length} DONE',
                  style: ZunoTextStyles.labelMono(colors.textSecondary),
                ),
              ],
            ),
          ),
          if (_showWarmup)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                ZunoSpacing.s16,
                0,
                ZunoSpacing.s16,
                ZunoSpacing.s12,
              ),
              child: ZunoCard(
                elevatedTone: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'WARM-UP (${(_session?.sessionType ?? 'full').toUpperCase()})',
                      style: ZunoTextStyles.labelMono(colors.accentText),
                    ),
                    const SizedBox(height: ZunoSpacing.s8),
                    for (final tip in _warmupTipsFor(
                      _session?.sessionType ?? 'full',
                    ))
                      Padding(
                        padding: const EdgeInsets.only(bottom: ZunoSpacing.s4),
                        child: Text(
                          '+ $tip',
                          style: ZunoTextStyles.bodyMedium(colors.text),
                        ),
                      ),
                    const SizedBox(height: ZunoSpacing.s8),
                    ZunoButton(
                      label: 'SKIP WARM-UP',
                      variant: ZunoButtonVariant.secondary,
                      onPressed: () => setState(() => _showWarmup = false),
                    ),
                  ],
                ),
              ),
            ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(ZunoSpacing.s16),
              itemCount: ordered.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: ZunoSpacing.s12),
              itemBuilder: (ctx, i) {
                final item = ordered[i];
                final isDone = item.status == 'done';
                return ZunoCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () async {
                          await context.push(
                            '/workout/${widget.sessionId}/exercise/${item.id}',
                          );
                          await _load();
                        },
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    item.exerciseNameSnapshot,
                                    style: ZunoTextStyles.headingMedium(
                                      isDone
                                          ? colors.textSecondary
                                          : colors.text,
                                    ),
                                  ),
                                  Text(
                                    '${item.targetSets} x ${item.targetRepMin}-${item.targetRepMax}  /  ${item.status.replaceAll('_', ' ').toUpperCase()}',
                                    style: ZunoTextStyles.labelMono(
                                      isDone
                                          ? colors.positive
                                          : colors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              isDone ? 'EDIT' : 'OPEN',
                              style: ZunoTextStyles.labelMono(
                                colors.accentText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: ZunoSpacing.s8),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: ZunoButton(
                              label: isDone ? 'REOPEN' : 'MARK DONE',
                              variant: ZunoButtonVariant.secondary,
                              onPressed: () async {
                                await ref
                                    .read(sessionRepositoryProvider)
                                    .updateSessionExerciseStatus(
                                      item.id,
                                      isDone ? 'in_progress' : 'done',
                                    );
                                await _load();
                              },
                            ),
                          ),
                          const SizedBox(width: ZunoSpacing.s8),
                          ZunoButton(
                            label: 'SWAP',
                            fullWidth: false,
                            variant: ZunoButtonVariant.secondary,
                            onPressed: () => _swapEquipment(item),
                          ),
                          const SizedBox(width: ZunoSpacing.s8),
                          ZunoButton(
                            label: 'LATER',
                            fullWidth: false,
                            variant: ZunoButtonVariant.text,
                            onPressed: () async {
                              await ref
                                  .read(sessionRepositoryProvider)
                                  .updateSessionExerciseStatus(
                                    item.id,
                                    'skipped',
                                  );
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
          Padding(
            padding: const EdgeInsets.all(ZunoSpacing.s16),
            child: ZunoButton(
              label: 'FINISH WORKOUT',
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
        ],
      ),
    );
  }
}
