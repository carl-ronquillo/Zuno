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
    this.cardAtTop = false,
    this.showFloatingTimerDemo = false,
  });

  final String route;
  final String bubble;
  final String title;
  final String summary;
  final String tip;
  final UnoPose pose;
  final int? highlightTabIndex; // 0..4 bottom nav tab
  final bool cardAtTop;
  final bool showFloatingTimerDemo;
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

/// Global controller driving Uno's real, live app-navigating tour.
final class UnoTutorialController extends Notifier<UnoTutorialState> {
  static const List<UnoTutorialStep> steps = <UnoTutorialStep>[
    UnoTutorialStep(
      route: '/today',
      bubble: "Hi! I'm Uno!",
      title: 'Welcome to Zuno',
      summary:
          'I live right on your screen while you train. Drag me to any edge, shake me to make me dizzy, long-press to tickle me, or tap me anytime to ask gym or meal questions.',
      tip: 'Let me walk you live through every tab so you know where everything is.',
      pose: UnoPose.idle,
      highlightTabIndex: 0,
      cardAtTop: false,
    ),
    UnoTutorialStep(
      route: '/today',
      bubble: 'Start in 1 tap!',
      title: 'Home & Today\'s Lift',
      summary:
          'Today\'s workout always sits right at the top. Tap Start to begin, check your weekly streak circles, or tap the calendar icon above to view past sessions.',
      tip: 'Your daily calories and protein bar update live right below your workout.',
      pose: UnoPose.pointing,
      highlightTabIndex: 0,
      cardAtTop: false,
    ),
    UnoTutorialStep(
      route: '/plan',
      bubble: 'Edit anything!',
      title: 'Workouts & Splits',
      summary:
          'We just jumped to your Workouts tab! Tap Edit on any day to adjust sets, reps, rest time, or swap lifts. You can also switch splits anytime.',
      tip: 'Short on time? Tap Quick on any day for a fast 30-minute workout.',
      pose: UnoPose.pointing,
      highlightTabIndex: 1,
      cardAtTop: false,
    ),
    UnoTutorialStep(
      route: '/exercises-tab',
      bubble: 'Tap any muscle!',
      title: '3D Body & Form Demos',
      summary:
          'Here is your Exercises tab! Tap directly on the 3D Male or Female model to filter lifts, then open any move to see our 3D-shaded realistic machine demos.',
      tip: 'During a workout, tap kg / lbs / plt on any set row to mix weights freely.',
      pose: UnoPose.happy,
      highlightTabIndex: 2,
      cardAtTop: false,
    ),
    UnoTutorialStep(
      route: '/food',
      bubble: 'Fuel your gains!',
      title: 'Food & Protein Log',
      summary:
          'Welcome to your Food tab! Search Filipino dishes and everyday staples, scan barcodes, snap a meal photo, or copy yesterday in one tap.',
      tip: 'Your protein target stays front and center so recovery never lags.',
      pose: UnoPose.pointing,
      highlightTabIndex: 3,
      cardAtTop: false,
    ),
    UnoTutorialStep(
      route: '/progress',
      bubble: 'Watch lifts grow!',
      title: 'Progress & Recovery',
      summary:
          'Your Progress tab tracks strength gains, body weight trends, and shows which muscles are fresh or still recovering on your 3D body.',
      tip: 'Weekly check-ins give clear, plain-English tips when a lift stalls.',
      pose: UnoPose.thinking,
      highlightTabIndex: 4,
      cardAtTop: false,
    ),
    UnoTutorialStep(
      route: '/today',
      bubble: 'Never miss a set!',
      title: 'Floating Rest Timer',
      summary:
          'Turn on "Display over other apps" so your Zuno rest timer floats cleanly even when you switch to music or press Home. When it hits 00:00 it flashes bright red: tap it to jump straight back to Zuno!',
      tip: 'Tap the button below to turn it on now, or anytime later in Settings.',
      pose: UnoPose.happy,
      highlightTabIndex: 0,
      cardAtTop: true,
      showFloatingTimerDemo: true,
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
/// navigate across real tabs while highlighting each area cleanly.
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

    return Material(
      color: Colors.transparent,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final viewW = constraints.maxWidth;
          final viewH = constraints.maxHeight;
          return Stack(
            children: <Widget>[
              // Semi-transparent framing scrim that keeps the real app visible!
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {}, // prevents stray taps underneath while touring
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
                          Colors.black.withValues(alpha: 0.78),
                          Colors.black.withValues(alpha: 0.42),
                          Colors.black.withValues(alpha: 0.16),
                        ],
                        stops: const <double>[0.0, 0.55, 1.0],
                      ),
                    ),
                  ),
                ),
              ),

              // Pulsing highlight marker above the currently active bottom tab!
              if (step.highlightTabIndex != null &&
                  !step.showFloatingTimerDemo &&
                  viewW > 80)
                Positioned(
                  left: (((viewW / 5.0) * step.highlightTabIndex!) +
                          (viewW / 10.0) -
                          30)
                      .clamp(8.0, math.max(8.0, viewW - 68)),
                  bottom: bottomPad + 56,
                  child: const _BottomTabSpotlight(),
                ),

              // Live coach card positioned so the real screen stays visible!
              Positioned(
                left: 14,
                right: 14,
                top: step.cardAtTop ? (topPad + 16) : null,
                bottom: step.cardAtTop ? null : (bottomPad + 86),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: math.max(
                      260.0,
                      viewH * (step.showFloatingTimerDemo ? 0.84 : 0.72),
                    ),
                  ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: SingleChildScrollView(
                    key: ValueKey<int>(tour.stepIndex),
                    child: Container(
                      padding: const EdgeInsets.all(ZunoSpacing.s16),
                      decoration: BoxDecoration(
                        color: colors.surface1,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: colors.accent.withValues(alpha: 0.65),
                          width: 1.5,
                        ),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.48),
                            blurRadius: 24,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          // Top row: Live Tour badge + Skip
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: colors.accent.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Live Tour  •  ${tour.stepIndex + 1} of $total',
                                  style: ZunoTextStyles.labelMono(
                                    colors.accentText,
                                  ),
                                ),
                              ),
                              if (!isLast)
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () => ctrl.finish(widget.router),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    child: Text(
                                      'Skip',
                                      style: ZunoTextStyles.bodyMedium(
                                        colors.textSecondary,
                                      ).copyWith(fontWeight: FontWeight.w700),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: ZunoSpacing.s12),

                          // Uno + Speech Bubble + Title
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              UnoTvMascot(pose: step.pose, size: 78),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    UnoSpeechBubble(
                                      text: step.bubble,
                                      tailDirection: UnoBubbleTail.bottomLeft,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      step.title,
                                      style: ZunoTextStyles.headingLarge(
                                        colors.text,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: ZunoSpacing.s12),

                          // Interactive Animated Floating Timer Walkthrough!
                          if (step.showFloatingTimerDemo) ...<Widget>[
                            const _FloatingTimerWalkthroughAnim(),
                            const SizedBox(height: ZunoSpacing.s12),
                          ],

                          // Plain-English explanation
                          Text(
                            step.summary,
                            style: ZunoTextStyles.bodyMedium(
                              colors.text,
                            ).copyWith(height: 1.42),
                          ),
                          const SizedBox(height: 10),

                          // Tip box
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

                          // Working permission button right inside Step 7!
                          if (step.showFloatingTimerDemo) ...<Widget>[
                            const SizedBox(height: ZunoSpacing.s12),
                            ZunoButton(
                              label: _overlayPermGranted
                                  ? 'Floating Rest Timer Ready!'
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

                          // Progress dots
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              for (var i = 0; i < total; i++)
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 3,
                                  ),
                                  width: i == tour.stepIndex ? 22 : 7,
                                  height: 7,
                                  decoration: BoxDecoration(
                                    color: i == tour.stepIndex
                                        ? colors.accent
                                        : colors.line,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: ZunoSpacing.s12),

                          // Back / Next buttons
                          Row(
                            children: <Widget>[
                              if (tour.stepIndex > 0) ...<Widget>[
                                Expanded(
                                  child: ZunoButton(
                                    label: 'Back',
                                    compact: true,
                                    variant: ZunoButtonVariant.secondary,
                                    onPressed: () => ctrl.back(widget.router),
                                  ),
                                ),
                                const SizedBox(width: ZunoSpacing.s8),
                              ],
                              Expanded(
                                flex: 2,
                                child: ZunoButton(
                                  label: isLast ? "Let's Lift!" : 'Next Stop',
                                  icon: isLast
                                      ? Icons.rocket_launch_rounded
                                      : Icons.arrow_forward_rounded,
                                  compact: true,
                                  onPressed: () => ctrl.next(widget.router),
                                ),
                              ),
                            ],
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

/// Pulsing spotlight arrow pointing right at the active bottom navigation tab.
final class _BottomTabSpotlight extends StatefulWidget {
  const _BottomTabSpotlight();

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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 60,
              height: 24,
              decoration: BoxDecoration(
                color: colors.accent,
                borderRadius: BorderRadius.circular(12),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: colors.accent.withValues(alpha: 0.5),
                    blurRadius: 12,
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Text(
                'HERE',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.0,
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
    );
  }
}

/// Live animated mini-phone walkthrough demonstrating the exact Floating Rest
/// Timer workflow:
/// 1) Turn ON "Display over other apps" in Android Settings
/// 2) Return to Zuno and tap Home during a rest timer
/// 3) Floating timer counts down over your home screen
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
        final t = _ctrl.value; // 0..1 across 4 phases (0.25 each)
        final phase = (t * 4).floor().clamp(0, 3);
        final localT = (t * 4) - phase;

        final stepCaption = switch (phase) {
          0 => '1. Switch "Display over other apps" ON',
          1 => '2. Start rest in Zuno, then press phone Home',
          2 => '3. Timer floats cleanly over your other apps',
          _ => '4. Flashes red at 00:00: tap it to jump back!',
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
    final phoneW = math.min(size.width * 0.74, 210.0);
    final phoneH = size.height - 8;
    final phoneRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(size.width * 0.5, size.height * 0.5),
        width: phoneW,
        height: phoneH,
      ),
      const Radius.circular(16),
    );

    // Phone shell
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
      // Phase 1: Android "Display over other apps" settings toggle switching ON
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

      // Animated toggle switch flipping ON around localT = 0.45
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
      // Finger tap ripple right on toggle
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
      // Phase 2: Inside Zuno with rest running -> pressing Home button
      _drawText(
        canvas,
        'ZUNO WORKOUT',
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
      // Bottom Android Home pill being tapped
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
      // Phase 3: Phone Home Screen icons + sleek Floating Zuno Timer counting down!
      for (var row = 0; row < 2; row++) {
        for (var col = 0; col < 4; col++) {
          final ix = inner.left + 24 + col * ((inner.width - 48) / 3);
          final iy = inner.top + 38 + row * 34;
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromCenter(center: Offset(ix, iy), width: 20, height: 20),
              const Radius.circular(6),
            ),
            Paint()..color = Colors.white.withValues(alpha: 0.14),
          );
        }
      }
      // Floating pill counting 00:03 -> 00:02 -> 00:01
      final sec = (3 - (localT * 3).floor()).clamp(1, 3);
      final pill = RRect.fromRectAndRadius(
        Rect.fromLTWH(inner.right - 88, inner.top + 8, 82, 36),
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
        '00:0$sec',
        Offset(pill.center.dx, pill.center.dy - 2),
        13,
        Colors.white,
      );
      // Progress strip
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
      // Phase 4: Bold flashing RED 00:00 -> tap -> jumps back into Zuno!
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
            width: 112,
            height: 44,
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
          '00:00',
          Offset(pill.center.dx, pill.center.dy - 5),
          15,
          flash ? Colors.white : accent,
        );
        _drawText(
          canvas,
          'TAP TO OPEN',
          Offset(pill.center.dx, pill.center.dy + 12),
          7.5,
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
