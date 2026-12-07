import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/uno_mascot.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/nutrition_repository.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/features/calendar/calendar_screen.dart';

/// Home Today screen: week strip, today's planned workout (or pick any other),
/// daily calorie bar, weekly check-in prompt, and thumb-zone primary CTA.
final class TodayScreen extends ConsumerStatefulWidget {
  const TodayScreen({super.key});

  @override
  ConsumerState<TodayScreen> createState() => _TodayScreenState();
}

final class _TodayScreenState extends ConsumerState<TodayScreen> {
  UserSettingsTableData? _settings;
  List<PlanDaysTableData> _planDays = const <PlanDaysTableData>[];
  PlanDaysTableData? _todayDay;
  Set<String> _completedDates = <String>{};
  DailyNutritionTotals? _todayNutrition;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  String _iso(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> _load() async {
    final wRepo = ref.read(workoutRepositoryProvider);
    final sRepo = ref.read(sessionRepositoryProvider);
    final nRepo = ref.read(nutritionRepositoryProvider);

    final settings = await wRepo.getSettings();
    var plan = await wRepo.getActivePlan();
    if (plan == null) {
      final templates = await wRepo.loadSplitTemplates();
      if (templates.isNotEmpty) {
        await wRepo.applySplitTemplate(
          template: templates.first,
          chosenWeekdays: const <int>[1, 2, 3, 4, 5, 6],
        );
        plan = await wRepo.getActivePlan();
      }
    }

    final days = plan != null
        ? await wRepo.getPlanDays(plan.id)
        : <PlanDaysTableData>[];
    final todayWd = DateTime.now().weekday;
    PlanDaysTableData? matched;
    for (final d in days) {
      if (d.weekday == todayWd) {
        matched = d;
        break;
      }
    }
    matched ??= days.isNotEmpty ? days.first : null;

    final sessions = await sRepo.listCompletedSessions();
    final dates = sessions.map((s) => _iso(s.startedAt)).toSet();
    final nutr = await nRepo.getDailyTotals(_iso(DateTime.now()));

    if (mounted) {
      setState(() {
        _settings = settings;
        _planDays = days;
        _todayDay = matched;
        _completedDates = dates;
        _todayNutrition = nutr;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    if (_loading) return const Center(child: DotScanner());

    final now = DateTime.now();
    final monday = now.subtract(Duration(days: now.weekday - 1));
    final kcalTarget = _settings?.calorieTargetKcal ?? 2400;
    final kcalLogged = (_todayNutrition?.kcal ?? 0).round();
    final kcalRatio = kcalTarget > 0
        ? (kcalLogged / kcalTarget).clamp(0.0, 1.0)
        : 0.0;

    return ListView(
      padding: const EdgeInsets.all(ZunoSpacing.s16),
      children: <Widget>[
        // Week strip tapping into full Calendar
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => context.push('/calendar'),
          child: ZunoCard(
            padding: const EdgeInsets.all(ZunoSpacing.s12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      'THIS WEEK',
                      style: ZunoTextStyles.labelMono(colors.textSecondary),
                    ),
                    Text(
                      'CALENDAR ->',
                      style: ZunoTextStyles.labelMono(colors.accentText),
                    ),
                  ],
                ),
                const SizedBox(height: ZunoSpacing.s8),
                Row(
                  children: <Widget>[
                    for (var i = 0; i < 7; i++) ...<Widget>[
                      Expanded(
                        child: _WeekDayCell(
                          date: monday.add(Duration(days: i)),
                          isToday: monday.add(Duration(days: i)).day == now.day,
                          done: _completedDates.contains(
                            _iso(monday.add(Duration(days: i))),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: ZunoSpacing.s16),
        // Nutrition quick scoreboard
        ZunoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    'FUEL TODAY',
                    style: ZunoTextStyles.labelMono(colors.textSecondary),
                  ),
                  Text(
                    '$kcalLogged / $kcalTarget KCAL',
                    style: ZunoTextStyles.displayMedium(colors.text),
                  ),
                ],
              ),
              const SizedBox(height: ZunoSpacing.s8),
              DotProgressRow(progress: kcalRatio, dotCount: 16),
              const SizedBox(height: ZunoSpacing.s8),
              Text(
                'P ${(_todayNutrition?.proteinG ?? 0).round()}g  /  C ${(_todayNutrition?.carbsG ?? 0).round()}g  /  F ${(_todayNutrition?.fatG ?? 0).round()}g',
                style: ZunoTextStyles.labelMono(colors.textSecondary),
              ),
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s16),
        // Weekly check-in entry
        ZunoCard(
          child: Row(
            children: <Widget>[
              const UnoMascot(expression: UnoExpression.idle, size: 48),
              const SizedBox(width: ZunoSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'WEEKLY CHECK-IN',
                      style: ZunoTextStyles.headingMedium(colors.text),
                    ),
                    Text(
                      'Log weight, sleep, and calories for rule-based adjustments.',
                      style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                    ),
                  ],
                ),
              ),
              ZunoButton(
                label: 'LOG',
                fullWidth: false,
                variant: ZunoButtonVariant.secondary,
                onPressed: () => context.push('/checkin'),
              ),
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s24),
        // Primary action placed in the lower thumb zone (03-design.md).
        ZunoCard(
          elevatedTone: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'UP NEXT',
                style: ZunoTextStyles.labelMono(colors.accentText),
              ),
              const SizedBox(height: ZunoSpacing.s4),
              Text(
                _todayDay?.name ?? 'REST DAY',
                style: ZunoTextStyles.headingLarge(colors.text),
              ),
              const SizedBox(height: ZunoSpacing.s12),
              if (_todayDay != null)
                ZunoButton(
                  label: 'START ${_todayDay!.name.toUpperCase()}',
                  onPressed: () async {
                    final sessionId = await ref
                        .read(sessionRepositoryProvider)
                        .startSessionFromPlanDay(_todayDay!);
                    if (context.mounted) {
                      await context.push('/workout/$sessionId');
                    }
                  },
                ),
              if (_planDays.length > 1) ...<Widget>[
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: 'PICK ANOTHER WORKOUT',
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () => context.go('/plan'),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

final class _WeekDayCell extends StatelessWidget {
  const _WeekDayCell({
    required this.date,
    required this.isToday,
    required this.done,
  });

  final DateTime date;
  final bool isToday;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    const letters = <String>['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    return Column(
      children: <Widget>[
        Text(
          letters[date.weekday - 1],
          style: ZunoTextStyles.labelMono(
            isToday ? colors.text : colors.textSecondary,
          ),
        ),
        const SizedBox(height: ZunoSpacing.s4),
        CalendarMarker(
          kind: done ? CalendarDayKind.completed : CalendarDayKind.planned,
        ),
      ],
    );
  }
}
