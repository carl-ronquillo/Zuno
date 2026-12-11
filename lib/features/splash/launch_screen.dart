import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/utils/app_bootstrap.dart';
import 'package:zuno/core/widgets/dot_matrix_painter.dart';
import 'package:zuno/core/widgets/uno_3d_companion.dart';
import 'package:zuno/core/widgets/zuno_fitness_logo.dart';
import 'package:zuno/features/splash/launch_timeline.dart';

/// Hero launch sequence from docs/spec/03-design.md.
///
/// Uses a single [AnimationController] and runs real startup work
/// ([bootstrapProvider]) in parallel from frame 1.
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
  late final LaunchTimeline _timeline;

  bool _started = false;
  bool _hapticFired = false;
  bool _navigated = false;
  bool _sequenceFinished = false;
  bool _holdingForBootstrap = false;
  bool _canSkip = false;
  Timer? _skipTimer;
  BootstrapResult? _bootstrapResult;

  @override
  void initState() {
    super.initState();
    _timeline = LaunchTimeline();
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
    if (_started) {
      return;
    }
    _started = true;
    final reduceMotion = ZunoMotion.reduceMotionOf(context);
    final isFirst = widget.isFirstLaunchOverride ?? true;

    _controller.duration = reduceMotion
        ? LaunchTimeline.reduceMotionDuration
        : (isFirst
              ? LaunchTimeline.firstLaunchDuration
              : LaunchTimeline.repeatLaunchDuration);

    if (!reduceMotion) {
      _skipTimer = Timer(LaunchTimeline.skipUnlockDelay, () {
        if (mounted) {
          setState(() => _canSkip = true);
        }
      });
    }
    unawaited(_controller.forward());
  }

  void _onTick() {
    if (_hapticFired || _holdingForBootstrap) {
      return;
    }
    if (_controller.value >= 0.50 && !ZunoMotion.reduceMotionOf(context)) {
      _hapticFired = true;
      unawaited(HapticFeedback.lightImpact());
    }
  }

  void _onStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed || _holdingForBootstrap) {
      return;
    }
    _sequenceFinished = true;
    if (_bootstrapResult != null) {
      _finishNavigation(_bootstrapResult!);
    } else {
      _holdingForBootstrap = true;
      unawaited(_controller.repeat(min: 0.48, max: 0.60, reverse: true));
    }
  }

  void _onTapSkip() {
    if (!_canSkip || _navigated || _bootstrapResult == null) {
      return;
    }
    _finishNavigation(_bootstrapResult!);
  }

  void _finishNavigation(BootstrapResult result) {
    if (_navigated || !mounted) {
      return;
    }
    _navigated = true;
    _skipTimer?.cancel();
    if (widget.onCompleted != null) {
      widget.onCompleted!();
      return;
    }
    context.go(result.initialRoute);
  }

  @override
  void dispose() {
    _skipTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<BootstrapResult>>(bootstrapProvider, (_, next) {
      final data = next.asData?.value;
      if (data == null) {
        return;
      }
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
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _onTapSkip,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            if (reduceMotion) {
              return _buildReduceMotion(colors, _controller.value);
            }
            final frame = _timeline.evaluate(
              t: _controller.value,
              colors: colors,
              holdingForBootstrap: _holdingForBootstrap,
            );
            return _buildFullSequence(colors, frame);
          },
        ),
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
              size: 88,
              heroTag: ZunoFitnessLogo.defaultHeroTag,
            ),
            const SizedBox(height: ZunoSpacing.s24),
            Text(
              LaunchTimeline.wordmark,
              style: ZunoTextStyles.displayLarge(colors.text),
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

  Widget _buildFullSequence(ZunoColors colors, LaunchFrame frame) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        DotGridBackdrop(opacity: frame.gridOpacity),
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              AnimatedScale(
                scale: 0.85 + 0.15 * frame.bootT.clamp(0.0, 1.0),
                duration: ZunoMotion.fast,
                child: const ZunoFitnessLogo(
                  size: 96,
                  heroTag: ZunoFitnessLogo.defaultHeroTag,
                ),
              ),
              const SizedBox(height: ZunoSpacing.s24),
              Opacity(
                opacity: frame.wordmarkOpacity,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      frame.wordmarkText,
                      style: ZunoTextStyles.displayLarge(colors.text),
                    ),
                    if (_controller.value >= 0.72) ...<Widget>[
                      const SizedBox(width: ZunoSpacing.s12),
                      const Uno3dCompanion(
                        pose: Uno3dPose.idle,
                        size: 52,
                        animate: false,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: ZunoSpacing.s8),
              Opacity(
                opacity: frame.taglineOpacity,
                child: Text(
                  'Train smarter. Lift stronger.',
                  style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                ),
              ),
            ],
          ),
        ),
        if (_canSkip)
          Positioned(
            bottom: ZunoSpacing.s32,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'TAP TO SKIP',
                style: ZunoTextStyles.labelMono(
                  colors.textSecondary.withValues(alpha: 0.65),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
