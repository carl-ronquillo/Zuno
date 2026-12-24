import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';

/// Zuno's Olympic grip weight-plate Z brand logo with Racing Red competition
/// rim, barbell sleeve collar, and diagonal spine stripe.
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
    final useDarkMark = showBadge || colors.isDark;
    final assetPath = useDarkMark
        ? 'assets/brand/splash_dark.png'
        : 'assets/brand/splash_light.png';
    final markSize = showBadge ? size * 0.84 : size;

    Widget content = Image.asset(
      assetPath,
      width: markSize,
      height: markSize,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
      errorBuilder: (_, _, _) => CustomPaint(
        size: Size.square(markSize),
        painter: _OlympicPlateFallbackPainter(
          plateColor: useDarkMark ? ZunoPalette.pureWhite : colors.text,
          accentColor: colors.accent,
        ),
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

final class _OlympicPlateFallbackPainter extends CustomPainter {
  const _OlympicPlateFallbackPainter({
    required this.plateColor,
    required this.accentColor,
  });

  final Color plateColor;
  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width * 0.5, size.height * 0.5);
    final r = size.width * 0.45;

    // Ice-white Olympic weight plate rim (no outer red outline)
    canvas.drawCircle(
      c,
      r * 0.90,
      Paint()
        ..color = plateColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.16,
    );
    // Bold Z inside plate
    final zPaint = Paint()
      ..color = plateColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.22
      ..strokeCap = StrokeCap.square
      ..strokeJoin = StrokeJoin.miter;
    final path = Path()
      ..moveTo(c.dx - r * 0.36, c.dy - r * 0.36)
      ..lineTo(c.dx + r * 0.36, c.dy - r * 0.36)
      ..lineTo(c.dx - r * 0.36, c.dy + r * 0.36)
      ..lineTo(c.dx + r * 0.36, c.dy + r * 0.36);
    canvas.drawPath(path, zPaint);

    // Racing Red diagonal spine & center collar
    canvas.drawLine(
      Offset(c.dx + r * 0.32, c.dy - r * 0.32),
      Offset(c.dx - r * 0.32, c.dy + r * 0.32),
      Paint()
        ..color = accentColor
        ..strokeWidth = r * 0.11
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(
      c,
      r * 0.18,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.10,
    );
  }

  @override
  bool shouldRepaint(covariant _OlympicPlateFallbackPainter oldDelegate) =>
      oldDelegate.plateColor != plateColor ||
      oldDelegate.accentColor != accentColor;
}
