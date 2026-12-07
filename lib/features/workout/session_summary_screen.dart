import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/uno_mascot.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/calorie_calculator.dart';

/// Post-workout summary with total volume, PR count, duration, and the
/// optional incline treadmill walk card (dismiss + stop asking).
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
  bool _showTreadmillCard = true;
  double _bodyWeightKg = 75;
  bool _walkLogged = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await ref
        .read(sessionRepositoryProvider)
        .getSession(widget.sessionId);
    final wRepo = ref.read(workoutRepositoryProvider);
    final settings = await wRepo.getSettings();
    final metrics = await wRepo.listBodyMetrics();
    final latestWeight = metrics.isNotEmpty
        ? (metrics.last.weightKg ?? 75)
        : 75.0;
    if (mounted) {
      setState(() {
        _session = s;
        _showTreadmillCard = settings?.treadmillPromptEnabled ?? true;
        _bodyWeightKg = latestWeight;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final s = _session;
    final mins = ((s?.durationSec ?? 0) / 60).round();
    final estKcal12 = CalorieCalculator.estimateInclineWalkKcal(
      weightKg: _bodyWeightKg,
      minutes: 12,
    );

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(ZunoSpacing.s24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                children: <Widget>[
                  UnoMascot(
                    expression: (s?.prCount ?? 0) > 0
                        ? UnoExpression.happy
                        : UnoExpression.idle,
                    size: 56,
                  ),
                  const SizedBox(width: ZunoSpacing.s16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'SESSION COMPLETE',
                          style: ZunoTextStyles.labelMono(colors.positive),
                        ),
                        Text(
                          s?.title ?? 'WORKOUT',
                          style: ZunoTextStyles.headingLarge(colors.text),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: ZunoSpacing.s24),
              ZunoCard(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    _StatCol(
                      label: 'VOLUME KG',
                      value: '${(s?.totalVolumeKg ?? 0).round()}',
                    ),
                    _StatCol(
                      label: 'PRS',
                      value: '${s?.prCount ?? 0}',
                      highlight: (s?.prCount ?? 0) > 0,
                    ),
                    _StatCol(label: 'MINUTES', value: '$mins'),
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
                        'OPTIONAL FINISH',
                        style: ZunoTextStyles.labelMono(colors.textSecondary),
                      ),
                      const SizedBox(height: ZunoSpacing.s8),
                      Text(
                        'More time? 10 to 15 minutes incline walk, about $estKcal12 kcal (estimate).',
                        style: ZunoTextStyles.bodyLarge(colors.text),
                      ),
                      const SizedBox(height: ZunoSpacing.s12),
                      ZunoButton(
                        label: 'LOG 12 MIN WALK (~$estKcal12 KCAL)',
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
                              label: 'DISMISS',
                              variant: ZunoButtonVariant.secondary,
                              onPressed: () =>
                                  setState(() => _showTreadmillCard = false),
                            ),
                          ),
                          const SizedBox(width: ZunoSpacing.s8),
                          Expanded(
                            child: ZunoButton(
                              label: 'STOP ASKING',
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
                label: 'BACK TO TODAY',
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
        Text(label, style: ZunoTextStyles.labelMono(colors.textSecondary)),
        const SizedBox(height: ZunoSpacing.s4),
        Text(
          value,
          style: ZunoTextStyles.displayLarge(
            highlight ? colors.positive : colors.text,
          ),
        ),
      ],
    );
  }
}
