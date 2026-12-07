import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';

/// Circular ring of dots used for the in-app rest timer and calorie ring.
/// Depletes clockwise; pulses gently when [alertPulse] is true.
final class DotRingGauge extends StatelessWidget {
  const DotRingGauge({
    super.key,
    required this.progress,
    required this.centerText,
    this.subtitle,
    this.dotCount = 36,
    this.size = 176,
    this.alertPulse = false,
  });

  final double progress;
  final String centerText;
  final String? subtitle;
  final int dotCount;
  final double size;
  final bool alertPulse;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          RepaintBoundary(
            child: CustomPaint(
              size: Size.square(size),
              painter: _DotRingPainter(
                progress: progress.clamp(0.0, 1.0),
                dotCount: dotCount,
                activeColor: alertPulse ? colors.accent : colors.text,
                headColor: colors.accent,
                idleColor: colors.dotIdle.withValues(alpha: 0.45),
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                centerText,
                style: ZunoTextStyles.displayLarge(
                  alertPulse ? colors.accent : colors.text,
                ),
              ),
              if (subtitle != null) ...<Widget>[
                const SizedBox(height: ZunoSpacing.s4),
                Text(
                  subtitle!,
                  style: ZunoTextStyles.labelMono(colors.textSecondary),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

final class _DotRingPainter extends CustomPainter {
  const _DotRingPainter({
    required this.progress,
    required this.dotCount,
    required this.activeColor,
    required this.headColor,
    required this.idleColor,
  });

  final double progress;
  final int dotCount;
  final Color activeColor;
  final Color headColor;
  final Color idleColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) / 2) - 8;
    final activeCount = (progress * dotCount).round();
    final paint = Paint()..isAntiAlias = true;

    for (var i = 0; i < dotCount; i++) {
      final angle = -math.pi / 2 + (i / dotCount) * 2 * math.pi;
      final pt = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      final isLit = i < activeCount;
      final isHead = isLit && i == activeCount - 1;
      paint.color = isHead ? headColor : (isLit ? activeColor : idleColor);
      canvas.drawCircle(pt, isHead ? 3.5 : (isLit ? 2.5 : 1.5), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _DotRingPainter oldDelegate) {
    return progress != oldDelegate.progress ||
        dotCount != oldDelegate.dotCount ||
        activeColor != oldDelegate.activeColor ||
        headColor != oldDelegate.headColor ||
        idleColor != oldDelegate.idleColor;
  }
}
