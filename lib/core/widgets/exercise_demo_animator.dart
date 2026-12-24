import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/exercise_3d_assets.dart';
import 'package:zuno/core/widgets/exercise_demo_painters.dart';

/// Realistic 3D studio exercise demonstration player showing a sculpted 3D
/// anatomical model performing the exact movement on accurate commercial gym
/// equipment (plate-loaded T-bar row, cable towers, flat/incline benches,
/// pec deck, squat rack, leg press sled, leg curl/extension, etc.).
///
/// Smoothly crossfades 5 rendered 3D studio phases (`f0..f4`) along a realistic
/// tempo curve with Play/Pause, 0.5x Slow-Mo, and plain-English movement cues.
final class ExerciseDemoAnimator extends ConsumerStatefulWidget {
  const ExerciseDemoAnimator({
    super.key,
    required this.slug,
    required this.equipment,
    required this.primaryMuscle,
    this.height = 220,
    this.compact = false,
  });

  final String slug;
  final String equipment;
  final String primaryMuscle;
  final double height;
  final bool compact;

  @override
  ConsumerState<ExerciseDemoAnimator> createState() =>
      _ExerciseDemoAnimatorState();
}

final class _ExerciseDemoAnimatorState
    extends ConsumerState<ExerciseDemoAnimator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _paused = false;
  bool _slowMo = false;
  String? _precachedKey;

  static const Duration _normalDuration = Duration(milliseconds: 4400);
  static const Duration _slowDuration = Duration(milliseconds: 7200);

  /// Stable, calm 2-stage movement cue so text stays readable for ~2.2s+
  /// instead of flashing by too quickly.
  String _readableCueForScene(double t, String sceneKey) {
    const pullScenes = <String>{
      'chest_supported_tbar',
      'seated_cable_row',
      'lat_pulldown',
      'landmine_tbar',
      'barbell_row',
      'bicep_curl',
      'preacher_curl',
      'leg_curl',
      'pullup_dip',
      'core_crunch',
    };
    final isPull = pullScenes.contains(sceneKey);
    if (t < 0.50) {
      return isPull
          ? 'Lower slowly to a full stretch'
          : 'Control the weight down smoothly';
    }
    return isPull
        ? 'Pull smoothly and squeeze at the top'
        : 'Drive up strong and squeeze at the top';
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _normalDuration);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncRunning();
    _precacheCurrentFrames();
  }

  @override
  void didUpdateWidget(covariant ExerciseDemoAnimator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.slug != widget.slug ||
        oldWidget.equipment != widget.equipment ||
        oldWidget.primaryMuscle != widget.primaryMuscle) {
      _precacheCurrentFrames();
    }
  }

  void _precacheCurrentFrames() {
    final key = resolveExerciseSceneKey(
      slug: widget.slug,
      equipment: widget.equipment,
      primaryMuscle: widget.primaryMuscle,
    );
    if (_precachedKey == key) return;
    _precachedKey = key;
    final frames = resolveExerciseDemoFrames(
      slug: widget.slug,
      equipment: widget.equipment,
      primaryMuscle: widget.primaryMuscle,
    );
    for (final path in frames) {
      unawaited(
        precacheImage(
          AssetImage(path),
          context,
          onError: (_, _) {},
        ),
      );
    }
  }

  void _syncRunning() {
    final reduce = ZunoMotion.reduceMotionOf(context);
    if (reduce || _paused) {
      _controller.stop();
      if (reduce) _controller.value = 0.72;
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  void _togglePause() {
    setState(() => _paused = !_paused);
    _syncRunning();
  }

  void _toggleSlowMo() {
    setState(() => _slowMo = !_slowMo);
    final pos = _controller.value;
    _controller.duration = _slowMo ? _slowDuration : _normalDuration;
    if (!_paused && !ZunoMotion.reduceMotionOf(context)) {
      _controller
        ..value = pos
        ..repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final sceneKey = resolveExerciseSceneKey(
      slug: widget.slug,
      equipment: widget.equipment,
      primaryMuscle: widget.primaryMuscle,
    );
    final frames = resolveExerciseDemoFrames(
      slug: widget.slug,
      equipment: widget.equipment,
      primaryMuscle: widget.primaryMuscle,
    );
    final equipmentLabel = exerciseSceneEquipmentLabel(sceneKey);

    return ClipRRect(
      borderRadius: ZunoRadius.mdBorder,
      child: Container(
        height: widget.height,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF14171F),
          borderRadius: ZunoRadius.mdBorder,
          border: Border.all(color: colors.line),
        ),
        child: Stack(
          children: <Widget>[
            // Subtle dark studio radial lighting backdrop
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0.0, -0.15),
                    radius: 0.95,
                    colors: <Color>[Color(0xFF222836), Color(0xFF10131A)],
                  ),
                ),
              ),
            ),

            // Smooth crossfading realistic 3D studio frames
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _togglePause,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    final p = biomechanicalProgress(_controller.value)
                        .clamp(0.0, 1.0);
                    final scaled = p * (frames.length - 1);
                    final baseIdx = scaled.floor().clamp(0, frames.length - 1);
                    final nextIdx = math.min(frames.length - 1, baseIdx + 1);
                    final blend = (scaled - baseIdx).clamp(0.0, 1.0);

                    return Stack(
                      fit: StackFit.expand,
                      children: <Widget>[
                        Image.asset(
                          frames[baseIdx],
                          fit: BoxFit.contain,
                          gaplessPlayback: true,
                          filterQuality: FilterQuality.medium,
                          errorBuilder: (_, _, _) => Center(
                            child: Text(
                              equipmentLabel,
                              style: ZunoTextStyles.bodyMedium(
                                Colors.white70,
                              ),
                            ),
                          ),
                        ),
                        if (nextIdx != baseIdx && blend > 0.02)
                          Opacity(
                            opacity: blend,
                            child: Image.asset(
                              frames[nextIdx],
                              fit: BoxFit.contain,
                              gaplessPlayback: true,
                              filterQuality: FilterQuality.medium,
                              errorBuilder: (_, _, _) =>
                                  const SizedBox.shrink(),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),

            // Top-left equipment pill
            if (!widget.compact)
              Positioned(
                left: 10,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0E1118).withValues(alpha: 0.84),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.14),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.view_in_ar_rounded,
                        size: 13,
                        color: colors.accent,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        equipmentLabel,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            // Bottom-left calm, readable coaching cue badge (smooth crossfade)
            Positioned(
              left: 10,
              bottom: 8,
              right: widget.compact ? 10 : 76,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final label = _paused
                      ? 'Paused (tap to play)'
                      : _readableCueForScene(_controller.value, sceneKey);
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0E1118).withValues(alpha: 0.90),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.16),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(
                              color: _paused ? Colors.white54 : colors.accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 260),
                              child: Text(
                                label,
                                key: ValueKey<String>(label),
                                maxLines: 1,
                                overflow: TextOverflow.fade,
                                softWrap: false,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Bottom-right sleek live rep contraction bar
            if (!widget.compact)
              Positioned(
                right: 10,
                bottom: 12,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    final p = biomechanicalProgress(_controller.value)
                        .clamp(0.0, 1.0);
                    return Container(
                      width: 54,
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: 0.15 + p * 0.85,
                        child: Container(
                          decoration: BoxDecoration(
                            color: colors.accent,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

            // Top-right 0.5x Slow-Mo + Play/Pause controls
            if (!widget.compact)
              Positioned(
                right: 8,
                top: 8,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    _MiniOverlayBtn(
                      label: _slowMo ? '0.5x' : '1x',
                      active: _slowMo,
                      onTap: _toggleSlowMo,
                    ),
                    const SizedBox(width: 6),
                    _MiniOverlayBtn(
                      icon: _paused
                          ? Icons.play_arrow_rounded
                          : Icons.pause_rounded,
                      active: false,
                      onTap: _togglePause,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

final class _MiniOverlayBtn extends StatelessWidget {
  const _MiniOverlayBtn({
    this.label,
    this.icon,
    required this.active,
    required this.onTap,
  });

  final String? label;
  final IconData? icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 28,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: active
              ? colors.accent
              : const Color(0xFF0E1118).withValues(alpha: 0.86),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: active
                ? colors.accent
                : Colors.white.withValues(alpha: 0.18),
          ),
        ),
        alignment: Alignment.center,
        child: icon != null
            ? Icon(
                icon,
                size: 16,
                color: Colors.white,
              )
            : Text(
                label ?? '',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
      ),
    );
  }
}
