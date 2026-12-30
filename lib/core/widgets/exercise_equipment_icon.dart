import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/exercise_3d_assets.dart';

enum EquipmentGlyph {
  chestSupportedTbar,
  tbarLandmine,
  benchPress,
  pecDeckMachine,
  plateLoadedMachine,
  cablePulley,
  smithMachine,
  hackLegPressSled,
  legCurlExtMachine,
  barbell,
  ezBar,
  dumbbell,
  pullupBar,
  dipBars,
  bodyweightFloor,
}

/// Resolves the exact gym-accurate custom equipment icon for every one of
/// Zuno's 150 exercises (including dedicated Plate-Loaded Chest-Supported
/// T-Bar Row, Landmine T-Bar, Pec Deck, Leg Sled, Leg Curl/Ext, etc.).
EquipmentGlyph resolveEquipmentGlyph({
  required String slug,
  required String equipment,
}) {
  final s = slug.toLowerCase();
  final eq = equipment.toLowerCase();

  // 1. Plate-Loaded Chest-Supported T-Bar Row Machine (NO cables!)
  if (s == 'chest-supported-row' ||
      s == 't-bar-row' ||
      s == 'kelso-shrug' ||
      (s.contains('chest-supported') && eq == 'machine')) {
    return EquipmentGlyph.chestSupportedTbar;
  }

  // 2. Floor Landmine / Standing T-Bar Row
  if (s.startsWith('t-bar') ||
      s.contains('-t-bar') ||
      s.contains('tbar') ||
      s.contains('meadows') ||
      s.contains('landmine')) {
    return EquipmentGlyph.tbarLandmine;
  }

  // 3. Pec Deck & Reverse Pec Deck Machine
  if (s.contains('pec-deck')) {
    return EquipmentGlyph.pecDeckMachine;
  }

  // 4. Smith Machine
  if (eq == 'smith' || s.contains('smith') || s.contains('jm-press')) {
    return EquipmentGlyph.smithMachine;
  }

  // 5. Pull-Up Bar / Overhead Hanging Station
  if (s.contains('pull-up') ||
      s.contains('chin-up') ||
      s.contains('hanging') ||
      s.contains('dead-hang')) {
    return EquipmentGlyph.pullupBar;
  }

  // 6. Parallel Dip / Captain's Chair Station
  if ((s.contains('dip') && eq != 'machine') || s.contains('captains-chair')) {
    return EquipmentGlyph.dipBars;
  }

  // 7. Cambered EZ-Bar (check before bench/barbell)
  if (s.contains('ez-bar') ||
      s.contains('ez-curl') ||
      s.contains('preacher-curl-ez') ||
      s.contains('skullcrusher')) {
    return EquipmentGlyph.ezBar;
  }

  // 8. Cable Pulley & Weight-Stack Tower (ONLY actual cable movements!)
  if (eq == 'cable' ||
      s.contains('cable') ||
      s.contains('pulldown') ||
      s.contains('face-pull') ||
      s.contains('pushdown') ||
      s.contains('katana') ||
      s.contains('pallof') ||
      s.contains('woodchop')) {
    return EquipmentGlyph.cablePulley;
  }

  // 9. Angled Plate-Loaded Leg Press / Hack Squat / Pendulum Sled
  if (s.contains('leg-press') ||
      s.contains('hack-squat') ||
      s.contains('pendulum-squat') ||
      s.contains('belt-squat')) {
    return EquipmentGlyph.hackLegPressSled;
  }

  // 10. Seated / Lying Leg Extension, Leg Curl, Hip & Calf Machines
  if (eq == 'machine' &&
      (s.contains('leg-') ||
          s.contains('calf') ||
          s.contains('hip-') ||
          s.contains('glute'))) {
    return EquipmentGlyph.legCurlExtMachine;
  }

  // 11. Plate-Loaded / Selectorized Upper-Body Machines
  if (eq == 'machine') {
    return EquipmentGlyph.plateLoadedMachine;
  }

  // 12. Free-Weight Bench Presses & Bench-Supported Lifts
  if (s.contains('bench') ||
      s.contains('incline-barbell') ||
      s.contains('incline-dumbbell-press') ||
      s.contains('flat-dumbbell-press') ||
      s.contains('decline-dumbbell') ||
      s.contains('dumbbell-fly') ||
      s.contains('chest-supported-db') ||
      s.contains('spider-curl')) {
    return EquipmentGlyph.benchPress;
  }

  // 13. Dumbbells
  if (eq == 'dumbbell') {
    return EquipmentGlyph.dumbbell;
  }

  // 14. Olympic Barbell
  if (eq == 'barbell') {
    return EquipmentGlyph.barbell;
  }

  // 15. Bodyweight / Mat / Floor
  return EquipmentGlyph.bodyweightFloor;
}

/// Realistic 3D studio exercise & equipment thumbnail accurately matched to
/// every one of Zuno's 150 exercises.
final class ExerciseEquipmentIcon extends StatelessWidget {
  const ExerciseEquipmentIcon({
    super.key,
    required this.slug,
    required this.equipment,
    this.primaryMuscle = '',
    this.size = 48,
    this.showFrame = true,
  });

  final String slug;
  final String equipment;
  final String primaryMuscle;
  final double size;
  final bool showFrame;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final assetPath = resolveExerciseIconAsset(
      slug: slug,
      equipment: equipment,
      primaryMuscle: primaryMuscle,
    );
    final glyph = resolveEquipmentGlyph(slug: slug, equipment: equipment);
    final radius = BorderRadius.circular((size * 0.22).clamp(8.0, 14.0));

    final img = ClipRRect(
      borderRadius: radius,
      child: Image.asset(
        assetPath,
        width: size,
        height: size,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.medium,
        gaplessPlayback: true,
        errorBuilder: (_, _, _) => Center(
          child: CustomPaint(
            size: Size.square(size * 0.62),
            painter: _EquipmentIconPainter(
              glyph: glyph,
              strokeColor: colors.text,
              accentColor: colors.accent,
              mutedColor: colors.textSecondary,
            ),
          ),
        ),
      ),
    );

    if (!showFrame) return img;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFF14171F),
        borderRadius: radius,
        border: Border.all(color: colors.line.withValues(alpha: 0.9), width: 1),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: img,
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
      ..strokeWidth = (s * 0.082).clamp(1.6, 2.9)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final muted = Paint()
      ..color = mutedColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = (s * 0.072).clamp(1.4, 2.5)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillAccent = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill;

    final fillStroke = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.fill;

    switch (glyph) {
      case EquipmentGlyph.chestSupportedTbar:
        // Real Plate-Loaded Chest-Supported T-Bar Row Machine:
        // Base rail + rear footplate + 45° padded chest bench + pivoted lever arm + front plates
        canvas.drawLine(
          Offset(s * 0.08, s * 0.86),
          Offset(s * 0.92, s * 0.86),
          muted,
        );
        // Rear footplate
        canvas.drawLine(
          Offset(s * 0.74, s * 0.86),
          Offset(s * 0.88, s * 0.72),
          line,
        );
        // Support post & angled chest pad
        canvas.drawLine(
          Offset(s * 0.56, s * 0.86),
          Offset(s * 0.56, s * 0.44),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.36, s * 0.30),
          Offset(s * 0.66, s * 0.54),
          line..strokeWidth = (s * 0.11).clamp(2.2, 3.6),
        );
        line.strokeWidth = (s * 0.082).clamp(1.6, 2.9);
        // Front pivot bracket + long steel T-Bar lever arm
        canvas.drawCircle(Offset(s * 0.18, s * 0.82), s * 0.055, fillStroke);
        canvas.drawLine(
          Offset(s * 0.18, s * 0.82),
          Offset(s * 0.48, s * 0.56),
          line,
        );
        // Olympic plates stacked on front weight horn (ZERO cables!)
        canvas.drawCircle(Offset(s * 0.28, s * 0.56), s * 0.13, fillAccent);
        canvas.drawCircle(
          Offset(s * 0.28, s * 0.56),
          s * 0.045,
          Paint()..color = strokeColor,
        );
        // Dual T-handle grip
        canvas.drawLine(
          Offset(s * 0.44, s * 0.52),
          Offset(s * 0.56, s * 0.62),
          line,
        );

      case EquipmentGlyph.tbarLandmine:
        // Floor landmine pivot sleeve + angled barbell + stacked plates + V-handle
        canvas.drawLine(
          Offset(s * 0.08, s * 0.84),
          Offset(s * 0.92, s * 0.84),
          muted,
        );
        canvas.drawCircle(Offset(s * 0.16, s * 0.78), s * 0.065, fillStroke);
        canvas.drawLine(
          Offset(s * 0.16, s * 0.78),
          Offset(s * 0.82, s * 0.28),
          line,
        );
        canvas.save();
        canvas.translate(s * 0.70, s * 0.37);
        canvas.rotate(-0.66);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset.zero,
              width: s * 0.12,
              height: s * 0.38,
            ),
            Radius.circular(s * 0.03),
          ),
          fillAccent,
        );
        canvas.restore();
        canvas.drawLine(
          Offset(s * 0.52, s * 0.52),
          Offset(s * 0.46, s * 0.34),
          line,
        );
        canvas.drawLine(
          Offset(s * 0.52, s * 0.52),
          Offset(s * 0.62, s * 0.34),
          line,
        );

      case EquipmentGlyph.pecDeckMachine:
        // Seated Pec Deck: overhead arched boom + central pad + twin curved fly arms
        canvas.drawLine(
          Offset(s * 0.18, s * 0.88),
          Offset(s * 0.82, s * 0.88),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.50, s * 0.88),
          Offset(s * 0.50, s * 0.16),
          muted,
        );
        // Overhead crossbar
        canvas.drawLine(
          Offset(s * 0.18, s * 0.18),
          Offset(s * 0.82, s * 0.18),
          line,
        );
        // Twin curved vertical fly handles
        canvas.drawLine(
          Offset(s * 0.22, s * 0.18),
          Offset(s * 0.22, s * 0.56),
          line,
        );
        canvas.drawLine(
          Offset(s * 0.78, s * 0.18),
          Offset(s * 0.78, s * 0.56),
          line,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.15, s * 0.36, s * 0.14, s * 0.24),
            Radius.circular(s * 0.04),
          ),
          fillAccent,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.71, s * 0.36, s * 0.14, s * 0.24),
            Radius.circular(s * 0.04),
          ),
          fillAccent,
        );
        // Central backrest & seat
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.42, s * 0.36, s * 0.16, s * 0.32),
            Radius.circular(s * 0.04),
          ),
          fillStroke,
        );
        canvas.drawLine(
          Offset(s * 0.36, s * 0.72),
          Offset(s * 0.64, s * 0.72),
          line,
        );

      case EquipmentGlyph.plateLoadedMachine:
        // Plate-loaded upper leverage press / row machine with Olympic plate horn
        canvas.drawLine(
          Offset(s * 0.12, s * 0.86),
          Offset(s * 0.88, s * 0.86),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.26, s * 0.86),
          Offset(s * 0.26, s * 0.20),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.26, s * 0.24),
          Offset(s * 0.72, s * 0.44),
          line,
        );
        // Olympic plate loaded on lever horn
        canvas.drawCircle(Offset(s * 0.30, s * 0.48), s * 0.13, fillAccent);
        canvas.drawCircle(
          Offset(s * 0.30, s * 0.48),
          s * 0.04,
          Paint()..color = strokeColor,
        );
        // Seat & backrest
        canvas.drawLine(
          Offset(s * 0.64, s * 0.40),
          Offset(s * 0.64, s * 0.86),
          line,
        );
        canvas.drawLine(
          Offset(s * 0.56, s * 0.68),
          Offset(s * 0.80, s * 0.68),
          line,
        );

      case EquipmentGlyph.barbell:
        canvas.drawLine(
          Offset(s * 0.08, s * 0.5),
          Offset(s * 0.92, s * 0.5),
          line,
        );
        for (final x in <double>[0.18, 0.74]) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(s * x, s * 0.22, s * 0.085, s * 0.56),
              Radius.circular(s * 0.03),
            ),
            fillAccent,
          );
        }
        for (final x in <double>[0.08, 0.84]) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(s * x, s * 0.30, s * 0.075, s * 0.40),
              Radius.circular(s * 0.025),
            ),
            fillStroke,
          );
        }

      case EquipmentGlyph.ezBar:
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
            Rect.fromLTWH(s * 0.09, s * 0.32, s * 0.095, s * 0.44),
            Radius.circular(s * 0.03),
          ),
          fillAccent,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.815, s * 0.32, s * 0.095, s * 0.44),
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
            Rect.fromCenter(
              center: Offset(-s * 0.28, 0),
              width: s * 0.17,
              height: s * 0.44,
            ),
            Radius.circular(s * 0.045),
          ),
          fillAccent,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(s * 0.28, 0),
              width: s * 0.17,
              height: s * 0.44,
            ),
            Radius.circular(s * 0.045),
          ),
          fillAccent,
        );
        canvas.restore();

      case EquipmentGlyph.benchPress:
        canvas.drawLine(
          Offset(s * 0.14, s * 0.66),
          Offset(s * 0.84, s * 0.66),
          line,
        );
        canvas.drawLine(
          Offset(s * 0.24, s * 0.66),
          Offset(s * 0.24, s * 0.88),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.74, s * 0.66),
          Offset(s * 0.74, s * 0.88),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.30, s * 0.66),
          Offset(s * 0.30, s * 0.22),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.14, s * 0.30),
          Offset(s * 0.86, s * 0.30),
          line,
        );
        canvas.drawCircle(Offset(s * 0.20, s * 0.30), s * 0.105, fillAccent);
        canvas.drawCircle(Offset(s * 0.80, s * 0.30), s * 0.105, fillAccent);

      case EquipmentGlyph.cablePulley:
        canvas.drawLine(
          Offset(s * 0.24, s * 0.12),
          Offset(s * 0.24, s * 0.88),
          line,
        );
        canvas.drawLine(
          Offset(s * 0.14, s * 0.88),
          Offset(s * 0.46, s * 0.88),
          line,
        );
        canvas.drawLine(
          Offset(s * 0.24, s * 0.14),
          Offset(s * 0.68, s * 0.14),
          line,
        );
        for (var i = 0; i < 4; i++) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(
                s * 0.14,
                s * (0.48 + i * 0.09),
                s * 0.20,
                s * 0.06,
              ),
              Radius.circular(s * 0.02),
            ),
            i == 1 ? fillAccent : fillStroke,
          );
        }
        canvas.drawCircle(Offset(s * 0.68, s * 0.18), s * 0.06, fillAccent);
        canvas.drawLine(
          Offset(s * 0.68, s * 0.24),
          Offset(s * 0.68, s * 0.56),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.54, s * 0.58),
          Offset(s * 0.82, s * 0.58),
          line,
        );

      case EquipmentGlyph.smithMachine:
        canvas.drawLine(
          Offset(s * 0.24, s * 0.12),
          Offset(s * 0.24, s * 0.88),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.76, s * 0.12),
          Offset(s * 0.76, s * 0.88),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.20, s * 0.14),
          Offset(s * 0.80, s * 0.14),
          line,
        );
        canvas.drawLine(
          Offset(s * 0.10, s * 0.48),
          Offset(s * 0.90, s * 0.48),
          line,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.11, s * 0.34, s * 0.09, s * 0.28),
            Radius.circular(s * 0.025),
          ),
          fillAccent,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.80, s * 0.34, s * 0.09, s * 0.28),
            Radius.circular(s * 0.025),
          ),
          fillAccent,
        );

      case EquipmentGlyph.hackLegPressSled:
        // 45° Plate-Loaded Leg Press / Hack Squat Sled
        canvas.drawLine(
          Offset(s * 0.12, s * 0.84),
          Offset(s * 0.88, s * 0.84),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.20, s * 0.84),
          Offset(s * 0.36, s * 0.56),
          line,
        );
        canvas.drawLine(
          Offset(s * 0.36, s * 0.62),
          Offset(s * 0.82, s * 0.18),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.56, s * 0.24),
          Offset(s * 0.78, s * 0.46),
          line,
        );
        canvas.drawCircle(Offset(s * 0.74, s * 0.28), s * 0.115, fillAccent);
        canvas.drawCircle(
          Offset(s * 0.74, s * 0.28),
          s * 0.038,
          Paint()..color = strokeColor,
        );

      case EquipmentGlyph.legCurlExtMachine:
        // Seated Leg Extension / Leg Curl cam machine + ankle roller pad
        canvas.drawLine(
          Offset(s * 0.12, s * 0.86),
          Offset(s * 0.88, s * 0.86),
          muted,
        );
        // Weight stack tower left
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.14, s * 0.24, s * 0.18, s * 0.54),
            Radius.circular(s * 0.03),
          ),
          muted,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.17, s * 0.44, s * 0.12, s * 0.14),
            Radius.circular(s * 0.02),
          ),
          fillAccent,
        );
        // Seat + backrest + cam swing arm + red foam roller pad
        canvas.drawLine(
          Offset(s * 0.46, s * 0.34),
          Offset(s * 0.46, s * 0.64),
          line,
        );
        canvas.drawLine(
          Offset(s * 0.46, s * 0.64),
          Offset(s * 0.72, s * 0.64),
          line,
        );
        canvas.drawLine(
          Offset(s * 0.58, s * 0.64),
          Offset(s * 0.58, s * 0.86),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.70, s * 0.64),
          Offset(s * 0.82, s * 0.44),
          line,
        );
        canvas.drawCircle(Offset(s * 0.82, s * 0.44), s * 0.085, fillAccent);

      case EquipmentGlyph.pullupBar:
        canvas.drawLine(
          Offset(s * 0.16, s * 0.88),
          Offset(s * 0.16, s * 0.24),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.84, s * 0.88),
          Offset(s * 0.84, s * 0.24),
          muted,
        );
        canvas.drawLine(
          Offset(s * 0.10, s * 0.24),
          Offset(s * 0.90, s * 0.24),
          line,
        );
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
        canvas.drawLine(
          Offset(s * 0.24, s * 0.86),
          Offset(s * 0.24, s * 0.34),
          line,
        );
        canvas.drawLine(
          Offset(s * 0.24, s * 0.34),
          Offset(s * 0.42, s * 0.34),
          line,
        );
        canvas.drawLine(
          Offset(s * 0.76, s * 0.86),
          Offset(s * 0.76, s * 0.34),
          line,
        );
        canvas.drawLine(
          Offset(s * 0.58, s * 0.34),
          Offset(s * 0.76, s * 0.34),
          line,
        );
        canvas.drawCircle(Offset(s * 0.34, s * 0.34), s * 0.07, fillAccent);
        canvas.drawCircle(Offset(s * 0.66, s * 0.34), s * 0.07, fillAccent);

      case EquipmentGlyph.bodyweightFloor:
        canvas.drawLine(
          Offset(s * 0.10, s * 0.80),
          Offset(s * 0.90, s * 0.80),
          muted,
        );
        canvas.drawCircle(Offset(s * 0.74, s * 0.38), s * 0.09, fillAccent);
        canvas.drawLine(
          Offset(s * 0.20, s * 0.74),
          Offset(s * 0.66, s * 0.46),
          line,
        );
        canvas.drawLine(
          Offset(s * 0.64, s * 0.48),
          Offset(s * 0.68, s * 0.76),
          line,
        );
    }
  }

  @override
  bool shouldRepaint(covariant _EquipmentIconPainter oldDelegate) =>
      oldDelegate.glyph != glyph ||
      oldDelegate.strokeColor != strokeColor ||
      oldDelegate.accentColor != accentColor;
}
