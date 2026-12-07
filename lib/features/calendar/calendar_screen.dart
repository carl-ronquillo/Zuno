import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/nutrition_repository.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';

enum CalendarDayKind { completed, planned, rest, missed, pr }

/// Custom dot-matrix month calendar (docs/spec/01-product.md):
/// Completed: solid red dot. Planned: hollow dot. Rest: dash. Missed: crossed
/// dot. PR day: small dot cluster.
final class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

final class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);
  DateTime _selected = DateTime.now();
  Map<String, WorkoutSessionsTableData> _sessionsByDate =
      <String, WorkoutSessionsTableData>{};
  Set<int> _plannedWeekdays = <int>{1, 2, 4, 5};
  DailyNutritionTotals? _selectedDayNutrition;

  @override
  void initState() {
    super.initState();
    _load();
  }

  String _iso(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> _load() async {
    final sessions = await ref
        .read(sessionRepositoryProvider)
        .listCompletedSessions();
    final map = <String, WorkoutSessionsTableData>{};
    for (final s in sessions) {
      map[_iso(s.startedAt)] = s;
    }
    final activePlan = await ref
        .read(workoutRepositoryProvider)
        .getActivePlan();
    final days = activePlan != null
        ? await ref.read(workoutRepositoryProvider).getPlanDays(activePlan.id)
        : <PlanDaysTableData>[];
    final planned = days.map((d) => d.weekday).whereType<int>().toSet();
    final nutr = await ref
        .read(nutritionRepositoryProvider)
        .getDailyTotals(_iso(_selected));
    if (mounted) {
      setState(() {
        _sessionsByDate = map;
        if (planned.isNotEmpty) _plannedWeekdays = planned;
        _selectedDayNutrition = nutr;
      });
    }
  }

  CalendarDayKind _kindFor(DateTime day) {
    final key = _iso(day);
    final session = _sessionsByDate[key];
    if (session != null) {
      return session.prCount > 0
          ? CalendarDayKind.pr
          : CalendarDayKind.completed;
    }
    final isPlannedWeekday = _plannedWeekdays.contains(day.weekday);
    final today = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );
    if (isPlannedWeekday) {
      return day.isBefore(today)
          ? CalendarDayKind.missed
          : CalendarDayKind.planned;
    }
    return CalendarDayKind.rest;
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final daysInMonth = DateTime(_month.year, _month.month + 1, 0).day;
    final firstWeekdayOffset =
        DateTime(_month.year, _month.month, 1).weekday - 1;
    final selectedSession = _sessionsByDate[_iso(_selected)];

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'TRAINING CALENDAR',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(ZunoSpacing.s16),
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              ZunoButton(
                label: 'PREV',
                fullWidth: false,
                variant: ZunoButtonVariant.secondary,
                onPressed: () => setState(
                  () => _month = DateTime(_month.year, _month.month - 1),
                ),
              ),
              Text(
                '${_month.year}-${_month.month.toString().padLeft(2, '0')}',
                style: ZunoTextStyles.displayMedium(colors.text),
              ),
              ZunoButton(
                label: 'NEXT',
                fullWidth: false,
                variant: ZunoButtonVariant.secondary,
                onPressed: () => setState(
                  () => _month = DateTime(_month.year, _month.month + 1),
                ),
              ),
            ],
          ),
          const SizedBox(height: ZunoSpacing.s12),
          ZunoCard(
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    for (final h in const <String>[
                      'M',
                      'T',
                      'W',
                      'T',
                      'F',
                      'S',
                      'S',
                    ])
                      Expanded(
                        child: Center(
                          child: Text(
                            h,
                            style: ZunoTextStyles.labelMono(
                              colors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: ZunoSpacing.s8),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: firstWeekdayOffset + daysInMonth,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    mainAxisSpacing: ZunoSpacing.s4,
                    crossAxisSpacing: ZunoSpacing.s4,
                  ),
                  itemBuilder: (ctx, idx) {
                    if (idx < firstWeekdayOffset) {
                      return const SizedBox.shrink();
                    }
                    final dayNum = idx - firstWeekdayOffset + 1;
                    final date = DateTime(_month.year, _month.month, dayNum);
                    final isSelected = _iso(date) == _iso(_selected);
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () async {
                        setState(() => _selected = date);
                        final nutr = await ref
                            .read(nutritionRepositoryProvider)
                            .getDailyTotals(_iso(date));
                        if (mounted) {
                          setState(() => _selectedDayNutrition = nutr);
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected ? colors.surface2 : colors.surface1,
                          borderRadius: ZunoRadius.smBorder,
                          border: Border.all(
                            color: isSelected ? colors.text : colors.line,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Text(
                              '$dayNum',
                              style: ZunoTextStyles.labelMono(colors.text),
                            ),
                            const SizedBox(height: ZunoSpacing.s4),
                            CalendarMarker(kind: _kindFor(date)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s12),
          ZunoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'DAY SUMMARY: ${_iso(_selected)}',
                  style: ZunoTextStyles.labelMono(colors.textSecondary),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                if (selectedSession != null) ...<Widget>[
                  Text(
                    selectedSession.title,
                    style: ZunoTextStyles.headingMedium(colors.text),
                  ),
                  Text(
                    'Volume ${selectedSession.totalVolumeKg.round()} kg  /  PRs ${selectedSession.prCount}',
                    style: ZunoTextStyles.labelMono(colors.positive),
                  ),
                ] else
                  Text(
                    'No workout logged on this date.',
                    style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                  ),
                const SizedBox(height: ZunoSpacing.s8),
                if (_selectedDayNutrition != null)
                  Text(
                    'Nutrition: ${_selectedDayNutrition!.kcal.round()} kcal (P ${_selectedDayNutrition!.proteinG.round()}g / C ${_selectedDayNutrition!.carbsG.round()}g / F ${_selectedDayNutrition!.fatG.round()}g)',
                    style: ZunoTextStyles.bodyMedium(colors.text),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Renders the exact dot-matrix calendar marker glyph for each day state.
final class CalendarMarker extends StatelessWidget {
  const CalendarMarker({super.key, required this.kind});

  final CalendarDayKind kind;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return switch (kind) {
      CalendarDayKind.completed => Container(
        width: 7,
        height: 7,
        decoration: BoxDecoration(color: colors.accent, shape: BoxShape.circle),
      ),
      CalendarDayKind.planned => Container(
        width: 7,
        height: 7,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: colors.text, width: 1.5),
        ),
      ),
      CalendarDayKind.rest => Container(
        width: 8,
        height: 2,
        color: colors.line,
      ),
      CalendarDayKind.missed => Text(
        'x',
        style: ZunoTextStyles.labelMono(colors.textSecondary),
      ),
      CalendarDayKind.pr => Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              color: colors.accent,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 2),
          Container(
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              color: colors.positive,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    };
  }
}
