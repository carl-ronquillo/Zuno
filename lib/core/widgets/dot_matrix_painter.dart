import 'package:flutter/widgets.dart';

export 'package:zuno/core/widgets/zuno_logo_mark.dart';

/// Standard dot-matrix geometry tokens from docs/spec/03-design.md.
abstract final class ZunoDotMetrics {
  static const double pitch = 8;
  static const double dotSmall = 2;
  static const double dotMedium = 3;
  static const double dotLarge = 4;
  static const double maxBackdropOpacity = 0.06;
}

/// One lit dot in a dot-matrix grid.
@immutable
final class DotCell {
  const DotCell({
    required this.col,
    required this.row,
    required this.color,
    this.diameter = ZunoDotMetrics.dotLarge,
    this.opacity = 1.0,
    this.dx = 0,
    this.dy = 0,
  });

  final int col;
  final int row;
  final Color color;
  final double diameter;
  final double opacity;
  final double dx;
  final double dy;

  @override
  bool operator ==(Object other) {
    return other is DotCell &&
        other.col == col &&
        other.row == row &&
        other.color == color &&
        other.diameter == diameter &&
        other.opacity == opacity &&
        other.dx == dx &&
        other.dy == dy;
  }

  @override
  int get hashCode => Object.hash(col, row, color, diameter, opacity, dx, dy);
}

/// Reusable dot-matrix painter shared across logos, icons, loaders, progress
/// bars, charts, body maps, and the mascot.
///
/// Precomputes cell centers, avoids saveLayer and blur, and should be hosted
/// inside a [RepaintBoundary] (provided automatically by [DotMatrixView]).
final class DotMatrixPainter extends CustomPainter {
  DotMatrixPainter({
    required this.columns,
    required this.rows,
    required this.dots,
    this.pitch = ZunoDotMetrics.pitch,
    this.unlitColor,
    this.unlitDiameter = ZunoDotMetrics.dotSmall,
    this.scanLineRow,
    this.scanLineColor,
  });

  final int columns;
  final int rows;
  final List<DotCell> dots;
  final double pitch;
  final Color? unlitColor;
  final double unlitDiameter;
  final double? scanLineRow;
  final Color? scanLineColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..isAntiAlias = true;
    final gridWidth = columns * pitch;
    final gridHeight = rows * pitch;
    final originX = (size.width - gridWidth) / 2 + pitch / 2;
    final originY = (size.height - gridHeight) / 2 + pitch / 2;

    if (unlitColor != null) {
      paint.color = unlitColor!;
      final r = unlitDiameter / 2;
      for (var row = 0; row < rows; row++) {
        final cy = originY + row * pitch;
        for (var col = 0; col < columns; col++) {
          canvas.drawCircle(Offset(originX + col * pitch, cy), r, paint);
        }
      }
    }

    for (final dot in dots) {
      if (dot.opacity <= 0.001) {
        continue;
      }
      final clamped = dot.opacity.clamp(0.0, 1.0);
      paint.color = dot.color.withValues(alpha: dot.color.a * clamped);
      final cx = originX + dot.col * pitch + dot.dx;
      final cy = originY + dot.row * pitch + dot.dy;
      canvas.drawCircle(Offset(cx, cy), dot.diameter / 2, paint);
    }

    if (scanLineRow != null && scanLineColor != null) {
      final y = originY + scanLineRow! * pitch;
      if (y >= originY - pitch && y <= originY + (rows - 1) * pitch + pitch) {
        paint
          ..color = scanLineColor!
          ..strokeWidth = 1.5;
        canvas.drawLine(
          Offset(originX - pitch / 2, y),
          Offset(originX + (columns - 1) * pitch + pitch / 2, y),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant DotMatrixPainter oldDelegate) {
    if (columns != oldDelegate.columns ||
        rows != oldDelegate.rows ||
        pitch != oldDelegate.pitch ||
        unlitColor != oldDelegate.unlitColor ||
        unlitDiameter != oldDelegate.unlitDiameter ||
        scanLineRow != oldDelegate.scanLineRow ||
        scanLineColor != oldDelegate.scanLineColor ||
        dots.length != oldDelegate.dots.length) {
      return true;
    }
    for (var i = 0; i < dots.length; i++) {
      if (dots[i] != oldDelegate.dots[i]) {
        return true;
      }
    }
    return false;
  }
}

/// RepaintBoundary-isolated host for [DotMatrixPainter].
final class DotMatrixView extends StatelessWidget {
  const DotMatrixView({
    super.key,
    required this.columns,
    required this.rows,
    required this.dots,
    this.pitch = ZunoDotMetrics.pitch,
    this.unlitColor,
    this.unlitDiameter = ZunoDotMetrics.dotSmall,
    this.scanLineRow,
    this.scanLineColor,
    this.semanticLabel,
  });

  final int columns;
  final int rows;
  final List<DotCell> dots;
  final double pitch;
  final Color? unlitColor;
  final double unlitDiameter;
  final double? scanLineRow;
  final Color? scanLineColor;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final child = RepaintBoundary(
      child: SizedBox(
        width: columns * pitch,
        height: rows * pitch,
        child: CustomPaint(
          painter: DotMatrixPainter(
            columns: columns,
            rows: rows,
            dots: dots,
            pitch: pitch,
            unlitColor: unlitColor,
            unlitDiameter: unlitDiameter,
            scanLineRow: scanLineRow,
            scanLineColor: scanLineColor,
          ),
        ),
      ),
    );
    if (semanticLabel == null) {
      return child;
    }
    return Semantics(label: semanticLabel, image: true, child: child);
  }
}
