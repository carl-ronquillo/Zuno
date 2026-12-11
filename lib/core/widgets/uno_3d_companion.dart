import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';

enum Uno3dPose { idle, peek, thinking, happy }

/// Animated 3D Coach Uno character with gentle floating motion, sway,
/// peek-out bounce, and spring tap feedback.
final class Uno3dCompanion extends StatefulWidget {
  const Uno3dCompanion({
    super.key,
    this.pose = Uno3dPose.idle,
    this.size = 96,
    this.onTap,
    this.animate = true,
    this.semanticLabel = 'Coach Uno',
  });

  final Uno3dPose pose;
  final double size;
  final VoidCallback? onTap;
  final bool animate;
  final String semanticLabel;

  @override
  State<Uno3dCompanion> createState() => _Uno3dCompanionState();
}

final class _Uno3dCompanionState extends State<Uno3dCompanion>
    with TickerProviderStateMixin {
  late final AnimationController _loopController;
  late final AnimationController _bounceController;

  @override
  void initState() {
    super.initState();
    _loopController = AnimationController(
      vsync: this,
      duration: _durationFor(widget.pose),
    );
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );
  }

  Duration _durationFor(Uno3dPose pose) => switch (pose) {
    Uno3dPose.peek => const Duration(milliseconds: 3400),
    Uno3dPose.thinking => const Duration(milliseconds: 1800),
    Uno3dPose.happy => const Duration(milliseconds: 1400),
    Uno3dPose.idle => const Duration(milliseconds: 2800),
  };

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncLoop();
  }

  @override
  void didUpdateWidget(covariant Uno3dCompanion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.pose != widget.pose) {
      _loopController.duration = _durationFor(widget.pose);
      _syncLoop();
    } else if (oldWidget.animate != widget.animate) {
      _syncLoop();
    }
  }

  void _syncLoop() {
    final reduce = ZunoMotion.reduceMotionOf(context);
    if (widget.animate && !reduce) {
      if (!_loopController.isAnimating) {
        _loopController.repeat();
      }
    } else {
      _loopController.stop();
      _loopController.value = 0;
    }
  }

  void _handleTap() {
    final reduce = ZunoMotion.reduceMotionOf(context);
    if (!reduce) {
      HapticFeedback.lightImpact();
      _bounceController
        ..reset()
        ..forward();
    }
    widget.onTap?.call();
  }

  @override
  void dispose() {
    _loopController.dispose();
    _bounceController.dispose();
    super.dispose();
  }

  String get _assetPath => switch (widget.pose) {
    Uno3dPose.idle => 'assets/mascot/uno_3d_idle.png',
    Uno3dPose.peek => 'assets/mascot/uno_3d_peek.png',
    Uno3dPose.thinking => 'assets/mascot/uno_3d_thinking.png',
    Uno3dPose.happy => 'assets/mascot/uno_3d_happy.png',
  };

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final child = AnimatedBuilder(
      animation: Listenable.merge(<Listenable>[
        _loopController,
        _bounceController,
      ]),
      builder: (context, imageChild) {
        final phase = _loopController.value * 2 * math.pi;
        final bounceT = _bounceController.value;
        // Quick playful squish-and-pop on tap
        final tapScale = bounceT == 0
            ? 1.0
            : 1.0 + math.sin(bounceT * math.pi) * 0.12;

        var dx = 0.0;
        var dy = 0.0;
        var rot = 0.0;
        var breath = 1.0;

        switch (widget.pose) {
          case Uno3dPose.peek:
            // Playful peek-out nudge from right edge + gentle bob
            final nudge = math.pow(math.max(0.0, math.sin(phase)), 3).toDouble();
            dx = -nudge * 7.0;
            dy = math.sin(phase * 2) * 2.5;
            rot = -nudge * 0.045;
          case Uno3dPose.thinking:
            dy = math.sin(phase) * 3.0;
            rot = math.sin(phase) * 0.055;
            breath = 1.0 + math.sin(phase * 2) * 0.018;
          case Uno3dPose.happy:
            dy = -math.sin(phase).abs() * 6.0;
            rot = math.sin(phase) * 0.05;
            breath = 1.0 + math.sin(phase).abs() * 0.035;
          case Uno3dPose.idle:
            dy = math.sin(phase) * 3.5;
            rot = math.sin(phase) * 0.025;
            breath = 1.0 + math.sin(phase) * 0.015;
        }

        return Transform.translate(
          offset: Offset(dx, dy),
          child: Transform.rotate(
            angle: rot,
            alignment: widget.pose == Uno3dPose.peek
                ? Alignment.centerRight
                : Alignment.center,
            child: Transform.scale(
              scale: breath * tapScale,
              child: imageChild,
            ),
          ),
        );
      },
      child: Image.asset(
        _assetPath,
        height: widget.size,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.medium,
        errorBuilder: (_, _, _) => Container(
          width: widget.size * 0.7,
          height: widget.size * 0.7,
          decoration: BoxDecoration(
            color: colors.surface2,
            shape: BoxShape.circle,
            border: Border.all(color: colors.accent, width: 2),
          ),
          child: Icon(
            Icons.smart_toy_rounded,
            color: colors.text,
            size: widget.size * 0.4,
          ),
        ),
      ),
    );

    return Semantics(
      label: widget.semanticLabel,
      button: widget.onTap != null,
      child: widget.onTap == null
          ? child
          : GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: _handleTap,
              child: child,
            ),
    );
  }
}
