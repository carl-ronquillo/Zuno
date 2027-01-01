import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/planner_rules.dart';
import 'package:zuno/features/today/today_hero_cards.dart';

/// Workouts & Routines tab inspired by Hevy & Strong:
/// Quick-start empty workout, add custom workout days, see exercises inside
/// every routine card, edit sets/reps anytime, or switch weekly programs.
final class PlannerScreen extends ConsumerStatefulWidget {
  const PlannerScreen({super.key});

  @override
  ConsumerState<PlannerScreen> createState() => _PlannerScreenState();
}

final class _PlannerScreenState extends ConsumerState<PlannerScreen> {
  PlansTableData? _activePlan;
  ActiveWorkoutSummary? _activeWorkout;
  List<PlanDaysTableData> _days = const <PlanDaysTableData>[];
  Map<String, List<String>> _dayExercisePreviews =
      const <String, List<String>>{};
  List<Map<String, Object?>> _templates = const <Map<String, Object?>>[];
  int _userDaysPerWeek = 4;
  bool _loading = true;
  TimeLimitedPlanResult? _timeLimitedPreview;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final repo = ref.read(workoutRepositoryProvider);
    final settings = await repo.getSettings();
    final templates = await repo.loadSplitTemplates();
    var active = await repo.getActivePlan();
    if (active == null && templates.isNotEmpty) {
      await repo.applySplitTemplate(
        template: templates.first,
        chosenWeekdays: const <int>[1, 2, 3, 4, 5, 6],
      );
      active = await repo.getActivePlan();
    }
    final days = active != null
        ? await repo.getPlanDays(active.id)
        : <PlanDaysTableData>[];

    final previews = <String, List<String>>{};
    for (final day in days) {
      final exList = await repo.getPlanExercises(day.id);
      final names = <String>[];
      for (final p in exList) {
        final cat = await repo.getExerciseBySlug(p.exerciseSlug);
        names.add(cat?.name ?? p.exerciseSlug);
      }
      previews[day.id] = names;
    }

    final activeWorkout = await ref
        .read(sessionRepositoryProvider)
        .getActiveInProgressSession();

    if (mounted) {
      setState(() {
        _userDaysPerWeek = settings?.trainingDaysPerWeek ?? 4;
        _templates = templates;
        _activePlan = active;
        _activeWorkout = activeWorkout;
        _days = days;
        _dayExercisePreviews = previews;
        _loading = false;
      });
    }
  }

  Future<void> _resumeActiveWorkout(ActiveWorkoutSummary active) async {
    final savedRoute = await SessionRepository.readActiveWorkoutRoute(
      active.session.id,
    );
    if (!mounted) return;
    final target =
        (savedRoute != null &&
            savedRoute.startsWith('/workout/${active.session.id}'))
        ? savedRoute
        : '/workout/${active.session.id}';
    await context.push(target);
    await _load();
  }

  Future<bool> _confirmDiscardActive(ActiveWorkoutSummary active) async {
    final discard = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Discard saved workout?'),
        content: Text(
          active.completedSets > 0
              ? 'You have ${active.completedSets} logged ${active.completedSets == 1 ? 'set' : 'sets'} in ${active.session.title}. Discarding will erase them.'
              : 'Stop ${active.session.title} and remove it?',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Keep Workout'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(
              'Discard',
              style: TextStyle(color: ZunoColors.of(ctx).accent),
            ),
          ),
        ],
      ),
    );
    if (discard == true) {
      await ref
          .read(sessionRepositoryProvider)
          .discardSession(active.session.id);
      await _load();
      return true;
    }
    return false;
  }

  Future<void> _guardedStart(Future<String> Function() createSession) async {
    final existing = _activeWorkout;
    if (existing != null) {
      final choice = await showDialog<String>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Workout already running'),
          content: Text(
            '${existing.session.title} is still in progress (${existing.completedSets} sets logged). Would you like to resume it or discard it and start fresh?',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(ctx, 'cancel'),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, 'discard'),
              child: Text(
                'Discard & Start New',
                style: TextStyle(color: ZunoColors.of(ctx).accent),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, 'resume'),
              child: const Text('Resume Workout'),
            ),
          ],
        ),
      );
      if (choice == 'resume') {
        await _resumeActiveWorkout(existing);
        return;
      }
      if (choice != 'discard') return;
      await ref
          .read(sessionRepositoryProvider)
          .discardSession(existing.session.id);
    }

    final sessionId = await createSession();
    if (mounted) {
      await context.push('/workout/$sessionId');
      await _load();
    }
  }

  Future<void> _selectTemplate(Map<String, Object?> template) async {
    final repo = ref.read(workoutRepositoryProvider);
    await repo.applySplitTemplate(
      template: template,
      chosenWeekdays: const <int>[1, 2, 4, 5, 6, 3],
    );
    await _load();
  }

  Future<void> _addCustomDay() async {
    final plan = _activePlan;
    if (plan == null) return;
    final ctrl = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Workout Routine'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Routine name',
            hintText: 'e.g. Arms & Shoulders, Full Body C',
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: const Text('Create'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (name == null || name.isEmpty) return;

    final dayId = await ref
        .read(workoutRepositoryProvider)
        .createPlanDay(planId: plan.id, name: name);
    if (mounted) {
      await context.push('/plan/day/$dayId');
      await _load();
    }
  }

  Future<void> _openTimeLimitedDialog(PlanDaysTableData day) async {
    final ctrl = TextEditingController(text: '35');
    final minutes = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Short on Time?'),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Minutes you have available',
            hintText: 'e.g. 30 or 40',
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, int.tryParse(ctrl.text) ?? 35),
            child: const Text('Build Quick Version'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (minutes == null) return;

    final repo = ref.read(workoutRepositoryProvider);
    final planItems = await repo.getPlanExercises(day.id);
    final items = <PlannedExerciseItem>[];
    for (final p in planItems) {
      final ex = await repo.getExerciseBySlug(p.exerciseSlug);
      items.add(
        PlannedExerciseItem(
          slug: p.exerciseSlug,
          name: ex?.name ?? p.exerciseSlug,
          isCompound: (ex?.movementType ?? 'compound') == 'compound',
          sets: p.targetSets,
          repMin: p.targetRepMin,
          repMax: p.targetRepMax,
          restSec: p.restSec,
        ),
      );
    }
    final compressed = PlannerRules.compressToMinutes(
      input: items,
      availableMinutes: minutes.clamp(15, 120),
    );
    if (mounted) {
      setState(() => _timeLimitedPreview = compressed);
    }
  }

  Future<void> _handleMissedDay() async {
    final choice = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Missed a Workout?'),
        content: const Text(
          'Pick what feels easiest:\n'
          '• Shift: push your schedule forward by 1 day.\n'
          '• Skip: jump straight to today\'s normal day.\n'
          '• Merge: add your missed big lifts to your next session.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'Shift'),
            child: const Text('Shift'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'Skip'),
            child: const Text('Skip'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'Merge'),
            child: const Text('Merge'),
          ),
        ],
      ),
    );
    if (choice != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Got it! Missed workout set to: $choice.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    if (_loading) return const Center(child: DotScanner());

    final rankedIds = PlannerRules.rankSplitsForDays(_userDaysPerWeek);
    final sortedTemplates = List<Map<String, Object?>>.from(_templates)
      ..sort((a, b) {
        final ai = rankedIds.indexOf(a['id']?.toString() ?? '');
        final bi = rankedIds.indexOf(b['id']?.toString() ?? '');
        return (ai == -1 ? 99 : ai).compareTo(bi == -1 ? 99 : bi);
      });

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        ZunoSpacing.s16,
        ZunoSpacing.s16,
        ZunoSpacing.s16,
        96,
      ),
      children: <Widget>[
        if (_activeWorkout != null) ...<Widget>[
          ActiveWorkoutResumeBanner(
            activeWorkout: _activeWorkout!,
            now: DateTime.now(),
            onResume: () => _resumeActiveWorkout(_activeWorkout!),
            onDiscard: () => _confirmDiscardActive(_activeWorkout!),
          ),
          const SizedBox(height: ZunoSpacing.s12),
        ],
        // Quick Start Section (Hevy-style)
        ZunoButton(
          label: 'Start Empty Workout',
          icon: Icons.play_arrow_rounded,
          onPressed: () => _guardedStart(
            () => ref.read(sessionRepositoryProvider).startEmptySession(),
          ),
        ),
        const SizedBox(height: ZunoSpacing.s8),
        Row(
          children: <Widget>[
            Expanded(
              child: ZunoButton(
                label: 'New Routine',
                icon: Icons.add_rounded,
                compact: true,
                variant: ZunoButtonVariant.secondary,
                onPressed: _addCustomDay,
              ),
            ),
            const SizedBox(width: ZunoSpacing.s8),
            Expanded(
              child: ZunoButton(
                label: 'Missed a Day?',
                icon: Icons.event_repeat_rounded,
                compact: true,
                variant: ZunoButtonVariant.secondary,
                onPressed: _handleMissedDay,
              ),
            ),
          ],
        ),
        const SizedBox(height: ZunoSpacing.s24),
        ZunoSectionHeader(
          title: _activePlan?.name ?? 'My Routines',
          subtitle:
              'Tap Edit on any day to customize exercises, sets, and reps',
        ),
        const SizedBox(height: ZunoSpacing.s12),
        if (_timeLimitedPreview != null) ...<Widget>[
          ZunoCard(
            elevatedTone: true,
            borderColor: colors.accent.withValues(alpha: 0.5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      'Quick Workout (~${_timeLimitedPreview!.estimatedMinutes} min)',
                      style: ZunoTextStyles.headingMedium(colors.accentText),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: colors.textSecondary,
                      ),
                      onPressed: () =>
                          setState(() => _timeLimitedPreview = null),
                    ),
                  ],
                ),
                Text(
                  'Trimmed ${_timeLimitedPreview!.trimmedSetsCount} extra sets and paired ${_timeLimitedPreview!.supersetCount} supersets.',
                  style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                for (final e in _timeLimitedPreview!.exercises)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      '• ${e.supersetGroup != null ? "[Superset ${e.supersetGroup}] " : ""}${e.name} (${e.sets} x ${e.repMin}-${e.repMax})',
                      style: ZunoTextStyles.bodyMedium(colors.text),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s12),
        ],
        for (final day in _days) ...<Widget>[
          Builder(
            builder: (context) {
              final names = _dayExercisePreviews[day.id] ?? const <String>[];
              final previewText = names.isEmpty
                  ? 'No exercises yet, tap Edit to add some'
                  : (names.length <= 3
                        ? names.join(', ')
                        : '${names.take(3).join(', ')} +${names.length - 3} more');
              return ZunoCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            day.name,
                            style: ZunoTextStyles.headingMedium(colors.text),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: colors.surface2,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${names.length} ${names.length == 1 ? 'exercise' : 'exercises'}',
                            style: ZunoTextStyles.bodyMedium(
                              colors.textSecondary,
                            ).copyWith(fontSize: 11.5),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      previewText,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                    ),
                    const SizedBox(height: ZunoSpacing.s12),
                    ZunoButton(
                      label: 'Start Workout',
                      icon: Icons.play_arrow_rounded,
                      compact: true,
                      onPressed: () => _guardedStart(
                        () => ref
                            .read(sessionRepositoryProvider)
                            .startSessionFromPlanDay(day),
                      ),
                    ),
                    const SizedBox(height: ZunoSpacing.s8),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: ZunoButton(
                            label: 'Edit Routine',
                            icon: Icons.edit_rounded,
                            compact: true,
                            variant: ZunoButtonVariant.secondary,
                            onPressed: () async {
                              await context.push('/plan/day/${day.id}');
                              await _load();
                            },
                          ),
                        ),
                        const SizedBox(width: ZunoSpacing.s8),
                        Expanded(
                          child: ZunoButton(
                            label: 'Quick 30-Min',
                            icon: Icons.timer_outlined,
                            compact: true,
                            variant: ZunoButtonVariant.secondary,
                            onPressed: () => _openTimeLimitedDialog(day),
                          ),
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
        const SizedBox(height: ZunoSpacing.s16),
        ZunoSectionHeader(
          title: 'Switch Weekly Program',
          subtitle:
              'Sorted by best fit for your $_userDaysPerWeek days/week schedule',
        ),
        const SizedBox(height: ZunoSpacing.s8),
        for (var i = 0; i < sortedTemplates.length; i++) ...<Widget>[
          Builder(
            builder: (context) {
              final tpl = sortedTemplates[i];
              final isActive = _activePlan?.splitType == tpl['split_type'];
              return ZunoCard(
                borderColor: isActive
                    ? colors.accent.withValues(alpha: 0.6)
                    : null,
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Flexible(
                                child: Text(
                                  '${tpl['name']}',
                                  style: ZunoTextStyles.headingMedium(
                                    colors.text,
                                  ),
                                ),
                              ),
                              if (i == 0) ...<Widget>[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 7,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colors.accent.withValues(
                                      alpha: 0.14,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    'Best Fit',
                                    style:
                                        ZunoTextStyles.bodyMedium(
                                          colors.accentText,
                                        ).copyWith(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${tpl['description'] ?? ''}',
                            style: ZunoTextStyles.bodyMedium(
                              colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: ZunoSpacing.s8),
                    ZunoButton(
                      label: isActive ? 'Active' : 'Use',
                      compact: true,
                      fullWidth: false,
                      variant: isActive
                          ? ZunoButtonVariant.primary
                          : ZunoButtonVariant.secondary,
                      onPressed: () => _selectTemplate(tpl),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: ZunoSpacing.s8),
        ],
      ],
    );
  }
}
