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

final class PlannerScreen extends ConsumerStatefulWidget {
  const PlannerScreen({super.key});

  @override
  ConsumerState<PlannerScreen> createState() => _PlannerScreenState();
}

final class _PlannerScreenState extends ConsumerState<PlannerScreen> {
  PlansTableData? _activePlan;
  List<PlanDaysTableData> _days = const <PlanDaysTableData>[];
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
    if (mounted) {
      setState(() {
        _userDaysPerWeek = settings?.trainingDaysPerWeek ?? 4;
        _templates = templates;
        _activePlan = active;
        _days = days;
        _loading = false;
      });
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

  Future<void> _openTimeLimitedDialog(PlanDaysTableData day) async {
    final ctrl = TextEditingController(text: '35');
    final minutes = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('TIME-LIMITED MODE'),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'MINUTES AVAILABLE'),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('CANCEL'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, int.tryParse(ctrl.text) ?? 35),
            child: const Text('BUILD'),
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
        title: const Text('MISSED A SESSION?'),
        content: const Text(
          'Shift the cycle forward by 1 day, skip and stay on weekdays, or merge top compounds into your next lift.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'SHIFT'),
            child: const Text('SHIFT'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'SKIP'),
            child: const Text('SKIP'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'MERGE'),
            child: const Text('MERGE'),
          ),
        ],
      ),
    );
    if (choice != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Missed-day strategy set: $choice.')),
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
      padding: const EdgeInsets.all(ZunoSpacing.s16),
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'ACTIVE SPLIT',
                    style: ZunoTextStyles.labelMono(colors.accentText),
                  ),
                  Text(
                    _activePlan?.name ?? 'NO PLAN',
                    style: ZunoTextStyles.headingLarge(colors.text),
                  ),
                ],
              ),
            ),
            ZunoButton(
              label: 'MUSCLES',
              fullWidth: false,
              variant: ZunoButtonVariant.secondary,
              onPressed: () => context.push('/muscles'),
            ),
          ],
        ),
        const SizedBox(height: ZunoSpacing.s12),
        Row(
          children: <Widget>[
            Expanded(
              child: ZunoButton(
                label: 'MISSED DAY',
                variant: ZunoButtonVariant.secondary,
                onPressed: _handleMissedDay,
              ),
            ),
            const SizedBox(width: ZunoSpacing.s8),
            Expanded(
              child: ZunoButton(
                label: 'CALENDAR',
                variant: ZunoButtonVariant.secondary,
                onPressed: () => context.push('/calendar'),
              ),
            ),
          ],
        ),
        const SizedBox(height: ZunoSpacing.s16),
        if (_timeLimitedPreview != null) ...<Widget>[
          ZunoCard(
            elevatedTone: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'TIME-LIMITED SESSION (~${_timeLimitedPreview!.estimatedMinutes} MIN)',
                  style: ZunoTextStyles.labelMono(colors.accentText),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                Text(
                  'Trimmed ${_timeLimitedPreview!.trimmedSetsCount} accessory sets, ${_timeLimitedPreview!.supersetCount} supersets paired.',
                  style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                for (final e in _timeLimitedPreview!.exercises)
                  Text(
                    '${e.supersetGroup != null ? "[${e.supersetGroup}] " : ""}${e.name} - ${e.sets} x ${e.repMin}-${e.repMax}',
                    style: ZunoTextStyles.bodyMedium(colors.text),
                  ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s16),
        ],
        for (final day in _days) ...<Widget>[
          ZunoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      day.name,
                      style: ZunoTextStyles.headingMedium(colors.text),
                    ),
                    Text(
                      day.sessionType.toUpperCase(),
                      style: ZunoTextStyles.labelMono(colors.textSecondary),
                    ),
                  ],
                ),
                const SizedBox(height: ZunoSpacing.s12),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: ZunoButton(
                        label: 'START',
                        onPressed: () async {
                          final sessionId = await ref
                              .read(sessionRepositoryProvider)
                              .startSessionFromPlanDay(day);
                          if (context.mounted) {
                            await context.push('/workout/$sessionId');
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: ZunoSpacing.s8),
                    ZunoButton(
                      label: 'EDIT',
                      fullWidth: false,
                      variant: ZunoButtonVariant.secondary,
                      onPressed: () async {
                        await context.push('/plan/day/${day.id}');
                        await _load();
                      },
                    ),
                    const SizedBox(width: ZunoSpacing.s8),
                    ZunoButton(
                      label: 'SHORT',
                      fullWidth: false,
                      variant: ZunoButtonVariant.secondary,
                      onPressed: () => _openTimeLimitedDialog(day),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s12),
        ],
        const SizedBox(height: ZunoSpacing.s16),
        Text(
          'RANKED SPLITS FOR $_userDaysPerWeek DAYS/WEEK',
          style: ZunoTextStyles.labelMono(colors.textSecondary),
        ),
        const SizedBox(height: ZunoSpacing.s8),
        for (var i = 0; i < sortedTemplates.length; i++) ...<Widget>[
          ZunoCard(
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        i == 0
                            ? 'TOP FIT / ${sortedTemplates[i]['name']}'
                            : '${sortedTemplates[i]['name']}',
                        style: ZunoTextStyles.headingMedium(
                          i == 0 ? colors.accentText : colors.text,
                        ),
                      ),
                      const SizedBox(height: ZunoSpacing.s4),
                      Text(
                        '${sortedTemplates[i]['description'] ?? ''}',
                        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: ZunoSpacing.s8),
                ZunoButton(
                  label: 'USE',
                  fullWidth: false,
                  variant:
                      _activePlan?.splitType == sortedTemplates[i]['split_type']
                      ? ZunoButtonVariant.primary
                      : ZunoButtonVariant.secondary,
                  onPressed: () => _selectTemplate(sortedTemplates[i]),
                ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s8),
        ],
      ],
    );
  }
}
