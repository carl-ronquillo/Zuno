import 'package:flutter/widgets.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_matrix_painter.dart';

/// Faint 8dp dot grid backdrop capped at 6% opacity (hero and empty states only).
final class DotGridBackdrop extends StatelessWidget {
  const DotGridBackdrop({
    super.key,
    this.opacity = ZunoDotMetrics.maxBackdropOpacity,
    this.pitch = ZunoDotMetrics.pitch,
    this.dotDiameter = ZunoDotMetrics.dotSmall,
  });

  final double opacity;
  final double pitch;
  final double dotDiameter;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final effectiveOpacity = opacity.clamp(
      0.0,
      ZunoDotMetrics.maxBackdropOpacity,
    );
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _BackdropGridPainter(
            color: colors.text.withValues(alpha: effectiveOpacity),
            pitch: pitch,
            radius: dotDiameter / 2,
          ),
          size: Size.infinite,
        ),
      ),
    );
  }
}

final class _BackdropGridPainter extends CustomPainter {
  const _BackdropGridPainter({
    required this.color,
    required this.pitch,
    required this.radius,
  });

  final Color color;
  final double pitch;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    if (color.a <= 0.001) {
      return;
    }
    final paint = Paint()
      ..color = color
      ..isAntiAlias = false;
    final cols = (size.width / pitch).ceil();
    final rows = (size.height / pitch).ceil();
    for (var r = 0; r < rows; r++) {
      final cy = r * pitch + pitch / 2;
      for (var c = 0; c < cols; c++) {
        canvas.drawCircle(Offset(c * pitch + pitch / 2, cy), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _BackdropGridPainter oldDelegate) {
    return color != oldDelegate.color ||
        pitch != oldDelegate.pitch ||
        radius != oldDelegate.radius;
  }
}

/// Canonical 5x7 dot-matrix Z logo coordinates.
/// Final bottom-right dot (4, 6) is Racing Red ("one more rep").
abstract final class ZunoLogoData {
  static const int columns = 5;
  static const int rows = 7;

  static const List<(int col, int row)> coords = <(int, int)>[
    // Top bar
    (0, 0), (1, 0), (2, 0), (3, 0), (4, 0),
    // Diagonal
    (4, 1),
    (3, 2),
    (2, 3),
    (1, 4),
    (0, 5),
    // Bottom bar (final dot is accent)
    (0, 6), (1, 6), (2, 6), (3, 6), (4, 6),
  ];

  static bool isAccentDot(int col, int row) => col == 4 && row == 6;
}

/// Static or Hero-enabled 5x7 Zuno dot-matrix logo mark.
final class ZunoLogoMark extends StatelessWidget {
  const ZunoLogoMark({
    super.key,
    this.pitch = ZunoDotMetrics.pitch,
    this.dotDiameter = ZunoDotMetrics.dotLarge,
    this.heroTag,
    this.showUnlitGrid = false,
  });

  static const String defaultHeroTag = 'zuno.logo.z';

  final double pitch;
  final double dotDiameter;
  final String? heroTag;
  final bool showUnlitGrid;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final dots = <DotCell>[
      for (final (col, row) in ZunoLogoData.coords)
        DotCell(
          col: col,
          row: row,
          diameter: dotDiameter,
          color: ZunoLogoData.isAccentDot(col, row)
              ? colors.accent
              : colors.text,
        ),
    ];

    final view = DotMatrixView(
      columns: ZunoLogoData.columns,
      rows: ZunoLogoData.rows,
      pitch: pitch,
      dots: dots,
      unlitColor: showUnlitGrid ? colors.dotIdle.withValues(alpha: 0.45) : null,
      unlitDiameter: (dotDiameter * 0.45).clamp(1.5, 2.5),
      semanticLabel: 'Zuno logo',
    );

    if (heroTag == null) {
      return view;
    }
    return Hero(tag: heroTag!, child: view);
  }
}
