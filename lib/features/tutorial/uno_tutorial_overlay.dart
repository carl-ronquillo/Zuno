import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/uno_tv_mascot.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/features/workout/rest_timer_controller.dart';

const String kUnoTutorialSeenKey = 'zuno_uno_tutorial_seen_v1';

enum TutorialVisualMode {
  none,
  startWorkout,
  logSets,
  floatingTimer,
}

@immutable
final class UnoTutorialStep {
  const UnoTutorialStep({
    required this.route,
    required this.bubble,
    required this.title,
    required this.summary,
    required this.tip,
    required this.pose,
    this.highlightTabIndex,
    this.tabSpotlightLabel,
    this.cardAtTop = false,
    this.visualMode = TutorialVisualMode.none,
  });

  final String route;
  final String bubble;
  final String title;
  final String summary;
  final String tip;
  final UnoPose pose;
  final int? highlightTabIndex; // 0..4 bottom nav tab
  final String? tabSpotlightLabel;
  final bool cardAtTop;
  final TutorialVisualMode visualMode;

  bool get showFloatingTimerDemo =>
      visualMode == TutorialVisualMode.floatingTimer;
}

@immutable
final class UnoTutorialState {
  const UnoTutorialState({required this.isActive, required this.stepIndex});

  const UnoTutorialState.inactive() : isActive = false, stepIndex = 0;

  final bool isActive;
  final int stepIndex;

  UnoTutorialStep get currentStep =>
      UnoTutorialController.steps[stepIndex.clamp(
        0,
        UnoTutorialController.steps.length - 1,
      )];
}

final unoTutorialControllerProvider =
    NotifierProvider<UnoTutorialController, UnoTutorialState>(
      UnoTutorialController.new,
    );

/// Global controller driving Uno's live app-navigating tour.
final class UnoTutorialController extends Notifier<UnoTutorialState> {
  static const List<UnoTutorialStep> steps = <UnoTutorialStep>[
    UnoTutorialStep(
      route: '/today',
      bubble: "Hi! I'm Uno!",
      title: 'Welcome to Zuno',
      summary:
          'I stay right on your screen while you train. Drag me anywhere out of the way, or tap me anytime to ask workout, form, or meal questions.',
      tip: 'This quick live tour moves through the real tabs so you know where everything lives.',
      pose: UnoPose.idle,
      highlightTabIndex: 0,
      tabSpotlightLabel: 'HOME',
      cardAtTop: false,
    ),
    UnoTutorialStep(
      route: '/today',
      bubble: 'Start in 1 tap!',
      title: 'How to Start a Workout',
      summary:
          'Your next scheduled workout is always ready right on Home. Tap the red Start button to open your checklist, then tap Exercise 1 to begin.',
      tip: 'Want a different day? Open Workouts below and tap Start Workout on any day.',
      pose: UnoPose.pointing,
      highlightTabIndex: 0,
      tabSpotlightLabel: 'HOME',
      cardAtTop: false,
      visualMode: TutorialVisualMode.startWorkout,
    ),
    UnoTutorialStep(
      route: '/plan',
      bubble: 'Super easy logging!',
      title: 'How to Log Sets & Finish',
      summary:
          'Inside an exercise, type your weight and reps, then tap the checkmark on the right. Your rest timer starts automatically, and tap Finish at the top when done.',
      tip: 'Tap kg, lbs, or plt on any set row to mix plates and weights freely.',
      pose: UnoPose.happy,
      highlightTabIndex: 1,
      tabSpotlightLabel: 'WORKOUTS',
      cardAtTop: false,
      visualMode: TutorialVisualMode.logSets,
    ),
    UnoTutorialStep(
      route: '/plan',
      bubble: 'Edit anything!',
      title: 'Workouts & Splits',
      summary:
          'Here is your Workouts tab. Tap Edit Routine on any day to adjust sets, reps, rest time, or swap lifts. You can switch splits anytime.',
      tip: 'Short on time? Tap Quick 30-Min on any day for a fast session.',
      pose: UnoPose.pointing,
      highlightTabIndex: 1,
      tabSpotlightLabel: 'WORKOUTS',
      cardAtTop: false,
    ),
    UnoTutorialStep(
      route: '/exercises-tab',
      bubble: 'Tap any muscle!',
      title: '3D Body & Form Guides',
      summary:
          'Here is your Exercises tab. Tap directly on the 3D Male or Female model to filter lifts, then open any exercise to watch realistic 3D equipment form demos.',
      tip: 'Every form guide includes plain-English cues and busy-machine swaps.',
      pose: UnoPose.happy,
      highlightTabIndex: 2,
      tabSpotlightLabel: 'EXERCISES',
      cardAtTop: false,
    ),
    UnoTutorialStep(
      route: '/food',
      bubble: 'Fuel your gains!',
      title: 'Food & Protein Log',
      summary:
          'Welcome to your Food tab. Search Filipino dishes and everyday staples, scan barcodes, snap a meal photo, or copy yesterday in one tap.',
      tip: 'Your daily protein goal stays front and center so recovery never lags.',
      pose: UnoPose.pointing,
      highlightTabIndex: 3,
      tabSpotlightLabel: 'FOOD',
      cardAtTop: false,
    ),
    UnoTutorialStep(
      route: '/progress',
      bubble: 'Watch lifts grow!',
      title: 'Progress & Recovery',
      summary:
          'Your Progress tab tracks strength gains, body weight trends, and highlights which muscles are fresh or still recovering on your 3D body.',
      tip: 'Weekly check-ins give clear, plain-English suggestions if a lift slows down.',
      pose: UnoPose.thinking,
      highlightTabIndex: 4,
      tabSpotlightLabel: 'PROGRESS',
      cardAtTop: false,
    ),
    UnoTutorialStep(
      route: '/today',
      bubble: 'Never miss a set!',
      title: 'Floating Rest Timer',
      summary:
          'Turn on "Display over other apps" so your Rest Timer floats cleanly while you switch to music or press Home. Tap the floating timer anytime (counting down or flashing red at 00:00) to jump straight back to Zuno.',
      tip: 'Tap the button below to turn it on now, or anytime later in Settings.',
      pose: UnoPose.happy,
      highlightTabIndex: 0,
      tabSpotlightLabel: 'HOME',
      cardAtTop: true,
      visualMode: TutorialVisualMode.floatingTimer,
    ),
  ];

  @override
  UnoTutorialState build() => const UnoTutorialState.inactive();

  Future<void> startIfNeeded(GoRouter router) async {
    if (state.isActive) return;
    final prefs = await SharedPreferences.getInstance();
    final seen = prefs.getBool(kUnoTutorialSeenKey) ?? false;
    if (seen) return;
    start(router);
  }

  void start(GoRouter router) {
    state = const UnoTutorialState(isActive: true, stepIndex: 0);
    _navigateToStep(router, 0);
  }

  void jumpTo(GoRouter router, int idx) {
    final target = idx.clamp(0, steps.length - 1);
    unawaited(HapticFeedback.selectionClick());
    state = UnoTutorialState(isActive: true, stepIndex: target);
    _navigateToStep(router, target);
  }

  void next(GoRouter router) {
    unawaited(HapticFeedback.selectionClick());
    if (state.stepIndex < steps.length - 1) {
      final nextIdx = state.stepIndex + 1;
      state = UnoTutorialState(isActive: true, stepIndex: nextIdx);
      _navigateToStep(router, nextIdx);
    } else {
      unawaited(finish(router));
    }
  }

  void back(GoRouter router) {
    if (state.stepIndex <= 0) return;
    unawaited(HapticFeedback.selectionClick());
    final prevIdx = state.stepIndex - 1;
    state = UnoTutorialState(isActive: true, stepIndex: prevIdx);
    _navigateToStep(router, prevIdx);
  }

  Future<void> finish(GoRouter router) async {
    state = const UnoTutorialState.inactive();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(kUnoTutorialSeenKey, true);
    router.go('/today');
  }

  void _navigateToStep(GoRouter router, int idx) {
    final target = steps[idx].route;
    router.go(target);
  }
}

/// Global live interactive tour overlay mounted above the app shell so Uno can
/// navigate across real tabs while clearly spotlighting each step.
final class UnoLiveTutorialOverlay extends ConsumerStatefulWidget {
  const UnoLiveTutorialOverlay({super.key, required this.router});

  final GoRouter router;

  @override
  ConsumerState<UnoLiveTutorialOverlay> createState() =>
      _UnoLiveTutorialOverlayState();
}

final class _UnoLiveTutorialOverlayState
    extends ConsumerState<UnoLiveTutorialOverlay> {
  bool _overlayPermGranted = false;
  bool _checkedPermForStep = false;

  Future<void> _refreshPermission() async {
    final granted = await ref
        .read(restTimerProvider.notifier)
        .hasOverlayPermission();
    if (mounted) {
      setState(() => _overlayPermGranted = granted);
    }
  }

  Future<void> _requestFloatingPermission() async {
    final granted = await ref
        .read(restTimerProvider.notifier)
        .requestOverlayPermission();
    if (mounted) {
      setState(() => _overlayPermGranted = granted);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tour = ref.watch(unoTutorialControllerProvider);
    if (!tour.isActive) return const SizedBox.shrink();

    final step = tour.currentStep;
    final colors = ZunoColors.of(context);
    final total = UnoTutorialController.steps.length;
    final isLast = tour.stepIndex == total - 1;
    final ctrl = ref.read(unoTutorialControllerProvider.notifier);

    if (step.showFloatingTimerDemo && !_checkedPermForStep) {
      _checkedPermForStep = true;
      unawaited(_refreshPermission());
    } else if (!step.showFloatingTimerDemo) {
      _checkedPermForStep = false;
    }

    final bottomPad = MediaQuery.paddingOf(context).bottom;
    final topPad = MediaQuery.paddingOf(context).top;
    final progressRatio = (tour.stepIndex + 1) / total;

    return Material(
      color: Colors.transparent,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final viewW = constraints.maxWidth;
          final viewH = constraints.maxHeight;
          return Stack(
            children: <Widget>[
              // Soft directional framing scrim that keeps the live app visible
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {},
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: step.cardAtTop
                            ? Alignment.topCenter
                            : Alignment.bottomCenter,
                        end: step.cardAtTop
                            ? Alignment.bottomCenter
                            : Alignment.topCenter,
                        colors: <Color>[
                          Colors.black.withValues(alpha: 0.80),
                          Colors.black.withValues(alpha: 0.44),
                          Colors.black.withValues(alpha: 0.14),
                        ],
                        stops: const <double>[0.0, 0.54, 1.0],
                      ),
                    ),
                  ),
                ),
              ),

              // Named pulsing spotlight indicator above the active bottom tab
              if (step.highlightTabIndex != null &&
                  !step.showFloatingTimerDemo &&
                  viewW > 80)
                Positioned(
                  left: (((viewW / 5.0) * step.highlightTabIndex!) +
                          (viewW / 10.0) -
                          46)
                      .clamp(8.0, math.max(8.0, viewW - 100)),
                  bottom: bottomPad + 58,
                  child: _BottomTabSpotlight(
                    label: step.tabSpotlightLabel ?? 'HERE',
                  ),
                ),

              // Sleek floating Uno Guide Card
              Positioned(
                left: 14,
                right: 14,
                top: step.cardAtTop ? (topPad + 14) : null,
                bottom: step.cardAtTop ? null : (bottomPad + 98),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: math.max(
                      270.0,
                      viewH * (step.showFloatingTimerDemo ? 0.85 : 0.74),
                    ),
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    child: SingleChildScrollView(
                      key: ValueKey<int>(tour.stepIndex),
                      child: Container(
                        decoration: BoxDecoration(
                          color: colors.surface1,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: colors.accent.withValues(alpha: 0.60),
                            width: 1.5,
                          ),
                          boxShadow: <BoxShadow>[
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.52),
                              blurRadius: 28,
                              offset: const Offset(0, 12),
                            ),
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            // Top smooth linear progress bar
                            Container(
                              height: 4,
                              color: colors.surface2,
                              alignment: Alignment.centerLeft,
                              child: FractionallySizedBox(
                                widthFactor: progressRatio,
                                child: Container(color: colors.accent),
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.all(ZunoSpacing.s16),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: <Widget>[
                                  // Top header: Step pill + Skip
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: <Widget>[
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: colors.accent.withValues(
                                            alpha: 0.16,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Text(
                                          'STEP ${tour.stepIndex + 1} OF $total',
                                          style: ZunoTextStyles.labelMono(
                                            colors.accentText,
                                          ),
                                        ),
                                      ),
                                      if (!isLast)
                                        GestureDetector(
                                          behavior: HitTestBehavior.opaque,
                                          onTap: () =>
                                              ctrl.finish(widget.router),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 5,
                                            ),
                                            decoration: BoxDecoration(
                                              color: colors.surface2,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                color: colors.line,
                                              ),
                                            ),
                                            child: Text(
                                              'Skip',
                                              style: ZunoTextStyles.bodyMedium(
                                                colors.textSecondary,
                                              ).copyWith(
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: ZunoSpacing.s12),

                                  // Uno + Speech Bubble + Title
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: <Widget>[
                                      UnoTvMascot(pose: step.pose, size: 74),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            UnoSpeechBubble(
                                              text: step.bubble,
                                              tailDirection:
                                                  UnoBubbleTail.bottomLeft,
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              step.title,
                                              style:
                                                  ZunoTextStyles.headingLarge(
                                                    colors.text,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: ZunoSpacing.s12),

                                  // Visual walkthrough widgets for key workflows
                                  if (step.visualMode ==
                                      TutorialVisualMode.startWorkout) ...<
                                    Widget
                                  >[
                                    const _StartWorkoutPreviewCard(),
                                    const SizedBox(height: ZunoSpacing.s12),
                                  ] else if (step.visualMode ==
                                      TutorialVisualMode.logSets) ...<Widget>[
                                    const _LogSetWalkthroughAnim(),
                                    const SizedBox(height: ZunoSpacing.s12),
                                  ] else if (step.visualMode ==
                                      TutorialVisualMode.floatingTimer) ...<
                                    Widget
                                  >[
                                    const _FloatingTimerWalkthroughAnim(),
                                    const SizedBox(height: ZunoSpacing.s12),
                                  ],

                                  // Plain-English explanation
                                  Text(
                                    step.summary,
                                    style: ZunoTextStyles.bodyMedium(
                                      colors.text,
                                    ).copyWith(height: 1.44),
                                  ),
                                  const SizedBox(height: 10),

                                  // Helpful tip pill
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: colors.surface2,
                                      borderRadius: ZunoRadius.smBorder,
                                      border: Border.all(color: colors.line),
                                    ),
                                    child: Row(
                                      children: <Widget>[
                                        Icon(
                                          Icons.lightbulb_outline_rounded,
                                          size: 16,
                                          color: colors.accent,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            step.tip,
                                            style: ZunoTextStyles.bodyMedium(
                                              colors.textSecondary,
                                            ).copyWith(fontSize: 12.5),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Live overlay permission action inside final step
                                  if (step.showFloatingTimerDemo) ...<Widget>[
                                    const SizedBox(height: ZunoSpacing.s12),
                                    ZunoButton(
                                      label: _overlayPermGranted
                                          ? 'Floating Rest Timer Ready'
                                          : 'Turn On Floating Rest Timer',
                                      icon: _overlayPermGranted
                                          ? Icons.check_circle_rounded
                                          : Icons.picture_in_picture_alt_rounded,
                                      compact: true,
                                      variant: _overlayPermGranted
                                          ? ZunoButtonVariant.secondary
                                          : ZunoButtonVariant.primary,
                                      onPressed: _overlayPermGranted
                                          ? null
                                          : _requestFloatingPermission,
                                    ),
                                  ],

                                  const SizedBox(height: ZunoSpacing.s12),

                                  // Tappable progress dots for instant step navigation
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: <Widget>[
                                      for (var i = 0; i < total; i++)
                                        GestureDetector(
                                          behavior: HitTestBehavior.opaque,
                                          onTap: () =>
                                              ctrl.jumpTo(widget.router, i),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 3,
                                              vertical: 4,
                                            ),
                                            child: AnimatedContainer(
                                              duration: const Duration(
                                                milliseconds: 200,
                                              ),
                                              width: i == tour.stepIndex
                                                  ? 22
                                                  : 8,
                                              height: 8,
                                              decoration: BoxDecoration(
                                                color: i == tour.stepIndex
                                                    ? colors.accent
                                                    : i < tour.stepIndex
                                                        ? colors.accent
                                                            .withValues(
                                                              alpha: 0.42,
                                                            )
                                                        : colors.line,
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: ZunoSpacing.s12),

                                  // Navigation controls
                                  Row(
                                    children: <Widget>[
                                      if (tour.stepIndex > 0) ...<Widget>[
                                        Expanded(
                                          child: ZunoButton(
                                            label: 'Back',
                                            compact: true,
                                            variant:
                                                ZunoButtonVariant.secondary,
                                            onPressed: () =>
                                                ctrl.back(widget.router),
                                          ),
                                        ),
                                        const SizedBox(width: ZunoSpacing.s8),
                                      ],
                                      Expanded(
                                        flex: 2,
                                        child: ZunoButton(
                                          label: isLast
                                              ? "Let's Lift!"
                                              : 'Next Step',
                                          icon: isLast
                                              ? Icons.rocket_launch_rounded
                                              : Icons.arrow_forward_rounded,
                                          compact: true,
                                          onPressed: () =>
                                              ctrl.next(widget.router),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Clear 3-step visual flow showing non-tech users how to start a workout.
final class _StartWorkoutPreviewCard extends StatelessWidget {
  const _StartWorkoutPreviewCard();

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.line),
      ),
      child: Row(
        children: <Widget>[
          _FlowPill(
            step: '1',
            icon: Icons.play_arrow_rounded,
            label: 'Tap Start',
            highlight: true,
          ),
          Icon(
            Icons.chevron_right_rounded,
            size: 18,
            color: colors.textSecondary,
          ),
          _FlowPill(
            step: '2',
            icon: Icons.fitness_center_rounded,
            label: 'Open Lift 1',
            highlight: false,
          ),
          Icon(
            Icons.chevron_right_rounded,
            size: 18,
            color: colors.textSecondary,
          ),
          _FlowPill(
            step: '3',
            icon: Icons.check_circle_rounded,
            label: 'Log Sets',
            highlight: false,
          ),
        ],
      ),
    );
  }
}

final class _FlowPill extends StatelessWidget {
  const _FlowPill({
    required this.step,
    required this.icon,
    required this.label,
    required this.highlight,
  });

  final String step;
  final IconData icon;
  final String label;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        decoration: BoxDecoration(
          color: highlight
              ? colors.accent.withValues(alpha: 0.16)
              : colors.surface2,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: highlight ? colors.accent : colors.line,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              icon,
              size: 18,
              color: highlight ? colors.accent : colors.text,
            ),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                style: ZunoTextStyles.bodyMedium(
                  highlight ? colors.accentText : colors.text,
                ).copyWith(fontSize: 11.5, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Interactive mini-set-logger walkthrough showing:
/// 1) Type Weight & Reps (with kg/lbs/plt unit toggle)
/// 2) Tap the Checkmark -> row turns green & Rest Timer starts
/// 3) Tap Finish at top when all lifts are done!
final class _LogSetWalkthroughAnim extends StatefulWidget {
  const _LogSetWalkthroughAnim();

  @override
  State<_LogSetWalkthroughAnim> createState() => _LogSetWalkthroughAnimState();
}

final class _LogSetWalkthroughAnimState extends State<_LogSetWalkthroughAnim>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 6400),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!ZunoMotion.reduceMotionOf(context)) {
      if (!_ctrl.isAnimating) _ctrl.repeat();
    } else {
      _ctrl.stop();
      _ctrl.value = 0.55;
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        final phase = (_ctrl.value * 3).floor().clamp(0, 2);
        final checked = phase >= 1;
        final finished = phase == 2;
        final caption = switch (phase) {
          0 => '1. Enter your Weight and Reps (or switch kg / lbs / plt)',
          1 => '2. Tap Checkmark: set logs and Rest Timer starts!',
          _ => '3. Tap Finish at the top right to save your workout',
        };

        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: colors.background,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: colors.line),
          ),
          child: Column(
            children: <Widget>[
              // Simulated Set 1 Row
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: checked
                      ? colors.positive.withValues(alpha: 0.14)
                      : colors.surface2,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: checked ? colors.positive : colors.line,
                  ),
                ),
                child: Row(
                  children: <Widget>[
                    Text(
                      'SET 1',
                      style: ZunoTextStyles.labelMono(
                        checked ? colors.positive : colors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _MiniFieldChip(
                      text: '60 kg',
                      focused: phase == 0,
                    ),
                    const SizedBox(width: 6),
                    _MiniFieldChip(
                      text: '10 reps',
                      focused: phase == 0,
                    ),
                    const Spacer(),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: checked ? colors.positive : colors.accent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // Status bar: Rest timer running OR Finish pill highlighted
              Row(
                children: <Widget>[
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: checked && !finished
                            ? colors.accent.withValues(alpha: 0.16)
                            : colors.surface2,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: checked && !finished
                              ? colors.accent
                              : colors.line,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Icon(
                            Icons.timer_rounded,
                            size: 13,
                            color: checked && !finished
                                ? colors.accent
                                : colors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            checked ? 'Rest 01:30' : 'Rest Ready',
                            style: ZunoTextStyles.bodyMedium(
                              checked && !finished
                                  ? colors.accentText
                                  : colors.textSecondary,
                            ).copyWith(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: finished ? colors.positive : colors.surface2,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: finished ? colors.positive : colors.line,
                      ),
                    ),
                    child: Text(
                      'Finish',
                      style: ZunoTextStyles.bodyMedium(
                        finished ? Colors.white : colors.textSecondary,
                      ).copyWith(fontSize: 11.5, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: colors.accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  caption,
                  textAlign: TextAlign.center,
                  style: ZunoTextStyles.bodyMedium(
                    colors.accentText,
                  ).copyWith(fontSize: 11.5, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

final class _MiniFieldChip extends StatelessWidget {
  const _MiniFieldChip({required this.text, required this.focused});

  final String text;
  final bool focused;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: focused ? colors.accent : colors.line,
          width: focused ? 1.4 : 1,
        ),
      ),
      child: Text(
        text,
        style: ZunoTextStyles.bodyMedium(
          colors.text,
        ).copyWith(fontSize: 11.5, fontWeight: FontWeight.w700),
      ),
    );
  }
}

/// Pulsing spotlight badge naming and pointing right at the active bottom tab.
final class _BottomTabSpotlight extends StatefulWidget {
  const _BottomTabSpotlight({required this.label});

  final String label;

  @override
  State<_BottomTabSpotlight> createState() => _BottomTabSpotlightState();
}

final class _BottomTabSpotlightState extends State<_BottomTabSpotlight>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!ZunoMotion.reduceMotionOf(context)) {
      if (!_pulse.isAnimating) _pulse.repeat(reverse: true);
    } else {
      _pulse.stop();
      _pulse.value = 0.0;
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _pulse,
        builder: (context, child) {
          final bob = math.sin(_pulse.value * math.pi) * 6;
          return Transform.translate(offset: Offset(0, -bob), child: child);
        },
        child: SizedBox(
          width: 92,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: colors.accent,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: colors.accent.withValues(alpha: 0.55),
                      blurRadius: 14,
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    widget.label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ),
              Icon(
                Icons.arrow_drop_down_rounded,
                color: colors.accent,
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Live animated mini-phone walkthrough demonstrating the Floating Rest Timer:
/// 1) Turn ON "Display over other apps" in Android Settings
/// 2) Return to Zuno and press Home during a rest timer
/// 3) REST TIMER floats cleanly over your other apps (tap anytime to return!)
/// 4) Flashes bold Racing Red at 00:00 -> tap it to jump back to Zuno!
final class _FloatingTimerWalkthroughAnim extends StatefulWidget {
  const _FloatingTimerWalkthroughAnim();

  @override
  State<_FloatingTimerWalkthroughAnim> createState() =>
      _FloatingTimerWalkthroughAnimState();
}

final class _FloatingTimerWalkthroughAnimState
    extends State<_FloatingTimerWalkthroughAnim>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 9600),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!ZunoMotion.reduceMotionOf(context)) {
      if (!_ctrl.isAnimating) _ctrl.repeat();
    } else {
      _ctrl.stop();
      _ctrl.value = 0.65;
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        final t = _ctrl.value;
        final phase = (t * 4).floor().clamp(0, 3);
        final localT = (t * 4) - phase;

        final stepCaption = switch (phase) {
          0 => '1. Switch "Display over other apps" ON',
          1 => '2. Start rest in Zuno, then press phone Home',
          2 => '3. REST TIMER floats over other apps (tap anytime!)',
          _ => '4. Flashes red at 00:00: tap to jump straight back!',
        };

        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: colors.background,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: colors.line),
          ),
          child: Column(
            children: <Widget>[
              SizedBox(
                height: 122,
                width: double.infinity,
                child: CustomPaint(
                  painter: _FloatingTimerMiniPhonePainter(
                    phase: phase,
                    localT: localT,
                    accent: colors.accent,
                    positive: colors.positive,
                    isDark: colors.isDark,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: colors.accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  stepCaption,
                  textAlign: TextAlign.center,
                  style: ZunoTextStyles.bodyMedium(
                    colors.accentText,
                  ).copyWith(fontSize: 12, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

final class _FloatingTimerMiniPhonePainter extends CustomPainter {
  const _FloatingTimerMiniPhonePainter({
    required this.phase,
    required this.localT,
    required this.accent,
    required this.positive,
    required this.isDark,
  });

  final int phase;
  final double localT;
  final Color accent;
  final Color positive;
  final bool isDark;

  void _drawText(
    Canvas canvas,
    String text,
    Offset center,
    double size,
    Color color, {
    FontWeight weight = FontWeight.w800,
  }) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: size,
          fontWeight: weight,
          letterSpacing: 0.4,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy - tp.height / 2));
  }

  @override
  void paint(Canvas canvas, Size size) {
    final phoneW = math.min(size.width * 0.76, 216.0);
    final phoneH = size.height - 8;
    final phoneRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(size.width * 0.5, size.height * 0.5),
        width: phoneW,
        height: phoneH,
      ),
      const Radius.circular(16),
    );

    canvas.drawRRect(phoneRect, Paint()..color = const Color(0xFF141821));
    canvas.drawRRect(
      phoneRect,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    final inner = phoneRect.outerRect.deflate(6);
    final cx = inner.center.dx;

    if (phase == 0) {
      _drawText(
        canvas,
        'Android Settings',
        Offset(cx, inner.top + 14),
        9.5,
        Colors.white70,
        weight: FontWeight.w600,
      );
      final rowRect = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx, inner.center.dy + 4),
          width: inner.width - 12,
          height: 36,
        ),
        const Radius.circular(10),
      );
      canvas.drawRRect(rowRect, Paint()..color = const Color(0xFF202634));
      _drawText(
        canvas,
        'Display over apps',
        Offset(rowRect.left + 58, rowRect.center.dy),
        9.5,
        Colors.white,
        weight: FontWeight.w700,
      );

      final toggled = ((localT - 0.35) / 0.25).clamp(0.0, 1.0);
      final trackRect = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(rowRect.right - 22, rowRect.center.dy),
          width: 30,
          height: 16,
        ),
        const Radius.circular(8),
      );
      final trackColor = Color.lerp(const Color(0xFF475166), positive, toggled)!;
      canvas.drawRRect(trackRect, Paint()..color = trackColor);
      final thumbX = trackRect.left + 8 + toggled * 14;
      canvas.drawCircle(
        Offset(thumbX, trackRect.center.dy),
        6.2,
        Paint()..color = Colors.white,
      );
      if (localT > 0.22 && localT < 0.65) {
        final r = 8 + ((localT - 0.22) / 0.43) * 12;
        canvas.drawCircle(
          trackRect.center,
          r,
          Paint()
            ..color = accent.withValues(alpha: (1 - (localT - 0.22) / 0.43) * 0.7)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      }
    } else if (phase == 1) {
      _drawText(
        canvas,
        'WORKOUT ACTIVE',
        Offset(cx, inner.top + 14),
        9.5,
        accent,
      );
      final barRect = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx, inner.center.dy - 4),
          width: inner.width - 20,
          height: 32,
        ),
        const Radius.circular(9),
      );
      canvas.drawRRect(barRect, Paint()..color = const Color(0xFF1F2533));
      _drawText(
        canvas,
        'Rest 01:58',
        barRect.center,
        11.5,
        Colors.white,
      );
      final homePill = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx, inner.bottom - 10),
          width: 44,
          height: 6,
        ),
        const Radius.circular(4),
      );
      canvas.drawRRect(homePill, Paint()..color = Colors.white);
      final pulseR = 6 + (math.sin(localT * math.pi * 2).abs()) * 10;
      canvas.drawCircle(
        homePill.center,
        pulseR,
        Paint()
          ..color = accent.withValues(alpha: 0.75)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
      _drawText(
        canvas,
        'Press Home',
        Offset(cx, inner.bottom - 24),
        8.5,
        Colors.white70,
        weight: FontWeight.w600,
      );
    } else if (phase == 2) {
      for (var row = 0; row < 2; row++) {
        for (var col = 0; col < 4; col++) {
          final ix = inner.left + 24 + col * ((inner.width - 48) / 3);
          final iy = inner.top + 40 + row * 32;
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromCenter(center: Offset(ix, iy), width: 20, height: 20),
              const Radius.circular(6),
            ),
            Paint()..color = Colors.white.withValues(alpha: 0.14),
          );
        }
      }
      final sec = (3 - (localT * 3).floor()).clamp(1, 3);
      final pill = RRect.fromRectAndRadius(
        Rect.fromLTWH(inner.right - 98, inner.top + 6, 92, 42),
        const Radius.circular(11),
      );
      canvas.drawRRect(pill, Paint()..color = const Color(0xFF0E1015));
      canvas.drawRRect(
        pill,
        Paint()
          ..color = accent
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6,
      );
      _drawText(
        canvas,
        'REST TIMER',
        Offset(pill.center.dx, pill.top + 10),
        6.8,
        Colors.white70,
      );
      _drawText(
        canvas,
        '00:0$sec',
        Offset(pill.center.dx, pill.center.dy + 3),
        13,
        Colors.white,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            pill.left + 8,
            pill.bottom - 6,
            (pill.width - 16) * (1.0 - localT * 0.8),
            3,
          ),
          const Radius.circular(2),
        ),
        Paint()..color = accent,
      );
    } else {
      final returned = localT > 0.68;
      if (returned) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(inner, const Radius.circular(10)),
          Paint()..color = accent.withValues(alpha: 0.16),
        );
        _drawText(
          canvas,
          'BACK IN ZUNO!',
          Offset(cx, inner.center.dy - 6),
          12,
          Colors.white,
        );
        _drawText(
          canvas,
          'Ready for your next set',
          Offset(cx, inner.center.dy + 12),
          9.5,
          positive,
          weight: FontWeight.w700,
        );
      } else {
        final flash = ((localT * 10).floor()).isEven;
        final pill = RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(cx, inner.center.dy),
            width: 118,
            height: 46,
          ),
          const Radius.circular(13),
        );
        canvas.drawRRect(
          pill,
          Paint()..color = flash ? accent : const Color(0xFF0E1015),
        );
        canvas.drawRRect(
          pill,
          Paint()
            ..color = flash ? Colors.white : accent
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.2,
        );
        _drawText(
          canvas,
          'REST TIMER',
          Offset(pill.center.dx, pill.top + 10),
          6.8,
          flash ? Colors.white : accent,
        );
        _drawText(
          canvas,
          '00:00',
          Offset(pill.center.dx, pill.center.dy + 1),
          15,
          flash ? Colors.white : accent,
        );
        _drawText(
          canvas,
          'TAP TO OPEN',
          Offset(pill.center.dx, pill.bottom - 7),
          7,
          flash ? Colors.white : accent,
        );
        if (localT > 0.42) {
          final tapR = 8 + ((localT - 0.42) / 0.26) * 18;
          canvas.drawCircle(
            pill.center,
            tapR,
            Paint()
              ..color = Colors.white.withValues(alpha: 0.85)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _FloatingTimerMiniPhonePainter oldDelegate) =>
      oldDelegate.phase != phase ||
      oldDelegate.localT != localT ||
      oldDelegate.accent != accent;
}
