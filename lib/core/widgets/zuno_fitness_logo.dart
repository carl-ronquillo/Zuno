import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';

/// Hevy-inspired geometric Z-barbell fitness mark matching Zuno's app icon.
///
/// Crisp vector rendering at any size in both Dark and Light modes, with
/// optional Hero transition and rounded obsidian badge container.
final class ZunoFitnessLogo extends StatelessWidget {
  const ZunoFitnessLogo({
    super.key,
    this.size = 32,
    this.showBadge = true,
    this.heroTag,
  });

  static const String defaultHeroTag = 'zuno_fitness_logo';

  final double size;
  final bool showBadge;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final markColor = showBadge ? ZunoPalette.pureWhite : colors.text;
    final markSize = showBadge ? size * 0.66 : size;

    Widget content = CustomPaint(
      size: Size.square(markSize),
      painter: _ZunoBarbellMarkPainter(
        primaryColor: markColor,
        accentColor: colors.accent,
      ),
    );

    if (showBadge) {
      content = Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: ZunoPalette.obsidian,
          borderRadius: BorderRadius.circular(size * 0.24),
          border: Border.all(
            color: colors.isDark ? colors.line : ZunoPalette.obsidian,
            width: 1,
          ),
        ),
        alignment: Alignment.center,
        child: content,
      );
    }

    final widget = Semantics(label: 'Zuno logo', child: content);
    if (heroTag != null) {
      return Hero(tag: heroTag!, child: widget);
    }
    return widget;
  }
}

final class _ZunoBarbellMarkPainter extends CustomPainter {
  const _ZunoBarbellMarkPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  final Color primaryColor;
  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final mainPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Central bold Z-barbell path (normalized 0..100 coordinates).
    final zPath = Path()
      ..moveTo(w * 0.22, h * 0.14)
      ..lineTo(w * 0.78, h * 0.14)
      ..lineTo(w * 0.78, h * 0.27)
      ..lineTo(w * 0.39, h * 0.73)
      ..lineTo(w * 0.78, h * 0.73)
      ..lineTo(w * 0.78, h * 0.86)
      ..lineTo(w * 0.22, h * 0.86)
      ..lineTo(w * 0.22, h * 0.73)
      ..lineTo(w * 0.61, h * 0.27)
      ..lineTo(w * 0.22, h * 0.27)
      ..close();
    canvas.drawPath(zPath, mainPaint);

    void drawPlate(double x, double y, double pw, double ph, Paint paint) {
      final r = Radius.circular(w * 0.03);
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(w * x, h * y, w * pw, h * ph), r),
        paint,
      );
    }

    // Top-left dumbbell plates
    drawPlate(0.11, 0.06, 0.08, 0.28, mainPaint);
    drawPlate(0.02, 0.10, 0.065, 0.20, mainPaint);

    // Top-right dumbbell plates
    drawPlate(0.81, 0.06, 0.08, 0.28, mainPaint);
    drawPlate(0.915, 0.10, 0.065, 0.20, mainPaint);

    // Bottom-left dumbbell plates
    drawPlate(0.11, 0.66, 0.08, 0.28, mainPaint);
    drawPlate(0.02, 0.70, 0.065, 0.20, mainPaint);

    // Bottom-right dumbbell plates (outer plate in Racing Red accent)
    drawPlate(0.81, 0.66, 0.08, 0.28, mainPaint);
    drawPlate(0.915, 0.70, 0.065, 0.20, accentPaint);
  }

  @override
  bool shouldRepaint(covariant _ZunoBarbellMarkPainter oldDelegate) {
    return oldDelegate.primaryColor != primaryColor ||
        oldDelegate.accentColor != accentColor;
  }
}
