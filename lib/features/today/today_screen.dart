import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/router/app_router.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/uno_tv_mascot.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/nutrition_repository.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/data/repositories/workout_repository.dart';
import 'package:zuno/features/tutorial/uno_tutorial_overlay.dart';

/// Home tab: clear action-first layout inspired by Hevy & MacroFactor.
/// Shows today's workout front-and-center, weekly consistency pills,
/// daily calories & protein progress, and Coach Uno's weekly check-in.
final class TodayScreen extends ConsumerStatefulWidget {
  const TodayScreen({super.key});

  @override
  ConsumerState<TodayScreen> createState() => _TodayScreenState();
}

final class _TodayScreenState extends ConsumerState<TodayScreen> {
  UserSettingsTableData? _settings;
  PlanDaysTableData? _todayDay;
  List<String> _todayExercises = const <String>[];
  Set<String> _completedDates = <String>{};
  DailyNutritionTotals? _todayNutrition;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final router = ref.read(appRouterProvider);
        unawaited(
          ref.read(unoTutorialControllerProvider.notifier).startIfNeeded(router),
        );
      }
    });
  }

  String _iso(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  String _friendlyDate(DateTime d) {
    const days = <String>[
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = <String>[
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${days[d.weekday - 1]}, ${months[d.month - 1]} ${d.day}';
  }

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

    final preview = <String>[];
    if (matched != null) {
      final planExs = await wRepo.getPlanExercises(matched.id);
      for (final p in planExs) {
        final cat = await wRepo.getExerciseBySlug(p.exerciseSlug);
        preview.add(cat?.name ?? p.exerciseSlug);
      }
    }

    final sessions = await sRepo.listCompletedSessions();
    final dates = sessions.map((s) => _iso(s.startedAt)).toSet();
    final nutr = await nRepo.getDailyTotals(_iso(DateTime.now()));

    if (mounted) {
      setState(() {
        _settings = settings;
        _todayDay = matched;
        _todayExercises = preview;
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
    final name = _settings?.preferredName?.trim();
    final greeting = (name != null && name.isNotEmpty)
        ? 'Ready to train, $name?'
        : 'Ready to train?';

    var doneThisWeek = 0;
    for (var i = 0; i < 7; i++) {
      if (_completedDates.contains(_iso(monday.add(Duration(days: i))))) {
        doneThisWeek++;
      }
    }

    final previewLine = _todayExercises.isEmpty
        ? 'Tap Edit to pick exercises for this workout'
        : (_todayExercises.length <= 3
              ? _todayExercises.join(', ')
              : '${_todayExercises.take(3).join(', ')} +${_todayExercises.length - 3} more');

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        ZunoSpacing.s16,
        ZunoSpacing.s16,
        ZunoSpacing.s16,
        96,
      ),
      children: <Widget>[
        Text(
          _friendlyDate(now),
          style: ZunoTextStyles.bodyMedium(colors.textSecondary),
        ),
        const SizedBox(height: 2),
        Text(greeting, style: ZunoTextStyles.headingLarge(colors.text)),
        const SizedBox(height: ZunoSpacing.s16),
        // Action-first Today's Workout Hero Card
        ZunoCard(
          elevatedTone: true,
          borderColor: colors.accent.withValues(alpha: 0.35),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    "Today's Workout",
                    style: ZunoTextStyles.bodyMedium(
                      colors.accentText,
                    ).copyWith(fontWeight: FontWeight.w700),
                  ),
                  if (_todayDay != null)
                    GestureDetector(
                      onTap: () async {
                        await context.push('/plan/day/${_todayDay!.id}');
                        await _load();
                      },
                      child: Row(
                        children: <Widget>[
                          Icon(
                            Icons.edit_rounded,
                            size: 14,
                            color: colors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Edit',
                            style: ZunoTextStyles.bodyMedium(
                              colors.textSecondary,
                            ).copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                _todayDay?.name ?? 'Rest Day',
                style: ZunoTextStyles.headingLarge(colors.text),
              ),
              const SizedBox(height: 4),
              Text(
                previewLine,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: ZunoTextStyles.bodyMedium(colors.textSecondary),
              ),
              const SizedBox(height: ZunoSpacing.s16),
              if (_todayDay != null)
                ZunoButton(
                  label: 'Start ${_todayDay!.name}',
                  icon: Icons.play_arrow_rounded,
                  onPressed: () async {
                    final sessionId = await ref
                        .read(sessionRepositoryProvider)
                        .startSessionFromPlanDay(_todayDay!);
                    if (context.mounted) {
                      await context.push('/workout/$sessionId');
                      await _load();
                    }
                  },
                ),
              const SizedBox(height: ZunoSpacing.s8),
              Row(
                children: <Widget>[
                  Expanded(
                    child: ZunoButton(
                      label: 'Empty Workout',
                      icon: Icons.add_rounded,
                      compact: true,
                      variant: ZunoButtonVariant.secondary,
                      onPressed: () async {
                        final sessionId = await ref
                            .read(sessionRepositoryProvider)
                            .startEmptySession();
                        if (context.mounted) {
                          await context.push('/workout/$sessionId');
                          await _load();
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: ZunoSpacing.s8),
                  Expanded(
                    child: ZunoButton(
                      label: 'All Routines',
                      icon: Icons.list_alt_rounded,
                      compact: true,
                      variant: ZunoButtonVariant.secondary,
                      onPressed: () => context.go('/plan'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s16),
        // This Week Strip
        ZunoCard(
          padding: const EdgeInsets.all(ZunoSpacing.s16),
          onTap: () => context.push('/calendar'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    'This Week ($doneThisWeek workouts)',
                    style: ZunoTextStyles.headingMedium(colors.text),
                  ),
                  Row(
                    children: <Widget>[
                      Text(
                        'Calendar',
                        style: ZunoTextStyles.bodyMedium(
                          colors.accentText,
                        ).copyWith(fontWeight: FontWeight.w600),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: colors.accentText,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: ZunoSpacing.s12),
              Row(
                children: <Widget>[
                  for (var i = 0; i < 7; i++)
                    Expanded(
                      child: _WeekDayPill(
                        date: monday.add(Duration(days: i)),
                        isToday: monday.add(Duration(days: i)).day == now.day,
                        done: _completedDates.contains(
                          _iso(monday.add(Duration(days: i))),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s16),
        // Daily Food & Protein Card
        ZunoCard(
          onTap: () => context.go('/food'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    "Today's Food",
                    style: ZunoTextStyles.headingMedium(colors.text),
                  ),
                  Text(
                    '$kcalLogged / $kcalTarget cal',
                    style: ZunoTextStyles.headingMedium(colors.accentText),
                  ),
                ],
              ),
              const SizedBox(height: ZunoSpacing.s8),
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: LinearProgressIndicator(
                  value: kcalRatio,
                  minHeight: 8,
                  backgroundColor: colors.surface2,
                  valueColor: AlwaysStoppedAnimation<Color>(colors.accent),
                ),
              ),
              const SizedBox(height: ZunoSpacing.s12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    'Protein ${(_todayNutrition?.proteinG ?? 0).round()}g  •  Carbs ${(_todayNutrition?.carbsG ?? 0).round()}g  •  Fat ${(_todayNutrition?.fatG ?? 0).round()}g',
                    style: ZunoTextStyles.bodyMedium(
                      colors.textSecondary,
                    ).copyWith(fontSize: 13),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: colors.textSecondary,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s16),
        // Weekly Check-in Card with 2D TV-head Uno
        ZunoCard(
          onTap: () => context.push('/checkin'),
          child: Row(
            children: <Widget>[
              const UnoTvMascot(pose: UnoPose.idle, size: 64),
              const SizedBox(width: ZunoSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Weekly Check-in',
                      style: ZunoTextStyles.headingMedium(colors.text),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Log your weight and sleep so Zuno keeps your plan on track.',
                      style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: ZunoSpacing.s8),
              Icon(Icons.chevron_right_rounded, color: colors.textSecondary),
            ],
          ),
        ),
      ],
    );
  }
}

final class _WeekDayPill extends StatelessWidget {
  const _WeekDayPill({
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
          style: ZunoTextStyles.bodyMedium(
            isToday ? colors.text : colors.textSecondary,
          ).copyWith(
            fontSize: 12,
            fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: done
                ? colors.positive
                : (isToday
                      ? colors.accent.withValues(alpha: 0.16)
                      : colors.surface2),
            shape: BoxShape.circle,
            border: Border.all(
              color: done
                  ? colors.positive
                  : (isToday ? colors.accent : colors.line),
            ),
          ),
          alignment: Alignment.center,
          child: done
              ? const Icon(
                  Icons.check_rounded,
                  size: 16,
                  color: ZunoPalette.pureWhite,
                )
              : Text(
                  '${date.day}',
                  style: ZunoTextStyles.bodyMedium(
                    isToday ? colors.accentText : colors.textSecondary,
                  ).copyWith(fontSize: 12, fontWeight: FontWeight.w600),
                ),
        ),
      ],
    );
  }
}
