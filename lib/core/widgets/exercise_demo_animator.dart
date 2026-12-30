import 'dart:ui' as ui;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/exercise_3d_assets.dart';

/// Smooth continuous 3D exercise animation player powered by unified 12-frame
/// (`4x3`) studio sprite sheets rendered from Zuno's rigged anatomical athlete.
///
/// Plays a continuous biomechanical rep loop (concentric -> brief peak hold ->
/// controlled eccentric) with sub-frame blending for buttery 60fps motion,
/// Play/Pause, 0.5x Slow-Mo, and a full-width unclipped coaching tip bar.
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
  static const int _cols = 4;
  static const int _rows = 3;
  static const int _totalFrames = 12;
  static const Duration _normalDuration = Duration(milliseconds: 3000);
  static const Duration _slowDuration = Duration(milliseconds: 5200);

  late final AnimationController _controller;
  bool _paused = false;
  bool _slowMo = false;

  String? _loadedSheetPath;
  ImageStream? _imageStream;
  ImageStreamListener? _imageListener;
  ui.Image? _sheetImage;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _normalDuration);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncRunning();
    _loadSpriteSheet();
  }

  @override
  void didUpdateWidget(covariant ExerciseDemoAnimator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.slug != widget.slug ||
        oldWidget.equipment != widget.equipment ||
        oldWidget.primaryMuscle != widget.primaryMuscle) {
      _loadSpriteSheet();
    }
  }

  void _detachStream() {
    final s = _imageStream;
    final l = _imageListener;
    if (s != null && l != null) {
      s.removeListener(l);
    }
    _imageStream = null;
    _imageListener = null;
  }

  void _loadSpriteSheet() {
    final path = resolveExerciseDemoSheetAsset(
      slug: widget.slug,
      equipment: widget.equipment,
      primaryMuscle: widget.primaryMuscle,
    );
    if (_loadedSheetPath == path && _sheetImage != null) return;
    _loadedSheetPath = path;
    _detachStream();

    final provider = AssetImage(path);
    final stream = provider.resolve(createLocalImageConfiguration(context));
    final listener = ImageStreamListener((info, _) {
      if (!mounted) return;
      setState(() => _sheetImage = info.image);
    }, onError: (_, _) {});
    stream.addListener(listener);
    _imageStream = stream;
    _imageListener = listener;
  }

  void _syncRunning() {
    final reduce = ZunoMotion.reduceMotionOf(context);
    if (reduce || _paused) {
      _controller.stop();
      if (reduce) _controller.value = 0.48;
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

  /// Continuous biomechanical rep progress (`0.0` = Start .. `1.0` = Peak):
  /// - 0.00..0.42: smooth drive to peak
  /// - 0.42..0.55: crisp top squeeze hold
  /// - 0.55..0.94: controlled lowering back to start
  /// - 0.94..1.00: brief bottom reset
  double _repProgress(double t) {
    if (t < 0.42) {
      return Curves.easeInOutSine.transform(t / 0.42);
    }
    if (t < 0.55) {
      return 1.0;
    }
    if (t < 0.94) {
      return 1.0 - Curves.easeInOutSine.transform((t - 0.55) / 0.39);
    }
    return 0.0;
  }

  @override
  void dispose() {
    _detachStream();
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
    final equipmentLabel = exerciseSceneEquipmentLabel(sceneKey);
    final tips = exerciseSceneFormTips(sceneKey);
    final iconFallback = resolveExerciseIconAsset(
      slug: widget.slug,
      equipment: widget.equipment,
      primaryMuscle: widget.primaryMuscle,
    );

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
            // Continuous 3D Studio Animation Viewport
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
                      child: _sheetImage == null
                          ? Image.asset(
                              iconFallback,
                              fit: BoxFit.contain,
                              errorBuilder: (_, _, _) =>
                                  const SizedBox.shrink(),
                            )
                          : AnimatedBuilder(
                              animation: _controller,
                              builder: (context, _) {
                                final progress = _repProgress(_controller.value)
                                    .clamp(0.0, 1.0);
                                return CustomPaint(
                                  painter: _SpriteFramePainter(
                                    image: _sheetImage!,
                                    progress: progress,
                                    cols: _cols,
                                    rows: _rows,
                                    totalFrames: _totalFrames,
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
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0E1118)
                              .withValues(alpha: 0.84),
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
                  // Sleek live rep motion progress track along bottom of 3D stage
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: AnimatedBuilder(
                      animation: _controller,
                      builder: (context, _) {
                        final p = _repProgress(_controller.value)
                            .clamp(0.0, 1.0);
                        return LinearProgressIndicator(
                          value: p,
                          minHeight: 3,
                          backgroundColor: Colors.white.withValues(alpha: 0.08),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            colors.accent,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Full-width unclipped coaching tip bar below the animation
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final isPeak = _repProgress(_controller.value) >= 0.50;
                final badgeText = isPeak ? 'DRIVE' : 'LOWER';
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
                        child: Text(
                          tipText,
                          softWrap: true,
                          style: ZunoTextStyles.bodyMedium(colors.text)
                              .copyWith(
                                fontSize: 12.5,
                                height: 1.35,
                                fontWeight: FontWeight.w500,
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

final class _SpriteFramePainter extends CustomPainter {
  const _SpriteFramePainter({
    required this.image,
    required this.progress,
    required this.cols,
    required this.rows,
    required this.totalFrames,
  });

  final ui.Image image;
  final double progress;
  final int cols;
  final int rows;
  final int totalFrames;

  Rect _frameRect(int idx, double cellW, double cellH) {
    final c = idx % cols;
    final r = idx ~/ cols;
    return Rect.fromLTWH(c * cellW, r * cellH, cellW, cellH);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final cellW = image.width / cols;
    final cellH = image.height / rows;
    final side = size.shortestSide;
    final dst = Rect.fromCenter(
      center: Offset(size.width * 0.5, size.height * 0.5),
      width: side,
      height: side,
    );

    final scaled = progress * (totalFrames - 1);
    final idxA = scaled.floor().clamp(0, totalFrames - 1);
    final idxB = (idxA + 1).clamp(0, totalFrames - 1);
    final frac = (scaled - idxA).clamp(0.0, 1.0);

    final basePaint = Paint()..filterQuality = FilterQuality.medium;
    canvas.drawImageRect(image, _frameRect(idxA, cellW, cellH), dst, basePaint);

    // Subtle sub-frame blend for smooth 60fps continuous motion between 3D frames
    if (idxB != idxA && frac > 0.04) {
      final blendPaint = Paint()
        ..filterQuality = FilterQuality.medium
        ..color = Color.fromRGBO(255, 255, 255, frac);
      canvas.drawImageRect(
        image,
        _frameRect(idxB, cellW, cellH),
        dst,
        blendPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SpriteFramePainter oldDelegate) {
    return oldDelegate.image != image || oldDelegate.progress != progress;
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
