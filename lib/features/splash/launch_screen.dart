import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/utils/app_bootstrap.dart';
import 'package:zuno/core/widgets/zuno_fitness_logo.dart';
import 'package:zuno/data/repositories/session_repository.dart';
import 'package:zuno/features/splash/launch_timeline.dart';

/// Sleek Instagram/Apple-inspired Expanding Hero Reveal launch screen:
/// 1. Anticipation pop-in of Zuno's refined Olympic Weight Plate emblem
/// 2. Crisp Racing Red collar pulse ring + editorial clipped ZUNO reveal
/// 3. Smooth expanding circular hero portal opening cleanly into the app
final class LaunchScreen extends ConsumerStatefulWidget {
  const LaunchScreen({super.key, this.isFirstLaunchOverride, this.onCompleted});

  final bool? isFirstLaunchOverride;
  final VoidCallback? onCompleted;

  @override
  ConsumerState<LaunchScreen> createState() => _LaunchScreenState();
}

final class _LaunchScreenState extends ConsumerState<LaunchScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  bool _started = false;
  bool _hapticFired = false;
  bool _navigated = false;
  bool _sequenceFinished = false;
  bool _holdingForBootstrap = false;
  BootstrapResult? _bootstrapResult;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(
            vsync: this,
            duration: LaunchTimeline.firstLaunchDuration,
          )
          ..addListener(_onTick)
          ..addStatusListener(_onStatus);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    final reduceMotion = ZunoMotion.reduceMotionOf(context);
    final isFirst = widget.isFirstLaunchOverride ?? true;

    _controller.duration = reduceMotion
        ? LaunchTimeline.reduceMotionDuration
        : (isFirst
              ? LaunchTimeline.firstLaunchDuration
              : LaunchTimeline.repeatLaunchDuration);

    unawaited(_controller.forward());
  }

  void _onTick() {
    if (_hapticFired || _holdingForBootstrap) return;
    if (_controller.value >= 0.28 && !ZunoMotion.reduceMotionOf(context)) {
      _hapticFired = true;
      unawaited(HapticFeedback.lightImpact());
    }
  }

  void _onStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed || _holdingForBootstrap) return;
    _sequenceFinished = true;
    if (_bootstrapResult != null) {
      _finishNavigation(_bootstrapResult!);
    } else {
      _holdingForBootstrap = true;
      unawaited(_controller.repeat(min: 0.56, max: 0.68, reverse: true));
    }
  }

  Future<void> _finishNavigation(BootstrapResult result) async {
    if (_navigated || !mounted) return;
    _navigated = true;
    if (widget.onCompleted != null) {
      widget.onCompleted!();
      return;
    }

    // If the user left mid-workout (Home button or app eviction), restore them
    // directly back into their active workout with Home underneath so Back works!
    if (result.initialRoute == '/today') {
      try {
        final active = await ref
            .read(sessionRepositoryProvider)
            .getActiveInProgressSession();
        if (!mounted) return;
        if (active != null) {
          final savedRoute = await SessionRepository.readActiveWorkoutRoute(
            active.session.id,
          );
          if (!mounted) return;
          context.go('/today');
          final target =
              (savedRoute != null &&
                  savedRoute.startsWith('/workout/${active.session.id}'))
              ? savedRoute
              : '/workout/${active.session.id}';
          unawaited(context.push(target));
          return;
        }
      } catch (_) {}
    }

    if (mounted) {
      context.go(result.initialRoute);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<BootstrapResult>>(bootstrapProvider, (_, next) {
      final data = next.asData?.value;
      if (data == null) return;
      _bootstrapResult = data;
      if (widget.isFirstLaunchOverride == null &&
          !data.isFirstLaunch &&
          !ZunoMotion.reduceMotionOf(context) &&
          !_sequenceFinished &&
          _controller.duration == LaunchTimeline.firstLaunchDuration) {
        final current = _controller.value;
        _controller.duration = LaunchTimeline.repeatLaunchDuration;
        unawaited(_controller.forward(from: current));
      }
      if (_sequenceFinished) {
        _finishNavigation(data);
      }
    });

    final currentBootstrap = ref.watch(bootstrapProvider).asData?.value;
    if (currentBootstrap != null && _bootstrapResult == null) {
      _bootstrapResult = currentBootstrap;
    }

    final colors = ZunoColors.of(context);
    final reduceMotion = ZunoMotion.reduceMotionOf(context);

    return Scaffold(
      backgroundColor: colors.background,
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          if (reduceMotion) {
            return _buildReduceMotion(colors, _controller.value);
          }
          return _buildExpandingHeroSequence(colors, _controller.value);
        },
      ),
    );
  }

  Widget _buildReduceMotion(ZunoColors colors, double t) {
    return Center(
      child: Opacity(
        opacity: t.clamp(0.0, 1.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const ZunoFitnessLogo(
              size: 92,
              heroTag: ZunoFitnessLogo.defaultHeroTag,
            ),
            const SizedBox(height: ZunoSpacing.s24),
            Text(
              LaunchTimeline.wordmark,
              style: ZunoTextStyles.displayLarge(colors.text).copyWith(
                letterSpacing: 4.5,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: ZunoSpacing.s8),
            Text(
              'Train smarter. Lift stronger.',
              style: ZunoTextStyles.bodyMedium(colors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandingHeroSequence(ZunoColors colors, double t) {
    // 1. Emblem entrance with overshoot anticipation (0.00 -> 0.34)
    final emblemIn = LaunchTimeline.curved(t, 0.0, 0.34, Curves.easeOutBack);
    final emblemOpacity = LaunchTimeline.interval(t, 0.0, 0.14);

    // 2. Crisp Racing Red collar ring wave (0.14 -> 0.50)
    final ringWave = LaunchTimeline.curved(t, 0.14, 0.50, Curves.easeOutCubic);
    final ringAlpha = (1.0 - ringWave) * (ringWave > 0 ? 0.55 : 0.0);

    // 3. Editorial clipped wordmark slide-up + hairline bar (0.28 -> 0.58)
    final wordIn = LaunchTimeline.curved(t, 0.28, 0.56, Curves.easeOutCubic);
    final tagIn = LaunchTimeline.curved(t, 0.42, 0.64, Curves.easeOutCubic);

    // 4. Expanding Hero Reveal (0.74 -> 1.00):
    // Emblem smoothly expands while radial hero portal sweeps open!
    final expandT = _holdingForBootstrap
        ? 0.0
        : LaunchTimeline.curved(t, 0.74, 1.0, Curves.easeInOutCubic);

    final logoScale = (0.58 + 0.42 * emblemIn) * (1.0 + expandT * 0.42);
    final textExitOpacity = (1.0 - expandT * 1.9).clamp(0.0, 1.0);
    final logoExitOpacity = (1.0 - math.max(0.0, expandT - 0.55) / 0.45).clamp(
      0.0,
      1.0,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxRadius =
            math.sqrt(
              constraints.maxWidth * constraints.maxWidth +
                  constraints.maxHeight * constraints.maxHeight,
            ) *
            0.78;
        final heroRadius = expandT * maxRadius;

        return Stack(
          fit: StackFit.expand,
          children: <Widget>[
            // Deep studio vignette lighting centered behind the Olympic Plate
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 0.85,
                  colors: <Color>[
                    colors.accent.withValues(
                      alpha: (colors.isDark ? 0.16 : 0.09) * emblemOpacity,
                    ),
                    colors.background,
                  ],
                  stops: const <double>[0.0, 0.72],
                ),
              ),
            ),

            // Expanding Hero Reveal circular surface opening smoothly!
            if (expandT > 0.01)
              Center(
                child: Container(
                  width: heroRadius * 2,
                  height: heroRadius * 2,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.surface1.withValues(
                      alpha: (0.94 * expandT).clamp(0.0, 0.94),
                    ),
                    border: Border.all(
                      color: colors.accent.withValues(
                        alpha: ((1.0 - expandT) * 0.75).clamp(0.0, 0.75),
                      ),
                      width: 2.5,
                    ),
                  ),
                ),
              ),

            // Center hero stage
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  SizedBox(
                    width: 156,
                    height: 156,
                    child: Stack(
                      alignment: Alignment.center,
                      children: <Widget>[
                        // Single sleek expanding red ring
                        if (ringAlpha > 0.01)
                          Transform.scale(
                            scale: 0.75 + ringWave * 0.85,
                            child: Container(
                              width: 108,
                              height: 108,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: colors.accent.withValues(
                                    alpha: ringAlpha,
                                  ),
                                  width: 2.4 * (1.0 - ringWave * 0.6),
                                ),
                              ),
                            ),
                          ),
                        // Refined Zuno Olympic Weight Plate emblem
                        Opacity(
                          opacity: (emblemOpacity * logoExitOpacity).clamp(
                            0.0,
                            1.0,
                          ),
                          child: Transform.scale(
                            scale: logoScale,
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: <BoxShadow>[
                                  BoxShadow(
                                    color: colors.accent.withValues(
                                      alpha: 0.24 * emblemOpacity,
                                    ),
                                    blurRadius: 34,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: const ZunoFitnessLogo(
                                size: 108,
                                heroTag: ZunoFitnessLogo.defaultHeroTag,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: ZunoSpacing.s16),
                  // Editorial clipped slide-up ZUNO wordmark
                  ClipRect(
                    child: Opacity(
                      opacity: (wordIn * textExitOpacity).clamp(0.0, 1.0),
                      child: Transform.translate(
                        offset: Offset(0, (1.0 - wordIn) * 26),
                        child: Text(
                          LaunchTimeline.wordmark,
                          style: ZunoTextStyles.displayLarge(colors.text)
                              .copyWith(
                                fontSize: 34,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 9.0 - wordIn * 4.5,
                              ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Precision Racing Red accent bar
                  Opacity(
                    opacity: (wordIn * textExitOpacity).clamp(0.0, 1.0),
                    child: Container(
                      width: 44 * wordIn,
                      height: 3,
                      decoration: BoxDecoration(
                        color: colors.accent,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Clean gym tagline
                  Opacity(
                    opacity: (tagIn * textExitOpacity).clamp(0.0, 1.0),
                    child: Transform.translate(
                      offset: Offset(0, (1.0 - tagIn) * 10),
                      child: Text(
                        'Train smarter. Lift stronger.',
                        style: ZunoTextStyles.bodyMedium(
                          colors.textSecondary,
                        ).copyWith(letterSpacing: 0.4),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
