import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/anatomy_body_view.dart';
import 'package:zuno/core/widgets/dot_body_map.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/domain/progression_engine.dart';
import 'package:zuno/domain/recovery_and_checkin.dart';

/// Progress & Body Analytics in clear everyday language:
/// Strength progress chart, 3D Male/Female muscle freshness map,
/// weekly sets, push/pull balance, and body weight trend.
final class ProgressScreen extends ConsumerStatefulWidget {
  const ProgressScreen({super.key});

  @override
  ConsumerState<ProgressScreen> createState() => _ProgressScreenState();
}

final class _ProgressScreenState extends ConsumerState<ProgressScreen> {
  String _selectedLiftSlug = 'incline-dumbbell-press';
  List<SessionLiftSummary> _liftHistory = const <SessionLiftSummary>[];
  Map<String, int> _weeklySets = const <String, int>{};
  Map<String, DateTime> _lastTrainedByMuscle = const <String, DateTime>{};
  List<BodyMetricsTableData> _metrics = const <BodyMetricsTableData>[];
  int _completedSessionsCount = 0;
  int _weekStreak = 0;
  int _weeklyTarget = 14;
  bool _loading = true;

  static const List<(String, String)> _trackedLifts = <(String, String)>[
    ('incline-dumbbell-press', 'Incline Press'),
    ('flat-barbell-bench-press', 'Bench Press'),
    ('barbell-back-squat', 'Back Squat'),
    ('romanian-deadlift', 'Romanian Deadlift'),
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
    final lastTrained = await sRepo.lastTrainedAtByMuscle();
    final metrics = await wRepo.listBodyMetrics();
    final sessions = await sRepo.listCompletedSessions();
    final streak = RecoveryAndCheckinEngine.computeActiveWeekStreak(
      sessions.map((s) => s.startedAt).toList(),
    );

    if (mounted) {
      setState(() {
        _weeklyTarget = settings?.weeklyHardSetsTarget ?? 14;
        _liftHistory = history;
        _weeklySets = sets;
        _lastTrainedByMuscle = lastTrained;
        _metrics = metrics;
        _completedSessionsCount = sessions.length;
        _weekStreak = streak;
        _loading = false;
      });
    }
  }

  String _titleCase(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    if (_loading) return const Center(child: DotScanner());

    final now = DateTime.now();
    final pushPull = RecoveryAndCheckinEngine.pushToPullRatio(_weeklySets);
    final recoveryPctMap = <String, int>{
      for (final m in DotBodyMap.muscleClusters.keys)
        m: (() {
          final hardSets = _weeklySets[m] ?? 0;
          final lastAt = _lastTrainedByMuscle[m];
          if (hardSets == 0 || lastAt == null) return 100;
          final hoursElapsed = (now.difference(lastAt).inMinutes / 60.0).clamp(
            0.5,
            168.0,
          );
          return RecoveryAndCheckinEngine.estimateMuscleRecovery(
            muscle: m,
            hardSets: hardSets,
            hoursSinceSession: hoursElapsed,
          ).recoveryPct;
        })(),
    };
    // Convert recovery % (100 = fresh) into fatigue intensity (0 = fresh, 1 = fatigued)
    final muscleHeat = <String, double>{
      for (final entry in recoveryPctMap.entries)
        entry.key: ((100 - entry.value) / 100.0).clamp(0.05, 1.0),
    };

    final strengthSpots = <FlSpot>[
      for (var i = 0; i < _liftHistory.length; i++)
        FlSpot(i.toDouble(), _liftHistory[i].bestE1rmKg),
    ];

    final weightRows = _metrics.where((m) => m.weightKg != null).toList();
    final weightSpots = <FlSpot>[
      for (var i = 0; i < weightRows.length; i++)
        FlSpot(i.toDouble(), weightRows[i].weightKg!),
    ];

    final totalWeeklySets = _weeklySets.values.fold<int>(0, (a, b) => a + b);

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        ZunoSpacing.s16,
        ZunoSpacing.s16,
        ZunoSpacing.s16,
        96,
      ),
      children: <Widget>[
        ZunoSectionHeader(
          title: 'Your Progress',
          subtitle: 'Strength, muscle recovery, and body weight',
          actionLabel: 'Weekly Check-in',
          onAction: () => context.push('/checkin'),
        ),
        const SizedBox(height: ZunoSpacing.s12),
        ZunoCard(
          child: Row(
            children: <Widget>[
              Expanded(
                child: _MiniScore(
                  label: 'Workouts',
                  value: '$_completedSessionsCount',
                ),
              ),
              Expanded(
                child: _MiniScore(
                  label: 'Week streak',
                  value: '${_weekStreak}w',
                ),
              ),
              Expanded(
                child: _MiniScore(
                  label: 'Sets / wk',
                  value: '$totalWeeklySets',
                ),
              ),
              Expanded(
                child: _MiniScore(label: 'Push / Pull', value: '${pushPull}x'),
              ),
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s24),
        const ZunoSectionHeader(
          title: 'Strength Over Time',
          subtitle: 'Estimated top 1-rep strength per exercise',
        ),
        const SizedBox(height: ZunoSpacing.s8),
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _trackedLifts.length,
            separatorBuilder: (_, _) => const SizedBox(width: ZunoSpacing.s8),
            itemBuilder: (ctx, i) {
              final (slug, label) = _trackedLifts[i];
              return ZunoPillChip(
                label: label,
                selected: _selectedLiftSlug == slug,
                onTap: () {
                  setState(() => _selectedLiftSlug = slug);
                  _load();
                },
              );
            },
          ),
        ),
        const SizedBox(height: ZunoSpacing.s8),
        ZunoCard(
          child: strengthSpots.length < 2
              ? Row(
                  children: <Widget>[
                    Icon(
                      Icons.show_chart_rounded,
                      size: 28,
                      color: colors.textSecondary,
                    ),
                    const SizedBox(width: ZunoSpacing.s12),
                    Expanded(
                      child: Text(
                        'Log at least 2 workouts with this exercise to see your strength curve.',
                        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                      ),
                    ),
                  ],
                )
              : SizedBox(
                  height: 170,
                  child: _ProgressLineChart(
                    spots: strengthSpots,
                    lineColor: colors.accent,
                  ),
                ),
        ),
        const SizedBox(height: ZunoSpacing.s24),
        const ZunoSectionHeader(
          title: 'Muscle Freshness',
          subtitle: 'Green = ready to train, Red = worked hard recently',
        ),
        const SizedBox(height: ZunoSpacing.s8),
        ZunoCard(
          child: Column(
            children: <Widget>[
              AnatomyBodyView(
                heatMode: true,
                muscleHeat: muscleHeat,
                height: 260,
              ),
              const SizedBox(height: ZunoSpacing.s16),
              for (final m in const <String>[
                'chest',
                'back',
                'shoulders',
                'quads',
                'hamstrings',
              ]) ...<Widget>[
                _MuscleRecoveryRow(
                  name: _titleCase(m),
                  recoveryPct: recoveryPctMap[m] ?? 100,
                  setsDone: _weeklySets[m] ?? 0,
                  setsTarget: _weeklyTarget,
                ),
                const SizedBox(height: ZunoSpacing.s8),
              ],
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s24),
        ZunoSectionHeader(
          title: 'Body Weight',
          subtitle: 'Track weigh-ins to see your trend',
          actionLabel: 'Log Weight',
          onAction: () => context.push('/food/targets'),
        ),
        const SizedBox(height: ZunoSpacing.s8),
        ZunoCard(
          child: weightSpots.length < 2
              ? Row(
                  children: <Widget>[
                    Icon(
                      Icons.monitor_weight_outlined,
                      size: 28,
                      color: colors.textSecondary,
                    ),
                    const SizedBox(width: ZunoSpacing.s12),
                    Expanded(
                      child: Text(
                        'Log 2 or more weigh-ins in Weekly Check-in or Food Targets to chart your body weight.',
                        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                      ),
                    ),
                  ],
                )
              : SizedBox(
                  height: 160,
                  child: _ProgressLineChart(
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
        Text(
          label,
          style: ZunoTextStyles.bodyMedium(colors.textSecondary)
              .copyWith(fontSize: 12.5),
        ),
        const SizedBox(height: ZunoSpacing.s4),
        Text(value, style: ZunoTextStyles.displayMedium(colors.text)),
      ],
    );
  }
}

final class _MuscleRecoveryRow extends StatelessWidget {
  const _MuscleRecoveryRow({
    required this.name,
    required this.recoveryPct,
    required this.setsDone,
    required this.setsTarget,
  });

  final String name;
  final int recoveryPct;
  final int setsDone;
  final int setsTarget;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final barColor = recoveryPct >= 75
        ? colors.positive
        : (recoveryPct >= 45 ? colors.caution : colors.accent);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              name,
              style: ZunoTextStyles.bodyMedium(colors.text)
                  .copyWith(fontWeight: FontWeight.w600),
            ),
            Text(
              '$recoveryPct% fresh  •  $setsDone / $setsTarget sets',
              style: ZunoTextStyles.bodyMedium(colors.textSecondary)
                  .copyWith(fontSize: 12.5),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: (recoveryPct / 100.0).clamp(0.0, 1.0),
            minHeight: 6,
            backgroundColor: colors.surface2,
            valueColor: AlwaysStoppedAnimation<Color>(barColor),
          ),
        ),
      ],
    );
  }
}

final class _ProgressLineChart extends StatelessWidget {
  const _ProgressLineChart({required this.spots, required this.lineColor});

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
            isCurved: true,
            color: lineColor,
            barWidth: 2.5,
            dotData: FlDotData(
              getDotPainter: (_, _, _, _) => FlDotCirclePainter(
                radius: 4,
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
