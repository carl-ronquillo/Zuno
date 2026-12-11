import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/data/repositories/workout_repository.dart';

enum AnatomySide { front, back }

/// Interactive 3D matte-grey sculpted body viewer that automatically matches
/// the user's profile gender (`male` default, `female` when `sex == 'female'`).
///
/// Supports:
/// - Smooth 3D perspective Front / Back flip
/// - Highlighting primary & secondary target muscles for exercises
/// - Recovery / muscle freshness heatmap mode (`heatMode: true`)
/// - Tapping directly on muscles on the 3D body (`onMuscleTap`)
final class AnatomyBodyView extends ConsumerStatefulWidget {
  const AnatomyBodyView({
    super.key,
    this.highlightedMuscles = const <String>{},
    this.secondaryMuscles = const <String>{},
    this.muscleHeat = const <String, double>{},
    this.heatMode = false,
    this.onMuscleTap,
    this.height = 300,
    this.showFlipToggle = true,
    this.initialSide,
    this.genderOverride,
  });

  /// Primary muscles to highlight in vibrant signal red.
  final Set<String> highlightedMuscles;

  /// Secondary muscles to highlight in warm amber.
  final Set<String> secondaryMuscles;

  /// Per-muscle fatigue map (`0.0` = fresh green .. `1.0` = worked hard red).
  final Map<String, double> muscleHeat;

  /// When true, tints every muscle zone by [muscleHeat] freshness level.
  final bool heatMode;

  /// Fired when the user taps directly on a muscle region on the 3D model.
  final ValueChanged<String>? onMuscleTap;

  final double height;
  final bool showFlipToggle;
  final AnatomySide? initialSide;
  final String? genderOverride;

  static const Set<String> backOnlyMuscles = <String>{
    'back',
    'triceps',
    'glutes',
    'hamstrings',
    'calves',
  };

  @override
  ConsumerState<AnatomyBodyView> createState() => _AnatomyBodyViewState();
}

final class _AnatomyBodyViewState extends ConsumerState<AnatomyBodyView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flipController;
  late AnatomySide _side;

  @override
  void initState() {
    super.initState();
    _side = widget.initialSide ?? _preferredSideFor(widget.highlightedMuscles);
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
      value: _side == AnatomySide.back ? 1.0 : 0.0,
    );
  }

  AnatomySide _preferredSideFor(Set<String> muscles) {
    if (muscles.isEmpty) return AnatomySide.front;
    final hasFront = muscles.any(
      (m) => !AnatomyBodyView.backOnlyMuscles.contains(m),
    );
    return hasFront ? AnatomySide.front : AnatomySide.back;
  }

  @override
  void didUpdateWidget(covariant AnatomyBodyView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.highlightedMuscles != oldWidget.highlightedMuscles &&
        widget.highlightedMuscles.isNotEmpty) {
      final preferred = _preferredSideFor(widget.highlightedMuscles);
      if (preferred != _side) {
        _setSide(preferred);
      }
    }
  }

  void _setSide(AnatomySide target) {
    if (_side == target) return;
    setState(() => _side = target);
    final reduce = ZunoMotion.reduceMotionOf(context);
    if (reduce) {
      _flipController.value = target == AnatomySide.back ? 1.0 : 0.0;
    } else if (target == AnatomySide.back) {
      _flipController.forward();
    } else {
      _flipController.reverse();
    }
  }

  void _handleTap(TapUpDetails details, Size boxSize, bool showingBack) {
    final cb = widget.onMuscleTap;
    if (cb == null) return;
    final nx = details.localPosition.dx / boxSize.width;
    final ny = details.localPosition.dy / boxSize.height;
    final zones = showingBack ? _backZones : _frontZones;

    String? bestMuscle;
    var bestDist = double.infinity;
    for (final zone in zones) {
      final dx = (nx - zone.cx) / (zone.rx * 1.25);
      final dy = (ny - zone.cy) / (zone.ry * 1.25);
      final d = dx * dx + dy * dy;
      if (d <= 1.2 && d < bestDist) {
        bestDist = d;
        bestMuscle = zone.muscle;
      }
    }
    if (bestMuscle != null) {
      HapticFeedback.selectionClick();
      cb(bestMuscle);
    }
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final gender =
        widget.genderOverride ?? ref.watch(bodyModelGenderProvider);
    final modelWidth = widget.height * (2 / 3);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AnimatedBuilder(
          animation: _flipController,
          builder: (context, _) {
            final t = Curves.easeInOutCubic.transform(_flipController.value);
            final angle = t * math.pi;
            final showingBack = angle > math.pi / 2;
            final displayAngle = showingBack ? angle - math.pi : angle;
            final assetPath =
                'assets/models/body_${gender}_${showingBack ? 'back' : 'front'}.png';

            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.0012)
                ..rotateY(displayAngle),
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTapUp: widget.onMuscleTap == null
                    ? null
                    : (d) => _handleTap(
                        d,
                        Size(modelWidth, widget.height),
                        showingBack,
                      ),
                child: SizedBox(
                  width: modelWidth,
                  height: widget.height,
                  child: Stack(
                    fit: StackFit.expand,
                    children: <Widget>[
                      // Soft studio floor reflection glow under feet
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: modelWidth * 0.56,
                          height: 14,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            boxShadow: <BoxShadow>[
                              BoxShadow(
                                color: Colors.black.withValues(
                                  alpha: colors.isDark ? 0.45 : 0.14,
                                ),
                                blurRadius: 16,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Sculpted 3D transparent model render
                      Image.asset(
                        assetPath,
                        fit: BoxFit.contain,
                        filterQuality: FilterQuality.medium,
                        errorBuilder: (_, _, _) => Icon(
                          Icons.accessibility_new_rounded,
                          size: widget.height * 0.5,
                          color: colors.textSecondary,
                        ),
                      ),
                      // Soft glowing muscle highlight overlay
                      IgnorePointer(
                        child: CustomPaint(
                          painter: _AnatomyHighlightPainter(
                            zones: showingBack ? _backZones : _frontZones,
                            primary: widget.highlightedMuscles,
                            secondary: widget.secondaryMuscles,
                            heat: widget.muscleHeat,
                            heatMode: widget.heatMode,
                            accentColor: colors.accent,
                            cautionColor: ZunoPalette.caution,
                            positiveColor: ZunoPalette.positive,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        if (widget.showFlipToggle) ...<Widget>[
          const SizedBox(height: ZunoSpacing.s12),
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: colors.surface2,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: colors.line, width: 1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                _SidePill(
                  label: 'Front',
                  active: _side == AnatomySide.front,
                  onTap: () => _setSide(AnatomySide.front),
                ),
                _SidePill(
                  label: 'Back',
                  active: _side == AnatomySide.back,
                  onTap: () => _setSide(AnatomySide.back),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

final class _SidePill extends StatelessWidget {
  const _SidePill({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: ZunoMotion.fast,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
        decoration: BoxDecoration(
          color: active ? colors.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: ZunoTextStyles.bodyMedium(
            active ? colors.onAccent : colors.textSecondary,
          ).copyWith(fontWeight: active ? FontWeight.w700 : FontWeight.w500),
        ),
      ),
    );
  }
}

@immutable
final class _MuscleZone {
  const _MuscleZone(this.muscle, this.cx, this.cy, this.rx, this.ry);

  final String muscle;
  final double cx;
  final double cy;
  final double rx;
  final double ry;
}

/// Calibrated normalized muscle regions matching our 2:3 3D studio renders.
const List<_MuscleZone> _frontZones = <_MuscleZone>[
  _MuscleZone('chest', 0.425, 0.255, 0.088, 0.048),
  _MuscleZone('chest', 0.575, 0.255, 0.088, 0.048),
  _MuscleZone('shoulders', 0.335, 0.235, 0.056, 0.05),
  _MuscleZone('shoulders', 0.665, 0.235, 0.056, 0.05),
  _MuscleZone('biceps', 0.312, 0.32, 0.046, 0.058),
  _MuscleZone('biceps', 0.688, 0.32, 0.046, 0.058),
  _MuscleZone('forearms', 0.285, 0.425, 0.038, 0.068),
  _MuscleZone('forearms', 0.715, 0.425, 0.038, 0.068),
  _MuscleZone('abs', 0.50, 0.365, 0.092, 0.092),
  _MuscleZone('quads', 0.422, 0.60, 0.068, 0.115),
  _MuscleZone('quads', 0.578, 0.60, 0.068, 0.115),
  _MuscleZone('calves', 0.415, 0.79, 0.044, 0.08),
  _MuscleZone('calves', 0.585, 0.79, 0.044, 0.08),
];

const List<_MuscleZone> _backZones = <_MuscleZone>[
  _MuscleZone('back', 0.50, 0.255, 0.135, 0.075),
  _MuscleZone('back', 0.42, 0.33, 0.072, 0.065),
  _MuscleZone('back', 0.58, 0.33, 0.072, 0.065),
  _MuscleZone('back', 0.50, 0.39, 0.078, 0.048),
  _MuscleZone('shoulders', 0.335, 0.235, 0.056, 0.05),
  _MuscleZone('shoulders', 0.665, 0.235, 0.056, 0.05),
  _MuscleZone('triceps', 0.312, 0.32, 0.046, 0.06),
  _MuscleZone('triceps', 0.688, 0.32, 0.046, 0.06),
  _MuscleZone('forearms', 0.285, 0.425, 0.038, 0.068),
  _MuscleZone('forearms', 0.715, 0.425, 0.038, 0.068),
  _MuscleZone('glutes', 0.43, 0.49, 0.078, 0.06),
  _MuscleZone('glutes', 0.57, 0.49, 0.078, 0.06),
  _MuscleZone('hamstrings', 0.425, 0.625, 0.06, 0.095),
  _MuscleZone('hamstrings', 0.575, 0.625, 0.06, 0.095),
  _MuscleZone('calves', 0.415, 0.795, 0.048, 0.086),
  _MuscleZone('calves', 0.585, 0.795, 0.048, 0.086),
];

final class _AnatomyHighlightPainter extends CustomPainter {
  const _AnatomyHighlightPainter({
    required this.zones,
    required this.primary,
    required this.secondary,
    required this.heat,
    required this.heatMode,
    required this.accentColor,
    required this.cautionColor,
    required this.positiveColor,
  });

  final List<_MuscleZone> zones;
  final Set<String> primary;
  final Set<String> secondary;
  final Map<String, double> heat;
  final bool heatMode;
  final Color accentColor;
  final Color cautionColor;
  final Color positiveColor;

  @override
  void paint(Canvas canvas, Size size) {
    for (final zone in zones) {
      Color? glowColor;
      var strength = 0.0;

      if (heatMode) {
        final f = (heat[zone.muscle] ?? 0.0).clamp(0.0, 1.0);
        if (f >= 0.65) {
          glowColor = accentColor;
          strength = 0.62;
        } else if (f >= 0.30) {
          glowColor = cautionColor;
          strength = 0.52;
        } else if (f > 0.01) {
          glowColor = positiveColor;
          strength = 0.36;
        }
      } else if (primary.contains(zone.muscle)) {
        glowColor = accentColor;
        strength = 0.68;
      } else if (secondary.contains(zone.muscle)) {
        glowColor = cautionColor;
        strength = 0.52;
      }

      if (glowColor == null || strength <= 0) continue;

      final cx = zone.cx * size.width;
      final cy = zone.cy * size.height;
      final rx = zone.rx * size.width;
      final ry = zone.ry * size.height;

      canvas.save();
      canvas.translate(cx, cy);
      canvas.scale(1.0, ry / rx);
      final paint = Paint()
        ..shader = RadialGradient(
          colors: <Color>[
            glowColor.withValues(alpha: strength),
            glowColor.withValues(alpha: strength * 0.45),
            glowColor.withValues(alpha: 0.0),
          ],
          stops: const <double>[0.0, 0.55, 1.0],
        ).createShader(Rect.fromCircle(center: Offset.zero, radius: rx));
      canvas.drawCircle(Offset.zero, rx, paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _AnatomyHighlightPainter oldDelegate) {
    return oldDelegate.zones != zones ||
        oldDelegate.primary != primary ||
        oldDelegate.secondary != secondary ||
        oldDelegate.heat != heat ||
        oldDelegate.heatMode != heatMode;
  }
}
