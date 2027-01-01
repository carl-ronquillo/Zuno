import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/uno_tv_mascot.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/calorie_calculator.dart';
import 'package:zuno/domain/workout_summary_formatter.dart';

/// Post-workout celebration summary with animated Uno, total weight
/// lifted, personal records, duration, and optional cooldown walk card.
final class SessionSummaryScreen extends ConsumerStatefulWidget {
  const SessionSummaryScreen({super.key, required this.sessionId});

  final String sessionId;

  @override
  ConsumerState<SessionSummaryScreen> createState() =>
      _SessionSummaryScreenState();
}

final class _SessionSummaryScreenState
    extends ConsumerState<SessionSummaryScreen> {
  WorkoutSessionsTableData? _session;
  int _completedSets = 0;
  bool _showTreadmillCard = true;
  double _bodyWeightKg = 75;
  bool _walkLogged = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final sRepo = ref.read(sessionRepositoryProvider);
    final s = await sRepo.getSession(widget.sessionId);
    final exRows = await sRepo.getSessionExercises(widget.sessionId);
    var totalSets = 0;
    for (final ex in exRows) {
      final sets = await sRepo.getSetsForExercise(ex.id);
      totalSets += sets.length;
    }
    final wRepo = ref.read(workoutRepositoryProvider);
    final settings = await wRepo.getSettings();
    final metrics = await wRepo.listBodyMetrics();
    final latestWeight = metrics.isNotEmpty
        ? (metrics.last.weightKg ?? 75)
        : 75.0;
    if (mounted) {
      setState(() {
        _session = s;
        _completedSets = totalSets;
        _showTreadmillCard = settings?.treadmillPromptEnabled ?? true;
        _bodyWeightKg = latestWeight;
      });
    }
  }

  Future<void> _shareSummary() async {
    final s = _session;
    final text = WorkoutSummaryFormatter.buildShareText(
      title: s?.title ?? 'Workout',
      totalVolumeKg: s?.totalVolumeKg ?? 0,
      completedSets: _completedSets,
      prCount: s?.prCount ?? 0,
      durationSec: s?.durationSec ?? 0,
    );
    await SharePlus.instance.share(ShareParams(text: text));
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final s = _session;
    final durationLabel = WorkoutSummaryFormatter.formatDuration(
      s?.durationSec ?? 0,
    );
    final weightLabel = WorkoutSummaryFormatter.formatWeightKg(
      s?.totalVolumeKg ?? 0,
    );
    final estKcal12 = CalorieCalculator.estimateInclineWalkKcal(
      weightKg: _bodyWeightKg,
      minutes: 12,
    );
    final prCount = s?.prCount ?? 0;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(ZunoSpacing.s24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0.84, end: 1.0),
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeOutBack,
                builder: (context, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: Column(
                  children: <Widget>[
                    Center(
                      child: UnoTvMascot(
                        pose: UnoPose.happy,
                        size: 138,
                        semanticLabel: 'Uno cheering',
                      ),
                    ),
                    const SizedBox(height: ZunoSpacing.s12),
                    Text(
                      prCount > 0
                          ? 'Great job! New Personal Best!'
                          : 'Workout Complete!',
                      textAlign: TextAlign.center,
                      style: ZunoTextStyles.headingLarge(colors.positive),
                    ),
                    const SizedBox(height: ZunoSpacing.s4),
                    Text(
                      s?.title ?? 'Workout',
                      textAlign: TextAlign.center,
                      style: ZunoTextStyles.headingMedium(colors.text),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: ZunoSpacing.s24),
              ZunoCard(
                child: Column(
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        _StatCol(label: 'Total Weight', value: weightLabel),
                        _StatCol(
                          label: 'New PRs',
                          value: '$prCount',
                          highlight: prCount > 0,
                        ),
                        _StatCol(label: 'Time', value: durationLabel),
                      ],
                    ),
                    if (_completedSets > 0) ...<Widget>[
                      const SizedBox(height: ZunoSpacing.s12),
                      Divider(color: colors.line, height: 1),
                      const SizedBox(height: ZunoSpacing.s8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            'Sets logged',
                            style: ZunoTextStyles.bodyMedium(
                              colors.textSecondary,
                            ),
                          ),
                          Text(
                            '$_completedSets ${_completedSets == 1 ? 'set' : 'sets'}',
                            style: ZunoTextStyles.headingMedium(colors.text),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              if (_showTreadmillCard && !_walkLogged) ...<Widget>[
                const SizedBox(height: ZunoSpacing.s16),
                ZunoCard(
                  elevatedTone: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Optional cool-down walk',
                        style: ZunoTextStyles.headingMedium(colors.text),
                      ),
                      const SizedBox(height: ZunoSpacing.s4),
                      Text(
                        'Got 12 minutes left? An easy incline walk burns roughly $estKcal12 extra calories.',
                        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                      ),
                      const SizedBox(height: ZunoSpacing.s12),
                      ZunoButton(
                        label: 'Log 12 min walk (~$estKcal12 cal)',
                        icon: Icons.directions_walk_rounded,
                        compact: true,
                        onPressed: () async {
                          await ref
                              .read(sessionRepositoryProvider)
                              .finishSession(
                                sessionId: widget.sessionId,
                                treadmillMinutes: 12,
                                treadmillKcal: estKcal12,
                              );
                          if (mounted) setState(() => _walkLogged = true);
                        },
                      ),
                      const SizedBox(height: ZunoSpacing.s8),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: ZunoButton(
                              label: 'Not today',
                              compact: true,
                              variant: ZunoButtonVariant.secondary,
                              onPressed: () =>
                                  setState(() => _showTreadmillCard = false),
                            ),
                          ),
                          const SizedBox(width: ZunoSpacing.s8),
                          Expanded(
                            child: ZunoButton(
                              label: "Don't ask again",
                              compact: true,
                              variant: ZunoButtonVariant.text,
                              onPressed: () async {
                                await ref
                                    .read(workoutRepositoryProvider)
                                    .saveSettings(
                                      const UserSettingsTableCompanion(
                                        treadmillPromptEnabled: Value(false),
                                      ),
                                    );
                                if (mounted) {
                                  setState(() => _showTreadmillCard = false);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
              const Spacer(),
              ZunoButton(
                label: 'Share Summary',
                icon: Icons.ios_share_rounded,
                variant: ZunoButtonVariant.secondary,
                onPressed: _shareSummary,
              ),
              const SizedBox(height: ZunoSpacing.s8),
              ZunoButton(
                label: 'Back to Home',
                icon: Icons.home_rounded,
                onPressed: () => context.go('/today'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final class _StatCol extends StatelessWidget {
  const _StatCol({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: ZunoTextStyles.bodyMedium(colors.textSecondary)
              .copyWith(fontSize: 12.5),
        ),
        const SizedBox(height: ZunoSpacing.s4),
        Text(
          value,
          style: ZunoTextStyles.displayMedium(
            highlight ? colors.positive : colors.text,
          ),
        ),
      ],
    );
  }
}
