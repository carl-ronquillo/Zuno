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
  ActiveWorkoutSummary? _activeWorkout;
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
    final activeWorkout = await sRepo.getActiveInProgressSession();
    final dates = sessions.map((s) => _iso(s.startedAt)).toSet();
    final nutr = await nRepo.getDailyTotals(_iso(DateTime.now()));

    if (mounted) {
      setState(() {
        _settings = settings;
        _todayDay = matched;
        _activeWorkout = activeWorkout;
        _todayExercises = preview;
        _completedDates = dates;
        _todayNutrition = nutr;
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

  Future<void> _confirmDiscardActive(ActiveWorkoutSummary active) async {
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
      await ref.read(sessionRepositoryProvider).discardSession(active.session.id);
      await _load();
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
        if (_activeWorkout != null) ...<Widget>[
          Container(
            padding: const EdgeInsets.all(ZunoSpacing.s16),
            decoration: BoxDecoration(
              color: colors.accent.withValues(alpha: colors.isDark ? 0.16 : 0.09),
              borderRadius: ZunoRadius.mdBorder,
              border: Border.all(color: colors.accent, width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Container(
                      width: 9,
                      height: 9,
                      decoration: BoxDecoration(
                        color: colors.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'WORKOUT IN PROGRESS',
                      style: ZunoTextStyles.labelMono(
                        colors.accentText,
                      ).copyWith(fontWeight: FontWeight.w800),
                    ),
                    const Spacer(),
                    Text(
                      '${now.difference(_activeWorkout!.session.startedAt).inMinutes.clamp(0, 999)}m',
                      style: ZunoTextStyles.labelMono(colors.textSecondary),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  _activeWorkout!.session.title,
                  style: ZunoTextStyles.headingLarge(colors.text),
                ),
                const SizedBox(height: 2),
                Text(
                  '${_activeWorkout!.completedSets} of ${_activeWorkout!.totalTargetSets} sets logged • Your progress is safely saved',
                  style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                ),
                const SizedBox(height: ZunoSpacing.s12),
                Row(
                  children: <Widget>[
                    Expanded(
                      flex: 2,
                      child: ZunoButton(
                        label: 'Resume Workout',
                        icon: Icons.play_arrow_rounded,
                        compact: true,
                        onPressed: () => _resumeActiveWorkout(_activeWorkout!),
                      ),
                    ),
                    const SizedBox(width: ZunoSpacing.s8),
                    Expanded(
                      child: ZunoButton(
                        label: 'Discard',
                        compact: true,
                        variant: ZunoButtonVariant.secondary,
                        onPressed: () => _confirmDiscardActive(_activeWorkout!),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: ZunoSpacing.s12),
        ],
        // Lively Athletic Hero Card with bespoke Olympic Plate watermark backdrop
        Container(
          decoration: BoxDecoration(
            borderRadius: ZunoRadius.mdBorder,
            border: Border.all(color: colors.accent.withValues(alpha: 0.45)),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: colors.isDark
                  ? <Color>[
                      const Color(0xFF1D1F28),
                      const Color(0xFF15171E),
                    ]
                  : <Color>[
                      ZunoPalette.pureWhite,
                      const Color(0xFFF6F2F3),
                    ],
            ),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: colors.accent.withValues(alpha: colors.isDark ? 0.14 : 0.08),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: CustomPaint(
            painter: _AthleticHeroBackdropPainter(
              accent: colors.accent,
              isDark: colors.isDark,
            ),
            child: Padding(
              padding: const EdgeInsets.all(ZunoSpacing.s16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: colors.accent.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Icon(
                                  Icons.bolt_rounded,
                                  size: 13,
                                  color: colors.accent,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  "TODAY'S WORKOUT",
                                  style: ZunoTextStyles.labelMono(
                                    colors.accentText,
                                  ).copyWith(fontWeight: FontWeight.w800),
                                ),
                              ],
                            ),
                          ),
                          if (_todayExercises.isNotEmpty) ...<Widget>[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: colors.surface2,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${_todayExercises.length} lifts',
                                style: ZunoTextStyles.labelMono(
                                  colors.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ],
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
                  const SizedBox(height: 10),
                  Text(
                    _todayDay?.name ?? 'Rest Day',
                    style: ZunoTextStyles.displayMedium(colors.text),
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
                      label: _activeWorkout != null
                          ? 'Resume ${_activeWorkout!.session.title}'
                          : 'Start ${_todayDay!.name}',
                      icon: Icons.play_arrow_rounded,
                      onPressed: () async {
                        if (_activeWorkout != null) {
                          await _resumeActiveWorkout(_activeWorkout!);
                          return;
                        }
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
                children: <Widget>[
                  Expanded(
                    child: _MacroChip(
                      label: 'Protein',
                      value: '${(_todayNutrition?.proteinG ?? 0).round()}g',
                      color: colors.accent,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _MacroChip(
                      label: 'Carbs',
                      value: '${(_todayNutrition?.carbsG ?? 0).round()}g',
                      color: colors.positive,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _MacroChip(
                      label: 'Fat',
                      value: '${(_todayNutrition?.fatG ?? 0).round()}g',
                      color: colors.caution,
                    ),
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

final class _MacroChip extends StatelessWidget {
  const _MacroChip({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            style: ZunoTextStyles.labelMono(color).copyWith(fontSize: 10),
          ),
          const SizedBox(height: 1),
          Text(
            value,
            style: ZunoTextStyles.headingMedium(colors.text).copyWith(
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

/// Bespoke geometric Olympic weight-plate arcs & subtle top-right studio glow
/// for the Home hero card (100% original procedural art, crisp at all DPIs).
final class _AthleticHeroBackdropPainter extends CustomPainter {
  const _AthleticHeroBackdropPainter({
    required this.accent,
    required this.isDark,
  });

  final Color accent;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.92, size.height * 0.18);
    canvas.drawCircle(
      center,
      size.width * 0.52,
      Paint()
        ..shader = RadialGradient(
          colors: <Color>[
            accent.withValues(alpha: isDark ? 0.16 : 0.10),
            accent.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: size.width * 0.52)),
    );
    final ringPaint = Paint()
      ..color = (isDark ? Colors.white : accent).withValues(
        alpha: isDark ? 0.045 : 0.055,
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0;
    canvas.drawCircle(center, 58, ringPaint);
    canvas.drawCircle(center, 92, ringPaint..strokeWidth = 2.0);
  }

  @override
  bool shouldRepaint(covariant _AthleticHeroBackdropPainter oldDelegate) =>
      oldDelegate.accent != accent || oldDelegate.isDark != isDark;
}
