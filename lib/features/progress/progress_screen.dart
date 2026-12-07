import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_body_map.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/progression_engine.dart';
import 'package:zuno/domain/recovery_and_checkin.dart';

/// Offline progress & analytics: e1RM strength trend, weekly muscle volume,
/// push/pull balance, recovery heat estimate, and body weight 7-day trend.
final class ProgressScreen extends ConsumerStatefulWidget {
  const ProgressScreen({super.key});

  @override
  ConsumerState<ProgressScreen> createState() => _ProgressScreenState();
}

final class _ProgressScreenState extends ConsumerState<ProgressScreen> {
  String _selectedLiftSlug = 'incline-dumbbell-press';
  List<SessionLiftSummary> _liftHistory = const <SessionLiftSummary>[];
  Map<String, int> _weeklySets = const <String, int>{};
  List<BodyMetricsTableData> _metrics = const <BodyMetricsTableData>[];
  int _completedSessionsCount = 0;
  int _weeklyTarget = 14;
  bool _loading = true;

  static const List<(String, String)> _trackedLifts = <(String, String)>[
    ('incline-dumbbell-press', 'Incline DB Press'),
    ('flat-barbell-bench-press', 'Flat Bench'),
    ('barbell-back-squat', 'Back Squat'),
    ('romanian-deadlift', 'Barbell RDL'),
    ('lat-pulldown-wide', 'Lat Pulldown'),
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final sRepo = ref.read(sessionRepositoryProvider);
    final wRepo = ref.read(workoutRepositoryProvider);

    final settings = await wRepo.getSettings();
    final history = await sRepo.recentLiftHistory(_selectedLiftSlug);
    final sets = await sRepo.weeklyHardSetsByMuscle();
    final metrics = await wRepo.listBodyMetrics();
    final sessions = await sRepo.listCompletedSessions();

    if (mounted) {
      setState(() {
        _weeklyTarget = settings?.weeklyHardSetsTarget ?? 14;
        _liftHistory = history;
        _weeklySets = sets;
        _metrics = metrics;
        _completedSessionsCount = sessions.length;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    if (_loading) return const Center(child: DotScanner());

    final pushPull = RecoveryAndCheckinEngine.pushToPullRatio(_weeklySets);
    final recoveryMap = <String, int>{
      for (final m in DotBodyMap.muscleClusters.keys)
        m: RecoveryAndCheckinEngine.estimateMuscleRecovery(
          muscle: m,
          hardSets: _weeklySets[m] ?? 0,
          hoursSinceSession: 36,
        ).recoveryPct,
    };

    final e1rmSpots = <FlSpot>[
      for (var i = 0; i < _liftHistory.length; i++)
        FlSpot(i.toDouble(), _liftHistory[i].bestE1rmKg),
    ];

    final weightRows = _metrics.where((m) => m.weightKg != null).toList();
    final weightSpots = <FlSpot>[
      for (var i = 0; i < weightRows.length; i++)
        FlSpot(i.toDouble(), weightRows[i].weightKg!),
    ];

    return ListView(
      padding: const EdgeInsets.all(ZunoSpacing.s16),
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text('ANALYTICS', style: ZunoTextStyles.headingLarge(colors.text)),
            ZunoButton(
              label: 'WEEKLY CHECK-IN',
              fullWidth: false,
              variant: ZunoButtonVariant.secondary,
              onPressed: () => context.push('/checkin'),
            ),
          ],
        ),
        const SizedBox(height: ZunoSpacing.s12),
        ZunoCard(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              _MiniScore(label: 'SESSIONS', value: '$_completedSessionsCount'),
              _MiniScore(label: 'PUSH / PULL', value: '${pushPull}x'),
              _MiniScore(
                label: 'WEEKLY SETS',
                value: '${_weeklySets.values.fold<int>(0, (a, b) => a + b)}',
              ),
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s16),
        Text(
          'STRENGTH e1RM TREND',
          style: ZunoTextStyles.labelMono(colors.textSecondary),
        ),
        const SizedBox(height: ZunoSpacing.s8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: <Widget>[
              for (final lift in _trackedLifts) ...<Widget>[
                ZunoButton(
                  label: lift.$2.toUpperCase(),
                  fullWidth: false,
                  variant: _selectedLiftSlug == lift.$1
                      ? ZunoButtonVariant.primary
                      : ZunoButtonVariant.secondary,
                  onPressed: () {
                    setState(() => _selectedLiftSlug = lift.$1);
                    _load();
                  },
                ),
                const SizedBox(width: ZunoSpacing.s8),
              ],
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s8),
        ZunoCard(
          child: e1rmSpots.length < 2
              ? Text(
                  'Log at least 2 sessions of this lift to plot your Epley e1RM curve.',
                  style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                )
              : SizedBox(
                  height: 170,
                  child: _DotMatrixLineChart(
                    spots: e1rmSpots,
                    lineColor: colors.accent,
                  ),
                ),
        ),
        const SizedBox(height: ZunoSpacing.s16),
        Text(
          'RECOVERY ESTIMATE (MUSCLE HEAT)',
          style: ZunoTextStyles.labelMono(colors.textSecondary),
        ),
        const SizedBox(height: ZunoSpacing.s8),
        ZunoCard(
          child: Row(
            children: <Widget>[
              DotBodyMap(recoveryHeatPct: recoveryMap, pitch: 5),
              const SizedBox(width: ZunoSpacing.s16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'ESTIMATE ONLY',
                      style: ZunoTextStyles.labelMono(colors.caution),
                    ),
                    const SizedBox(height: ZunoSpacing.s8),
                    for (final m in <String>[
                      'chest',
                      'back',
                      'quads',
                      'hamstrings',
                      'shoulders',
                    ])
                      Padding(
                        padding: const EdgeInsets.only(bottom: ZunoSpacing.s4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text(
                              m.toUpperCase(),
                              style: ZunoTextStyles.labelMono(colors.text),
                            ),
                            Text(
                              '${recoveryMap[m] ?? 100}%  (${_weeklySets[m] ?? 0}/$_weeklyTarget)',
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
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s16),
        Text(
          'BODY WEIGHT TREND',
          style: ZunoTextStyles.labelMono(colors.textSecondary),
        ),
        const SizedBox(height: ZunoSpacing.s8),
        ZunoCard(
          child: weightSpots.length < 2
              ? Text(
                  'Log at least 2 weigh-ins in Nutrition -> Body Comp or Weekly Check-in to plot your trend.',
                  style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                )
              : SizedBox(
                  height: 160,
                  child: _DotMatrixLineChart(
                    spots: weightSpots,
                    lineColor: colors.positive,
                  ),
                ),
        ),
      ],
    );
  }
}

final class _MiniScore extends StatelessWidget {
  const _MiniScore({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(label, style: ZunoTextStyles.labelMono(colors.textSecondary)),
        const SizedBox(height: ZunoSpacing.s4),
        Text(value, style: ZunoTextStyles.displayMedium(colors.text)),
      ],
    );
  }
}

final class _DotMatrixLineChart extends StatelessWidget {
  const _DotMatrixLineChart({required this.spots, required this.lineColor});

  final List<FlSpot> spots;
  final Color lineColor;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return LineChart(
      LineChartData(
        gridData: FlGridData(
          drawVerticalLine: false,
          getDrawingHorizontalLine: (_) => FlLine(
            color: colors.line,
            strokeWidth: 1,
            dashArray: <int>[3, 5],
          ),
        ),
        titlesData: const FlTitlesData(
          rightTitles: AxisTitles(),
          topTitles: AxisTitles(),
          bottomTitles: AxisTitles(),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: <LineChartBarData>[
          LineChartBarData(
            spots: spots,
            isCurved: false,
            color: lineColor,
            barWidth: 2,
            dotData: FlDotData(
              getDotPainter: (_, _, _, _) => FlDotCirclePainter(
                radius: 3.5,
                color: lineColor,
                strokeWidth: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
