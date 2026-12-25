import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/exercise_3d_assets.dart';

/// High-resolution 2-pose (`Start` <-> `Peak`) 3D studio exercise demonstration
/// player. Smoothly holds and crossfades matched studio renders without uncanny
/// limb morphing, includes interactive `Start` / `Peak` pose buttons, and
/// displays the full unclipped coaching tip directly beneath the studio frame.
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
  int? _pinnedPose; // null = auto loop, 0 = Start, 1 = Peak
  String? _precachedKey;

  static const Duration _normalDuration = Duration(milliseconds: 5200);
  static const Duration _slowDuration = Duration(milliseconds: 8400);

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
      _pinnedPose = null;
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
        precacheImage(AssetImage(path), context, onError: (_, _) {}),
      );
    }
  }

  void _syncRunning() {
    final reduce = ZunoMotion.reduceMotionOf(context);
    if (reduce || _paused || _pinnedPose != null) {
      _controller.stop();
      if (reduce && _pinnedPose == null) {
        _controller.value = 0.70;
      }
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  void _togglePause() {
    setState(() {
      if (_pinnedPose != null) {
        _pinnedPose = null;
        _paused = false;
      } else {
        _paused = !_paused;
      }
    });
    _syncRunning();
  }

  void _pinPose(int poseIndex) {
    setState(() {
      if (_pinnedPose == poseIndex) {
        _pinnedPose = null;
        _paused = false;
      } else {
        _pinnedPose = poseIndex;
        _paused = true;
      }
    });
    _syncRunning();
  }

  void _toggleSlowMo() {
    setState(() => _slowMo = !_slowMo);
    final pos = _controller.value;
    _controller.duration = _slowMo ? _slowDuration : _normalDuration;
    if (!_paused && _pinnedPose == null && !ZunoMotion.reduceMotionOf(context)) {
      _controller
        ..value = pos
        ..repeat();
    }
  }

  /// Calm hold-transition-hold blend factor (`0.0` = Start, `1.0` = Peak).
  double _peakBlend(double t) {
    if (_pinnedPose != null) return _pinnedPose == 1 ? 1.0 : 0.0;
    if (t < 0.38) return 0.0;
    if (t < 0.52) {
      return Curves.easeInOutCubic.transform((t - 0.38) / 0.14);
    }
    if (t < 0.88) return 1.0;
    return 1.0 - Curves.easeInOutCubic.transform((t - 0.88) / 0.12);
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
    final startFrame = frames.first;
    final peakFrame = frames.length > 1 ? frames[1] : frames.first;
    final equipmentLabel = exerciseSceneEquipmentLabel(sceneKey);
    final tips = exerciseSceneFormTips(sceneKey);

    return ClipRRect(
      borderRadius: ZunoRadius.mdBorder,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF14171F),
          borderRadius: ZunoRadius.mdBorder,
          border: Border.all(color: colors.line),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // 3D Studio Pose-to-Pose Viewport
            SizedBox(
              height: widget.height,
              width: double.infinity,
              child: Stack(
                children: <Widget>[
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
                  Positioned.fill(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _togglePause,
                      child: AnimatedBuilder(
                        animation: _controller,
                        builder: (context, _) {
                          final blend = _peakBlend(_controller.value)
                              .clamp(0.0, 1.0);
                          final subtleScale = 1.0 + blend * 0.014;
                          return Transform.scale(
                            scale: subtleScale,
                            child: Stack(
                              fit: StackFit.expand,
                              children: <Widget>[
                                Image.asset(
                                  startFrame,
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
                                if (blend > 0.01)
                                  Opacity(
                                    opacity: blend,
                                    child: Image.asset(
                                      peakFrame,
                                      fit: BoxFit.contain,
                                      gaplessPlayback: true,
                                      filterQuality: FilterQuality.medium,
                                      errorBuilder: (_, _, _) =>
                                          const SizedBox.shrink(),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  if (!widget.compact)
                    Positioned(
                      left: 10,
                      top: 8,
                      child: _OverlayPill(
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
                  if (!widget.compact)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 8,
                      child: Center(
                        child: AnimatedBuilder(
                          animation: _controller,
                          builder: (context, _) {
                            final isPeak = _peakBlend(_controller.value) >= 0.5;
                            return _PoseSwitcher(
                              isPeak: isPeak,
                              accent: colors.accent,
                              onSelectStart: () => _pinPose(0),
                              onSelectPeak: () => _pinPose(1),
                            );
                          },
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Full-width readable form coaching tip bar (zero text clipping!)
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final isPeak = _peakBlend(_controller.value) >= 0.5;
                final badgeText = isPeak ? 'PEAK' : 'START';
                final tipText = isPeak ? tips.peakTip : tips.startTip;
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surface2,
                    border: Border(top: BorderSide(color: colors.line)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        margin: const EdgeInsets.only(top: 1),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: isPeak ? colors.accent : colors.surface1,
                          borderRadius: BorderRadius.circular(6),
                          border: isPeak
                              ? null
                              : Border.all(color: colors.line),
                        ),
                        child: Text(
                          badgeText,
                          style: TextStyle(
                            color: isPeak ? Colors.white : colors.textSecondary,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          layoutBuilder: (currentChild, previousChildren) =>
                              Stack(
                            alignment: Alignment.centerLeft,
                            children: <Widget>[
                              ...previousChildren,
                              ?currentChild,
                            ],
                          ),
                          child: Text(
                            tipText,
                            key: ValueKey<String>(tipText),
                            softWrap: true,
                            style: ZunoTextStyles.bodyMedium(colors.text)
                                .copyWith(
                              fontSize: 12.5,
                              height: 1.35,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

final class _OverlayPill extends StatelessWidget {
  const _OverlayPill({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF0E1118).withValues(alpha: 0.84),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
      ),
      child: child,
    );
  }
}

final class _PoseSwitcher extends StatelessWidget {
  const _PoseSwitcher({
    required this.isPeak,
    required this.accent,
    required this.onSelectStart,
    required this.onSelectPeak,
  });

  final bool isPeak;
  final Color accent;
  final VoidCallback onSelectStart;
  final VoidCallback onSelectPeak;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: const Color(0xFF0E1118).withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _PoseChip(
            label: 'Start',
            active: !isPeak,
            accent: accent,
            onTap: onSelectStart,
          ),
          const SizedBox(width: 4),
          _PoseChip(
            label: 'Peak',
            active: isPeak,
            accent: accent,
            onTap: onSelectPeak,
          ),
        ],
      ),
    );
  }
}

final class _PoseChip extends StatelessWidget {
  const _PoseChip({
    required this.label,
    required this.active,
    required this.accent,
    required this.onTap,
  });

  final String label;
  final bool active;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: active ? accent : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : Colors.white70,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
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
            ? Icon(icon, size: 16, color: Colors.white)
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
