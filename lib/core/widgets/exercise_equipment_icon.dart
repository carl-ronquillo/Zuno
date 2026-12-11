import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';

enum EquipmentGlyph {
  benchPress,
  tbarLandmine,
  barbell,
  ezBar,
  dumbbell,
  cablePulley,
  smithMachine,
  legMachine,
  chestMachine,
  pullupBar,
  dipBars,
  bodyweightFloor,
}

/// Resolves the exact matching custom equipment icon for any exercise slug
/// and equipment type so workout lists never show random generic icons.
EquipmentGlyph resolveEquipmentGlyph({
  required String slug,
  required String equipment,
}) {
  final s = slug.toLowerCase();
  final eq = equipment.toLowerCase();

  if (s.startsWith('t-bar') ||
      s.contains('-t-bar') ||
      s.contains('tbar') ||
      s.contains('meadows') ||
      s.contains('landmine')) {
    return EquipmentGlyph.tbarLandmine;
  }
  if (eq == 'smith' || s.contains('smith') || s.contains('jm-press')) {
    return EquipmentGlyph.smithMachine;
  }
  if (eq == 'cable' || s.contains('cable') || s.contains('pulldown') || s.contains('face-pull') || s.contains('pushdown')) {
    return EquipmentGlyph.cablePulley;
  }
  if (s.contains('pull-up') ||
      s.contains('chin-up') ||
      s.contains('hanging') ||
      s.contains('dead-hang')) {
    return EquipmentGlyph.pullupBar;
  }
  if (s.contains('dip') && eq != 'machine') {
    return EquipmentGlyph.dipBars;
  }
  if (s.contains('captains-chair')) {
    return EquipmentGlyph.dipBars;
  }
  if (s.contains('ez-bar') || s.contains('ez-curl') || s.contains('preacher-curl-ez')) {
    return EquipmentGlyph.ezBar;
  }
  if (s.contains('bench') ||
      s.contains('incline-barbell') ||
      s.contains('incline-dumbbell-press') ||
      s.contains('flat-dumbbell-press') ||
      s.contains('decline-dumbbell') ||
      s.contains('skullcrusher') ||
      s.contains('chest-supported-db')) {
    return EquipmentGlyph.benchPress;
  }
  if (eq == 'machine') {
    if (s.contains('leg-') ||
        s.contains('squat') ||
        s.contains('calf') ||
        s.contains('hip-') ||
        s.contains('glute')) {
      return EquipmentGlyph.legMachine;
    }
    return EquipmentGlyph.chestMachine;
  }
  if (eq == 'dumbbell') {
    return EquipmentGlyph.dumbbell;
  }
  if (eq == 'barbell') {
    return EquipmentGlyph.barbell;
  }
  return EquipmentGlyph.bodyweightFloor;
}

/// Handcrafted 2D gym equipment icon matched accurately to each exercise.
final class ExerciseEquipmentIcon extends StatelessWidget {
  const ExerciseEquipmentIcon({
    super.key,
    required this.slug,
    required this.equipment,
    this.size = 44,
    this.showFrame = true,
  });

  final String slug;
  final String equipment;
  final double size;
  final bool showFrame;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final glyph = resolveEquipmentGlyph(slug: slug, equipment: equipment);

    final painter = CustomPaint(
      size: Size.square(showFrame ? size * 0.62 : size),
      painter: _EquipmentIconPainter(
        glyph: glyph,
        strokeColor: colors.text,
        accentColor: colors.accent,
        mutedColor: colors.textSecondary,
      ),
    );

    if (!showFrame) return painter;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: colors.surface2,
        borderRadius: ZunoRadius.smBorder,
        border: Border.all(color: colors.line),
      ),
      alignment: Alignment.center,
      child: painter,
    );
  }
}

final class _EquipmentIconPainter extends CustomPainter {
  const _EquipmentIconPainter({
    required this.glyph,
    required this.strokeColor,
    required this.accentColor,
    required this.mutedColor,
  });

  final EquipmentGlyph glyph;
  final Color strokeColor;
  final Color accentColor;
  final Color mutedColor;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final line = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = (s * 0.085).clamp(1.6, 3.0)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final muted = Paint()
      ..color = mutedColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = (s * 0.075).clamp(1.4, 2.6)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillAccent = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill;

    final fillStroke = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.fill;

    switch (glyph) {
      case EquipmentGlyph.barbell:
        // Olympic shaft + double plates on both sides
        canvas.drawLine(Offset(s * 0.08, s * 0.5), Offset(s * 0.92, s * 0.5), line);
        for (final x in <double>[0.18, 0.74]) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(s * x, s * 0.24, s * 0.08, s * 0.52),
              Radius.circular(s * 0.03),
            ),
            fillAccent,
          );
        }
        for (final x in <double>[0.09, 0.84]) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(s * x, s * 0.32, s * 0.07, s * 0.36),
              Radius.circular(s * 0.025),
            ),
            fillStroke,
          );
        }

      case EquipmentGlyph.ezBar:
        // Cambered W-shaped EZ bar + outer plates
        final path = Path()
          ..moveTo(s * 0.14, s * 0.54)
          ..lineTo(s * 0.32, s * 0.54)
          ..lineTo(s * 0.42, s * 0.40)
          ..lineTo(s * 0.50, s * 0.54)
          ..lineTo(s * 0.58, s * 0.40)
          ..lineTo(s * 0.68, s * 0.54)
          ..lineTo(s * 0.86, s * 0.54);
        canvas.drawPath(path, line);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.10, s * 0.34, s * 0.09, s * 0.40),
            Radius.circular(s * 0.03),
          ),
          fillAccent,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.81, s * 0.34, s * 0.09, s * 0.40),
            Radius.circular(s * 0.03),
          ),
          fillAccent,
        );

      case EquipmentGlyph.dumbbell:
        canvas.save();
        canvas.translate(s * 0.5, s * 0.5);
        canvas.rotate(-0.62);
        canvas.drawLine(Offset(-s * 0.32, 0), Offset(s * 0.32, 0), line);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset(-s * 0.28, 0), width: s * 0.16, height: s * 0.42),
            Radius.circular(s * 0.04),
          ),
          fillAccent,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset(s * 0.28, 0), width: s * 0.16, height: s * 0.42),
            Radius.circular(s * 0.04),
          ),
          fillAccent,
        );
        canvas.restore();

      case EquipmentGlyph.tbarLandmine:
        // Floor pivot sleeve on bottom-left + angled steel bar + plates + V-handle
        canvas.drawLine(Offset(s * 0.08, s * 0.84), Offset(s * 0.92, s * 0.84), muted);
        canvas.drawCircle(Offset(s * 0.18, s * 0.78), s * 0.07, fillStroke);
        canvas.drawLine(Offset(s * 0.18, s * 0.78), Offset(s * 0.82, s * 0.28), line);
        // Stacked plates on upper end
        canvas.save();
        canvas.translate(s * 0.70, s * 0.37);
        canvas.rotate(-0.66);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: s * 0.11, height: s * 0.38),
            Radius.circular(s * 0.03),
          ),
          fillAccent,
        );
        canvas.restore();
        // V-grip handle above shaft
        canvas.drawLine(Offset(s * 0.52, s * 0.52), Offset(s * 0.46, s * 0.34), line);
        canvas.drawLine(Offset(s * 0.52, s * 0.52), Offset(s * 0.62, s * 0.34), line);

      case EquipmentGlyph.benchPress:
        // Bench pad + legs + rack upright + racked barbell
        canvas.drawLine(Offset(s * 0.14, s * 0.66), Offset(s * 0.84, s * 0.66), line);
        canvas.drawLine(Offset(s * 0.24, s * 0.66), Offset(s * 0.24, s * 0.88), muted);
        canvas.drawLine(Offset(s * 0.74, s * 0.66), Offset(s * 0.74, s * 0.88), muted);
        canvas.drawLine(Offset(s * 0.30, s * 0.66), Offset(s * 0.30, s * 0.22), muted);
        canvas.drawLine(Offset(s * 0.14, s * 0.30), Offset(s * 0.86, s * 0.30), line);
        canvas.drawCircle(Offset(s * 0.20, s * 0.30), s * 0.10, fillAccent);
        canvas.drawCircle(Offset(s * 0.80, s * 0.30), s * 0.10, fillAccent);

      case EquipmentGlyph.cablePulley:
        // Vertical cable tower + weight stack + top pulley + cable + handle
        canvas.drawLine(Offset(s * 0.24, s * 0.12), Offset(s * 0.24, s * 0.88), line);
        canvas.drawLine(Offset(s * 0.14, s * 0.88), Offset(s * 0.46, s * 0.88), line);
        canvas.drawLine(Offset(s * 0.24, s * 0.14), Offset(s * 0.68, s * 0.14), line);
        // Weight stack plates
        for (var i = 0; i < 4; i++) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(s * 0.14, s * (0.48 + i * 0.09), s * 0.20, s * 0.06),
              Radius.circular(s * 0.02),
            ),
            i == 1 ? fillAccent : fillStroke,
          );
        }
        // Top pulley + cable line + handle
        canvas.drawCircle(Offset(s * 0.68, s * 0.18), s * 0.06, fillAccent);
        canvas.drawLine(Offset(s * 0.68, s * 0.24), Offset(s * 0.68, s * 0.56), muted);
        canvas.drawLine(Offset(s * 0.54, s * 0.58), Offset(s * 0.82, s * 0.58), line);

      case EquipmentGlyph.smithMachine:
        // Twin vertical guide posts + top crossbar + guided bar
        canvas.drawLine(Offset(s * 0.24, s * 0.12), Offset(s * 0.24, s * 0.88), muted);
        canvas.drawLine(Offset(s * 0.76, s * 0.12), Offset(s * 0.76, s * 0.88), muted);
        canvas.drawLine(Offset(s * 0.20, s * 0.14), Offset(s * 0.80, s * 0.14), line);
        canvas.drawLine(Offset(s * 0.10, s * 0.48), Offset(s * 0.90, s * 0.48), line);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.12, s * 0.34, s * 0.08, s * 0.28),
            Radius.circular(s * 0.025),
          ),
          fillAccent,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.80, s * 0.34, s * 0.08, s * 0.28),
            Radius.circular(s * 0.025),
          ),
          fillAccent,
        );

      case EquipmentGlyph.legMachine:
        // 45-degree leg press / sled frame + seat + loaded sled
        canvas.drawLine(Offset(s * 0.12, s * 0.84), Offset(s * 0.88, s * 0.84), muted);
        canvas.drawLine(Offset(s * 0.22, s * 0.84), Offset(s * 0.38, s * 0.56), line); // backrest
        canvas.drawLine(Offset(s * 0.38, s * 0.62), Offset(s * 0.82, s * 0.20), muted); // sled rail
        canvas.drawLine(Offset(s * 0.56, s * 0.26), Offset(s * 0.78, s * 0.48), line); // footplate
        canvas.drawCircle(Offset(s * 0.74, s * 0.28), s * 0.10, fillAccent);

      case EquipmentGlyph.chestMachine:
        // Seated machine + weight stack + pressing arms
        canvas.drawLine(Offset(s * 0.16, s * 0.86), Offset(s * 0.84, s * 0.86), muted);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.18, s * 0.26, s * 0.20, s * 0.52),
            Radius.circular(s * 0.03),
          ),
          muted,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.21, s * 0.44, s * 0.14, s * 0.14),
            Radius.circular(s * 0.02),
          ),
          fillAccent,
        );
        canvas.drawLine(Offset(s * 0.56, s * 0.36), Offset(s * 0.56, s * 0.84), line);
        canvas.drawLine(Offset(s * 0.56, s * 0.64), Offset(s * 0.78, s * 0.64), line);
        canvas.drawLine(Offset(s * 0.42, s * 0.28), Offset(s * 0.74, s * 0.44), line);

      case EquipmentGlyph.pullupBar:
        // Overhead frame + wide pull-up bar with red grips
        canvas.drawLine(Offset(s * 0.16, s * 0.88), Offset(s * 0.16, s * 0.24), muted);
        canvas.drawLine(Offset(s * 0.84, s * 0.88), Offset(s * 0.84, s * 0.24), muted);
        canvas.drawLine(Offset(s * 0.10, s * 0.24), Offset(s * 0.90, s * 0.24), line);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.26, s * 0.18, s * 0.14, s * 0.11),
            Radius.circular(s * 0.03),
          ),
          fillAccent,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.60, s * 0.18, s * 0.14, s * 0.11),
            Radius.circular(s * 0.03),
          ),
          fillAccent,
        );

      case EquipmentGlyph.dipBars:
        // Parallel dip rails
        canvas.drawLine(Offset(s * 0.24, s * 0.86), Offset(s * 0.24, s * 0.34), line);
        canvas.drawLine(Offset(s * 0.24, s * 0.34), Offset(s * 0.42, s * 0.34), line);
        canvas.drawLine(Offset(s * 0.76, s * 0.86), Offset(s * 0.76, s * 0.34), line);
        canvas.drawLine(Offset(s * 0.58, s * 0.34), Offset(s * 0.76, s * 0.34), line);
        canvas.drawCircle(Offset(s * 0.34, s * 0.34), s * 0.07, fillAccent);
        canvas.drawCircle(Offset(s * 0.66, s * 0.34), s * 0.07, fillAccent);

      case EquipmentGlyph.bodyweightFloor:
        // Athletic push-up / bodyweight silhouette over floor mat
        canvas.drawLine(Offset(s * 0.10, s * 0.80), Offset(s * 0.90, s * 0.80), muted);
        canvas.drawCircle(Offset(s * 0.74, s * 0.38), s * 0.09, fillAccent);
        canvas.drawLine(Offset(s * 0.20, s * 0.74), Offset(s * 0.66, s * 0.46), line);
        canvas.drawLine(Offset(s * 0.64, s * 0.48), Offset(s * 0.68, s * 0.76), line);
    }
  }

  @override
  bool shouldRepaint(covariant _EquipmentIconPainter oldDelegate) =>
      oldDelegate.glyph != glyph ||
      oldDelegate.strokeColor != strokeColor ||
      oldDelegate.accentColor != accentColor;
}
