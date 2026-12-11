import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

enum ExerciseMotionPattern {
  benchPressFlat,
  benchPressIncline,
  benchPressDecline,
  tbarLandmineRow,
  chestSupportedRow,
  bentOverRow,
  latPulldown,
  seatedCableRow,
  cableFlyPecDeck,
  tricepPushdown,
  overheadTricepSkull,
  bicepCurl,
  overheadPress,
  lateralRaise,
  squat,
  legPress,
  legExtension,
  legCurl,
  deadliftRdl,
  hipThrust,
  pullUp,
  dip,
  pushUp,
  lunge,
  calfRaise,
  coreCrunch,
  hangingLegRaise,
  plank,
  shrug,
}

/// Maps every single one of Zuno's 150 exercise slugs to its exact matching
/// biomechanical motion pattern so every exercise shows a real animation with
/// accurate moving gym equipment.
ExerciseMotionPattern resolveExerciseMotion({
  required String slug,
  required String equipment,
  required String primaryMuscle,
}) {
  final s = slug.toLowerCase();

  // Specific compound & isolation matches first
  if (s.startsWith('t-bar') ||
      s.contains('-t-bar') ||
      s.contains('tbar') ||
      s.contains('meadows')) {
    return ExerciseMotionPattern.tbarLandmineRow;
  }
  if (s.contains('landmine-press')) {
    return ExerciseMotionPattern.overheadPress;
  }
  if (s.contains('chest-supported')) {
    return ExerciseMotionPattern.chestSupportedRow;
  }
  if (s.contains('incline') &&
      (s.contains('press') || s.contains('bench')) &&
      !s.contains('skull')) {
    return ExerciseMotionPattern.benchPressIncline;
  }
  if (s.contains('decline') && s.contains('press')) {
    return ExerciseMotionPattern.benchPressDecline;
  }
  if (s.contains('bench-press') ||
      s.contains('flat-dumbbell-press') ||
      s.contains('machine-chest-press') ||
      s.contains('jm-press')) {
    return ExerciseMotionPattern.benchPressFlat;
  }
  if (s.contains('pulldown')) {
    return ExerciseMotionPattern.latPulldown;
  }
  if (s.contains('seated-cable-row') ||
      s.contains('single-arm-cable-row') ||
      s.contains('machine-seated-row') ||
      s.contains('face-pull')) {
    return ExerciseMotionPattern.seatedCableRow;
  }
  if (s.contains('row')) {
    return ExerciseMotionPattern.bentOverRow;
  }
  if (s.contains('fly') || s.contains('pec-deck')) {
    return ExerciseMotionPattern.cableFlyPecDeck;
  }
  if (s.contains('pushdown') || s.contains('cable-kickback') && primaryMuscle == 'triceps') {
    return ExerciseMotionPattern.tricepPushdown;
  }
  if (s.contains('skullcrusher') ||
      s.contains('overhead-extension') ||
      s.contains('katana') ||
      s.contains('tricep-extension')) {
    return ExerciseMotionPattern.overheadTricepSkull;
  }
  if (s.contains('leg-curl') || s.contains('nordic') || s.contains('glute-ham')) {
    return ExerciseMotionPattern.legCurl;
  }
  if (s.contains('leg-extension')) {
    return ExerciseMotionPattern.legExtension;
  }
  if (s.contains('curl') || s.contains('wrist-roller')) {
    return ExerciseMotionPattern.bicepCurl;
  }
  if (s.contains('overhead') ||
      s.contains('shoulder-press') ||
      s.contains('arnold-press')) {
    return ExerciseMotionPattern.overheadPress;
  }
  if (s.contains('lateral') ||
      s.contains('front-raise') ||
      s.contains('lu-raise') ||
      s.contains('upright-row') ||
      s.contains('hip-abduction') ||
      s.contains('hip-adduction')) {
    return ExerciseMotionPattern.lateralRaise;
  }
  if (s.contains('leg-press') && !s.contains('calf')) {
    return ExerciseMotionPattern.legPress;
  }
  if (s.contains('calf') || s.contains('tibialis')) {
    return ExerciseMotionPattern.calfRaise;
  }
  if (s.contains('lunge') || s.contains('split-squat') || s.contains('step-up')) {
    return ExerciseMotionPattern.lunge;
  }
  if (s.contains('squat')) {
    return ExerciseMotionPattern.squat;
  }
  if (s.contains('hip-thrust') || s.contains('glute-bridge')) {
    return ExerciseMotionPattern.hipThrust;
  }
  if (s.contains('deadlift') ||
      s.contains('rdl') ||
      s.contains('rack-pull') ||
      s.contains('good-morning') ||
      s.contains('back-extension') ||
      s.contains('hyperextension') ||
      s.contains('pull-through') ||
      s.contains('kickback-glute')) {
    return ExerciseMotionPattern.deadliftRdl;
  }
  if (s.contains('pull-up') || s.contains('chin-up') || s.contains('dead-hang')) {
    return ExerciseMotionPattern.pullUp;
  }
  if (s.contains('dip')) {
    return ExerciseMotionPattern.dip;
  }
  if (s.contains('push-up')) {
    return ExerciseMotionPattern.pushUp;
  }
  if (s.contains('leg-raise') || s.contains('dragon-flag')) {
    return ExerciseMotionPattern.hangingLegRaise;
  }
  if (s.contains('plank') || s.contains('dead-bug') || s.contains('rollout') || s.contains('pallof')) {
    return ExerciseMotionPattern.plank;
  }
  if (s.contains('crunch') || s.contains('situp') || s.contains('woodchop')) {
    return ExerciseMotionPattern.coreCrunch;
  }
  if (s.contains('shrug') || s.contains('farmers') || s.contains('suitcase') || s.contains('plate-pinch')) {
    return ExerciseMotionPattern.shrug;
  }

  return switch (primaryMuscle) {
    'chest' => ExerciseMotionPattern.benchPressFlat,
    'back' => ExerciseMotionPattern.bentOverRow,
    'shoulders' => ExerciseMotionPattern.overheadPress,
    'biceps' || 'forearms' => ExerciseMotionPattern.bicepCurl,
    'triceps' => ExerciseMotionPattern.tricepPushdown,
    'quads' => ExerciseMotionPattern.squat,
    'hamstrings' || 'glutes' => ExerciseMotionPattern.deadliftRdl,
    'calves' => ExerciseMotionPattern.calfRaise,
    _ => ExerciseMotionPattern.coreCrunch,
  };
}

/// Returns human-friendly tempo cue for the current phase of [repPhase] (0..1).
String phaseLabelForRep(double cycleT, ExerciseMotionPattern pattern) {
  final isPull = switch (pattern) {
    ExerciseMotionPattern.tbarLandmineRow ||
    ExerciseMotionPattern.chestSupportedRow ||
    ExerciseMotionPattern.bentOverRow ||
    ExerciseMotionPattern.latPulldown ||
    ExerciseMotionPattern.seatedCableRow ||
    ExerciseMotionPattern.pullUp ||
    ExerciseMotionPattern.bicepCurl ||
    ExerciseMotionPattern.legCurl => true,
    _ => false,
  };
  if (cycleT < 0.44) {
    return isPull ? 'Control back slowly' : 'Lower with control';
  }
  if (cycleT < 0.56) {
    return 'Full stretch';
  }
  if (cycleT < 0.88) {
    return isPull ? 'Pull strong & squeeze' : 'Drive up strong';
  }
  return 'Hold & squeeze';
}

/// Converts normalized loop time [cycleT] (0..1) into smooth biomechanical
/// contraction value `p` in `0.0` (bottom/stretch) .. `1.0` (top/peak squeeze)
/// with realistic eccentric pacing and brief pauses at top and bottom.
double biomechanicalProgress(double cycleT) {
  if (cycleT < 0.44) {
    // Controlled eccentric lowering: 1.0 -> 0.0
    final u = cycleT / 0.44;
    return 1.0 - _smoothStep(u);
  }
  if (cycleT < 0.56) {
    // Brief stretch pause at bottom
    return 0.0;
  }
  if (cycleT < 0.88) {
    // Crisp concentric drive: 0.0 -> 1.0
    final u = (cycleT - 0.56) / 0.32;
    return _smoothStep(u);
  }
  // Brief contraction hold at top
  return 1.0;
}

double _smoothStep(double x) => x * x * (3 - 2 * x);

/// Full articulated 2D athletic figure + moving gym equipment painter.
final class ExerciseDemoPainter extends CustomPainter {
  const ExerciseDemoPainter({
    required this.pattern,
    required this.equipment,
    required this.p,
    required this.isFemale,
    required this.isDark,
    required this.accent,
    required this.bodyColor,
    required this.equipmentColor,
    required this.gridColor,
  });

  final ExerciseMotionPattern pattern;
  final String equipment;
  final double p; // 0 = stretched/bottom, 1 = contracted/top
  final bool isFemale;
  final bool isDark;
  final Color accent;
  final Color bodyColor;
  final Color equipmentColor;
  final Color gridColor;

  Offset _lerp(Offset a, Offset b, double t) => Offset(
    a.dx + (b.dx - a.dx) * t,
    a.dy + (b.dy - a.dy) * t,
  );

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Subtle studio floor line & minimal vertical reference lines
    final floorY = h * 0.86;
    canvas.drawLine(
      Offset(w * 0.06, floorY),
      Offset(w * 0.94, floorY),
      Paint()
        ..color = gridColor
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round,
    );

    final eqPaint = Paint()
      ..color = equipmentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final eqFill = Paint()
      ..color = equipmentColor.withValues(alpha: 0.25)
      ..style = PaintingStyle.fill;

    final plateFill = Paint()
      ..color = accent
      ..style = PaintingStyle.fill;

    final plateRim = Paint()
      ..color = bodyColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    final cablePaint = Paint()
      ..color = accent.withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    final limbStroke = Paint()
      ..color = bodyColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = isFemale ? 6.2 : 7.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final backLimbStroke = Paint()
      ..color = bodyColor.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = isFemale ? 5.6 : 6.6
      ..strokeCap = StrokeCap.round;

    final torsoStroke = Paint()
      ..color = bodyColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = isFemale ? 9.5 : 11.5
      ..strokeCap = StrokeCap.round;

    final headFill = Paint()..color = bodyColor;

    // Active muscle glow pulse stronger at peak contraction
    void drawMuscleGlow(Offset center, double radius) {
      final alpha = 0.22 + 0.45 * p;
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..shader = RadialGradient(
            colors: <Color>[
              accent.withValues(alpha: alpha),
              accent.withValues(alpha: 0),
            ],
          ).createShader(Rect.fromCircle(center: center, radius: radius)),
      );
    }

    void drawPlate(Offset c, double r) {
      canvas.drawCircle(c, r, plateFill);
      canvas.drawCircle(c, r * 0.36, Paint()..color = isDark ? const Color(0xFF181A21) : const Color(0xFFEDF0F4));
      canvas.drawCircle(c, r, plateRim);
    }

    void drawDumbbell(Offset hand, double angle) {
      canvas.save();
      canvas.translate(hand.dx, hand.dy);
      canvas.rotate(angle);
      canvas.drawLine(const Offset(-10, 0), const Offset(10, 0), eqPaint);
      canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(-14, -6, 6, 12), const Radius.circular(2)),
        plateFill,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(8, -6, 6, 12), const Radius.circular(2)),
        plateFill,
      );
      canvas.restore();
    }

    void drawCableTower(double x, double topY, double stackOffset) {
      // Steel frame & moving weight stack
      canvas.drawLine(Offset(x, topY), Offset(x, floorY), eqPaint);
      canvas.drawLine(Offset(x - 14, floorY), Offset(x + 14, floorY), eqPaint);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x - 10, floorY - 46 - stackOffset, 20, 26),
          const Radius.circular(3),
        ),
        eqFill,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x - 10, floorY - 46 - stackOffset, 20, 26),
          const Radius.circular(3),
        ),
        eqPaint..strokeWidth = 2.0,
      );
      // Selected pin plate in red
      canvas.drawRect(
        Rect.fromLTWH(x - 9, floorY - 38 - stackOffset, 18, 5),
        plateFill,
      );
      eqPaint.strokeWidth = 3.2;
    }

    // Dispatch exact biomechanical animation & equipment
    switch (pattern) {
      case ExerciseMotionPattern.benchPressFlat:
      case ExerciseMotionPattern.benchPressIncline:
      case ExerciseMotionPattern.benchPressDecline:
        final inclineDeg = switch (pattern) {
          ExerciseMotionPattern.benchPressIncline => -32.0,
          ExerciseMotionPattern.benchPressDecline => 14.0,
          _ => 0.0,
        };
        final rad = inclineDeg * math.pi / 180;
        final hip = Offset(w * 0.56, floorY - 34);
        final shoulder = Offset(
          hip.dx - math.cos(rad) * 48,
          hip.dy + math.sin(rad) * 48,
        );
        final head = Offset(
          shoulder.dx - math.cos(rad) * 18,
          shoulder.dy + math.sin(rad) * 18 - 4,
        );
        final knee = Offset(hip.dx + 28, hip.dy + 4);
        final foot = Offset(knee.dx + 4, floorY - 2);

        // Bench pad & support posts + rack
        canvas.drawLine(
          Offset(shoulder.dx - 16, shoulder.dy + 9),
          Offset(hip.dx + 14, hip.dy + 9),
          eqPaint..strokeWidth = 5,
        );
        eqPaint.strokeWidth = 3.2;
        canvas.drawLine(Offset(shoulder.dx - 4, shoulder.dy + 10), Offset(shoulder.dx - 4, floorY), eqPaint);
        canvas.drawLine(Offset(hip.dx + 6, hip.dy + 10), Offset(hip.dx + 6, floorY), eqPaint);
        // Rack upright for barbell/smith
        if (equipment != 'dumbbell') {
          canvas.drawLine(Offset(shoulder.dx - 14, floorY), Offset(shoulder.dx - 14, shoulder.dy - 58), eqPaint);
        }

        // Body
        canvas.drawLine(hip, knee, limbStroke);
        canvas.drawLine(knee, foot, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);

        // Arm pressing straight upward
        final handLow = Offset(shoulder.dx + 4, shoulder.dy - 14);
        final handHigh = Offset(shoulder.dx + 2, shoulder.dy - 54);
        final hand = _lerp(handLow, handHigh, p);
        final elbow = _lerp(
          Offset(shoulder.dx + 10, shoulder.dy + 8),
          Offset(shoulder.dx + 5, shoulder.dy - 27),
          p,
        );
        drawMuscleGlow(Offset(shoulder.dx + 6, shoulder.dy - 2), 18);
        canvas.drawLine(shoulder, elbow, limbStroke);
        canvas.drawLine(elbow, hand, limbStroke);

        // Equipment in hand
        if (equipment == 'dumbbell') {
          drawDumbbell(hand, 0);
        } else {
          drawPlate(hand, 12);
        }

      case ExerciseMotionPattern.tbarLandmineRow:
        // Floor pivot anchor on left + angled T-bar loaded with plates + V-handle!
        final pivot = Offset(w * 0.14, floorY - 6);
        final foot = Offset(w * 0.64, floorY - 2);
        final knee = Offset(w * 0.60, floorY - 34);
        final hip = Offset(w * 0.68, floorY - 64);
        final shoulder = Offset(w * 0.44, floorY - 90);
        final head = Offset(shoulder.dx - 14, shoulder.dy - 10);

        // Anchor sleeve
        canvas.drawCircle(pivot, 6.5, Paint()..color = equipmentColor);
        // Body hinged at 45°
        canvas.drawLine(foot, knee, limbStroke);
        canvas.drawLine(knee, hip, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset((hip.dx + shoulder.dx) * 0.5, (hip.dy + shoulder.dy) * 0.5 - 4), 20);

        // Bar end & V-handle moving from hanging stretch -> chest squeeze
        final handLow = Offset(shoulder.dx - 6, floorY - 36);
        final handHigh = Offset(shoulder.dx + 10, floorY - 68);
        final hand = _lerp(handLow, handHigh, p);
        final elbow = _lerp(
          Offset(shoulder.dx - 2, floorY - 63),
          Offset(shoulder.dx + 22, floorY - 96),
          p,
        );

        // Angled steel T-bar shaft extending from floor pivot through grip to stacked plates
        final dir = hand - pivot;
        final barEnd = pivot + dir * 1.18;
        canvas.drawLine(pivot, barEnd, eqPaint..strokeWidth = 4.0);
        eqPaint.strokeWidth = 3.2;
        // Loaded plates on bar end
        final plateCenter = pivot + dir * 0.90;
        drawPlate(plateCenter, 13);
        // V-grip collar
        canvas.drawLine(hand, Offset(hand.dx, hand.dy + 10), eqPaint);

        // Pulling arm
        canvas.drawLine(shoulder, elbow, limbStroke);
        canvas.drawLine(elbow, hand, limbStroke);

      case ExerciseMotionPattern.chestSupportedRow:
        // Angled chest pad + seat + machine/DB row
        final hip = Offset(w * 0.62, floorY - 34);
        final shoulder = Offset(w * 0.44, floorY - 76);
        final head = Offset(shoulder.dx - 11, shoulder.dy - 14);
        // Pad & machine frame
        canvas.drawLine(Offset(w * 0.36, floorY - 78), Offset(w * 0.54, floorY - 40), eqPaint..strokeWidth = 5);
        eqPaint.strokeWidth = 3.2;
        canvas.drawLine(Offset(w * 0.45, floorY - 58), Offset(w * 0.45, floorY), eqPaint);
        canvas.drawLine(Offset(hip.dx - 8, hip.dy + 6), Offset(hip.dx + 14, hip.dy + 6), eqPaint);
        canvas.drawLine(Offset(hip.dx + 4, hip.dy + 6), Offset(hip.dx + 4, floorY), eqPaint);

        // Body
        canvas.drawLine(hip, Offset(hip.dx + 10, floorY - 2), limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset(shoulder.dx + 12, shoulder.dy + 14), 18);

        final hand = _lerp(Offset(w * 0.24, floorY - 54), Offset(w * 0.48, floorY - 54), p);
        final elbow = _lerp(Offset(w * 0.34, floorY - 62), Offset(w * 0.60, floorY - 68), p);
        // Machine lever arm
        canvas.drawLine(Offset(w * 0.22, floorY - 94), hand, eqPaint);
        drawPlate(Offset(w * 0.22, floorY - 78), 10);
        canvas.drawLine(shoulder, elbow, limbStroke);
        canvas.drawLine(elbow, hand, limbStroke);

      case ExerciseMotionPattern.bentOverRow:
        final foot = Offset(w * 0.56, floorY - 2);
        final knee = Offset(w * 0.52, floorY - 34);
        final hip = Offset(w * 0.62, floorY - 64);
        final shoulder = Offset(w * 0.38, floorY - 82);
        final head = Offset(shoulder.dx - 14, shoulder.dy - 6);

        canvas.drawLine(foot, knee, limbStroke);
        canvas.drawLine(knee, hip, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset(w * 0.49, floorY - 75), 18);

        final hand = _lerp(Offset(shoulder.dx, floorY - 30), Offset(shoulder.dx + 14, floorY - 64), p);
        final elbow = _lerp(Offset(shoulder.dx + 2, floorY - 56), Offset(shoulder.dx + 24, floorY - 94), p);
        canvas.drawLine(shoulder, elbow, limbStroke);
        canvas.drawLine(elbow, hand, limbStroke);
        if (equipment == 'dumbbell') {
          drawDumbbell(hand, 0);
        } else {
          drawPlate(hand, 12);
        }

      case ExerciseMotionPattern.latPulldown:
        // Tall overhead cable pulley + moving weight stack + seated lifter!
        final towerX = w * 0.24;
        final pulleyPos = Offset(w * 0.54, h * 0.14);
        drawCableTower(towerX, h * 0.12, p * 26);
        canvas.drawLine(Offset(towerX, h * 0.14), pulleyPos, eqPaint);
        canvas.drawCircle(pulleyPos, 5.5, plateFill);

        // Seat & knee pad
        final hip = Offset(w * 0.56, floorY - 34);
        canvas.drawLine(Offset(hip.dx - 16, hip.dy + 6), Offset(hip.dx + 16, hip.dy + 6), eqPaint);
        canvas.drawLine(Offset(hip.dx, hip.dy + 6), Offset(hip.dx, floorY), eqPaint);

        final shoulder = Offset(hip.dx + 4 * p, hip.dy - 46);
        final head = Offset(shoulder.dx, shoulder.dy - 15);
        final knee = Offset(hip.dx - 24, hip.dy + 2);
        final foot = Offset(knee.dx - 2, floorY - 2);
        canvas.drawLine(hip, knee, limbStroke);
        canvas.drawLine(knee, foot, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset(shoulder.dx + 4, shoulder.dy + 16), 19);

        final hand = _lerp(Offset(pulleyPos.dx, pulleyPos.dy + 26), Offset(shoulder.dx - 8, shoulder.dy + 2), p);
        final elbow = _lerp(Offset(shoulder.dx - 6, shoulder.dy - 26), Offset(shoulder.dx + 4, shoulder.dy + 22), p);

        // Cable line & pulldown bar
        canvas.drawLine(pulleyPos, hand, cablePaint);
        canvas.drawLine(Offset(hand.dx - 14, hand.dy), Offset(hand.dx + 14, hand.dy), eqPaint);
        canvas.drawLine(shoulder, elbow, limbStroke);
        canvas.drawLine(elbow, hand, limbStroke);

      case ExerciseMotionPattern.seatedCableRow:
        // Horizontal cable pulley tower + weight stack + seated row
        final towerX = w * 0.18;
        final pulley = Offset(towerX + 8, floorY - 46);
        drawCableTower(towerX, h * 0.22, p * 24);
        canvas.drawCircle(pulley, 5, plateFill);

        // Bench & footplate
        final hip = Offset(w * 0.66, floorY - 28);
        canvas.drawLine(Offset(w * 0.36, floorY - 22), Offset(w * 0.78, floorY - 22), eqPaint);
        canvas.drawLine(Offset(w * 0.36, floorY - 38), Offset(w * 0.36, floorY), eqPaint);

        final shoulder = _lerp(Offset(hip.dx - 10, hip.dy - 44), Offset(hip.dx + 4, hip.dy - 48), p);
        final head = Offset(shoulder.dx - 2, shoulder.dy - 15);
        final knee = Offset(hip.dx - 24, hip.dy - 8);
        final foot = Offset(w * 0.38, floorY - 26);

        canvas.drawLine(hip, knee, limbStroke);
        canvas.drawLine(knee, foot, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset(shoulder.dx + 4, shoulder.dy + 14), 18);

        final hand = _lerp(Offset(w * 0.38, floorY - 46), Offset(hip.dx - 10, floorY - 48), p);
        final elbow = _lerp(Offset(w * 0.49, floorY - 56), Offset(hip.dx + 12, floorY - 52), p);
        canvas.drawLine(pulley, hand, cablePaint);
        canvas.drawLine(shoulder, elbow, limbStroke);
        canvas.drawLine(elbow, hand, limbStroke);

      case ExerciseMotionPattern.cableFlyPecDeck:
        // Front view: twin cable towers OR pec-deck sweeping arms squeezing chest!
        final cx = w * 0.50;
        drawCableTower(w * 0.14, h * 0.16, p * 22);
        drawCableTower(w * 0.86, h * 0.16, p * 22);
        final lPulley = Offset(w * 0.18, h * 0.42);
        final rPulley = Offset(w * 0.82, h * 0.42);

        final hip = Offset(cx, floorY - 42);
        final lShoulder = Offset(cx - 16, floorY - 82);
        final rShoulder = Offset(cx + 16, floorY - 82);
        final head = Offset(cx, floorY - 98);

        canvas.drawLine(hip, Offset(cx - 10, floorY - 2), limbStroke);
        canvas.drawLine(hip, Offset(cx + 10, floorY - 2), limbStroke);
        canvas.drawLine(Offset(cx, floorY - 42), Offset(cx, floorY - 84), torsoStroke..strokeWidth = 16);
        torsoStroke.strokeWidth = isFemale ? 9.5 : 11.5;
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset(cx, floorY - 74), 20);

        final lHand = _lerp(Offset(cx - 52, floorY - 76), Offset(cx - 8, floorY - 68), p);
        final rHand = _lerp(Offset(cx + 52, floorY - 76), Offset(cx + 8, floorY - 68), p);
        final lElbow = _lerp(Offset(cx - 36, floorY - 72), Offset(cx - 26, floorY - 66), p);
        final rElbow = _lerp(Offset(cx + 36, floorY - 72), Offset(cx + 26, floorY - 66), p);

        canvas.drawLine(lPulley, lHand, cablePaint);
        canvas.drawLine(rPulley, rHand, cablePaint);
        canvas.drawLine(lShoulder, lElbow, limbStroke);
        canvas.drawLine(lElbow, lHand, limbStroke);
        canvas.drawLine(rShoulder, rElbow, limbStroke);
        canvas.drawLine(rElbow, rHand, limbStroke);

      case ExerciseMotionPattern.tricepPushdown:
        // High cable tower + pinned elbow extending straight down!
        final towerX = w * 0.24;
        final pulley = Offset(towerX + 18, h * 0.16);
        drawCableTower(towerX, h * 0.14, p * 22);
        canvas.drawLine(Offset(towerX, h * 0.16), pulley, eqPaint);
        canvas.drawCircle(pulley, 5, plateFill);

        final foot = Offset(w * 0.62, floorY - 2);
        final hip = Offset(w * 0.62, floorY - 52);
        final shoulder = Offset(w * 0.58, floorY - 96);
        final head = Offset(shoulder.dx - 2, shoulder.dy - 15);
        final elbow = Offset(shoulder.dx - 6, shoulder.dy + 24);
        final hand = _lerp(
          Offset(elbow.dx - 20, elbow.dy - 14),
          Offset(elbow.dx - 6, elbow.dy + 26),
          p,
        );

        canvas.drawLine(foot, hip, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset(shoulder.dx - 4, shoulder.dy + 12), 14);
        canvas.drawLine(pulley, hand, cablePaint);
        canvas.drawLine(shoulder, elbow, limbStroke);
        canvas.drawLine(elbow, hand, limbStroke);

      case ExerciseMotionPattern.overheadTricepSkull:
        // Lying skullcrusher or overhead extension
        final hip = Offset(w * 0.60, floorY - 32);
        final shoulder = Offset(w * 0.36, floorY - 32);
        final head = Offset(w * 0.26, floorY - 36);
        canvas.drawLine(Offset(w * 0.24, floorY - 23), Offset(w * 0.68, floorY - 23), eqPaint..strokeWidth = 5);
        eqPaint.strokeWidth = 3.2;
        canvas.drawLine(Offset(w * 0.32, floorY - 22), Offset(w * 0.32, floorY), eqPaint);
        canvas.drawLine(Offset(w * 0.62, floorY - 22), Offset(w * 0.62, floorY), eqPaint);

        canvas.drawLine(hip, Offset(w * 0.74, floorY - 28), limbStroke);
        canvas.drawLine(Offset(w * 0.74, floorY - 28), Offset(w * 0.76, floorY - 2), limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);

        final elbow = Offset(shoulder.dx - 2, shoulder.dy - 26);
        final hand = _lerp(
          Offset(head.dx - 6, head.dy - 14),
          Offset(elbow.dx + 4, elbow.dy - 26),
          p,
        );
        drawMuscleGlow(Offset(shoulder.dx - 2, shoulder.dy - 14), 14);
        canvas.drawLine(shoulder, elbow, limbStroke);
        canvas.drawLine(elbow, hand, limbStroke);
        drawPlate(hand, 9);

      case ExerciseMotionPattern.bicepCurl:
        final foot = Offset(w * 0.54, floorY - 2);
        final hip = Offset(w * 0.54, floorY - 52);
        final shoulder = Offset(w * 0.54, floorY - 96);
        final head = Offset(shoulder.dx, shoulder.dy - 15);
        final elbow = Offset(shoulder.dx - 2, shoulder.dy + 26);
        final hand = _lerp(
          Offset(elbow.dx - 4, elbow.dy + 26),
          Offset(shoulder.dx - 16, shoulder.dy + 6),
          p,
        );

        if (equipment == 'cable') {
          drawCableTower(w * 0.20, h * 0.18, p * 20);
          canvas.drawLine(Offset(w * 0.24, floorY - 10), hand, cablePaint);
        }

        canvas.drawLine(foot, hip, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset(shoulder.dx - 4, shoulder.dy + 16), 14);
        canvas.drawLine(shoulder, elbow, limbStroke);
        canvas.drawLine(elbow, hand, limbStroke);
        if (equipment == 'dumbbell') {
          drawDumbbell(hand, 0.3);
        } else if (equipment == 'barbell') {
          drawPlate(hand, 10);
        }

      case ExerciseMotionPattern.overheadPress:
        final hip = Offset(w * 0.50, floorY - 50);
        final shoulder = Offset(w * 0.50, floorY - 92);
        final head = Offset(w * 0.50, floorY - 107);

        canvas.drawLine(Offset(w * 0.45, floorY - 2), hip, limbStroke);
        canvas.drawLine(Offset(w * 0.55, floorY - 2), hip, backLimbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(shoulder, 18);

        final hand = _lerp(Offset(shoulder.dx - 8, shoulder.dy - 4), Offset(shoulder.dx - 2, shoulder.dy - 46), p);
        final elbow = _lerp(Offset(shoulder.dx - 12, shoulder.dy + 18), Offset(shoulder.dx - 4, shoulder.dy - 22), p);
        canvas.drawLine(shoulder, elbow, limbStroke);
        canvas.drawLine(elbow, hand, limbStroke);
        if (equipment == 'dumbbell') {
          drawDumbbell(hand, 0);
        } else {
          drawPlate(hand, 11);
        }

      case ExerciseMotionPattern.lateralRaise:
        // Front view raising both arms cleanly out to shoulder height!
        final cx = w * 0.50;
        final hip = Offset(cx, floorY - 46);
        final lShoulder = Offset(cx - 15, floorY - 88);
        final rShoulder = Offset(cx + 15, floorY - 88);
        final head = Offset(cx, floorY - 104);

        canvas.drawLine(hip, Offset(cx - 10, floorY - 2), limbStroke);
        canvas.drawLine(hip, Offset(cx + 10, floorY - 2), limbStroke);
        canvas.drawLine(hip, Offset(cx, floorY - 90), torsoStroke..strokeWidth = 16);
        torsoStroke.strokeWidth = isFemale ? 9.5 : 11.5;
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(lShoulder, 14);
        drawMuscleGlow(rShoulder, 14);

        final angle = p * 1.48; // 0 rad (down) -> ~85° (out)
        final lHand = Offset(lShoulder.dx - math.sin(angle) * 44, lShoulder.dy + math.cos(angle) * 44);
        final rHand = Offset(rShoulder.dx + math.sin(angle) * 44, rShoulder.dy + math.cos(angle) * 44);
        canvas.drawLine(lShoulder, lHand, limbStroke);
        canvas.drawLine(rShoulder, rHand, limbStroke);
        drawDumbbell(lHand, angle);
        drawDumbbell(rHand, -angle);

      case ExerciseMotionPattern.squat:
        // Side-view full-depth squat with barbell / smith / hack sled!
        final foot = Offset(w * 0.50, floorY - 2);
        final knee = _lerp(Offset(w * 0.36, floorY - 34), Offset(w * 0.49, floorY - 38), p);
        final hip = _lerp(Offset(w * 0.62, floorY - 38), Offset(w * 0.52, floorY - 68), p);
        final shoulder = _lerp(Offset(w * 0.44, floorY - 76), Offset(w * 0.50, floorY - 110), p);
        final head = Offset(shoulder.dx - 4, shoulder.dy - 14);

        if (equipment == 'smith' || equipment == 'machine') {
          canvas.drawLine(Offset(w * 0.48, h * 0.10), Offset(w * 0.48, floorY), eqPaint);
        }

        canvas.drawLine(foot, knee, limbStroke);
        canvas.drawLine(knee, hip, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset((hip.dx + knee.dx) * 0.5, (hip.dy + knee.dy) * 0.5), 18);

        // Hands gripping bar on upper back
        final barPos = Offset(shoulder.dx + 4, shoulder.dy - 4);
        canvas.drawLine(shoulder, Offset(shoulder.dx + 12, shoulder.dy + 12), limbStroke);
        canvas.drawLine(Offset(shoulder.dx + 12, shoulder.dy + 12), barPos, limbStroke);
        if (equipment == 'dumbbell') {
          drawDumbbell(Offset(shoulder.dx - 12, shoulder.dy + 14), 0.4);
        } else {
          drawPlate(barPos, 13);
        }

      case ExerciseMotionPattern.legPress:
        // 45° sled with loaded plates + seated backrest!
        final seat = Offset(w * 0.30, floorY - 26);
        final shoulder = Offset(w * 0.20, floorY - 58);
        final head = Offset(shoulder.dx - 6, shoulder.dy - 14);
        // Backrest & sled rail
        canvas.drawLine(Offset(w * 0.16, floorY - 64), Offset(w * 0.34, floorY - 22), eqPaint..strokeWidth = 5);
        eqPaint.strokeWidth = 3.2;
        canvas.drawLine(Offset(w * 0.32, floorY - 20), Offset(w * 0.86, floorY - 82), eqPaint);

        final foot = _lerp(Offset(w * 0.56, floorY - 56), Offset(w * 0.78, floorY - 80), p);
        final knee = _lerp(Offset(w * 0.38, floorY - 64), Offset(w * 0.55, floorY - 54), p);

        // Footplate + sled plates moving along rail
        canvas.drawLine(Offset(foot.dx - 10, foot.dy - 14), Offset(foot.dx + 10, foot.dy + 14), eqPaint..strokeWidth = 5);
        eqPaint.strokeWidth = 3.2;
        drawPlate(Offset(foot.dx + 14, foot.dy - 6), 12);

        canvas.drawLine(seat, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset((seat.dx + knee.dx) * 0.5, (seat.dy + knee.dy) * 0.5), 18);
        canvas.drawLine(seat, knee, limbStroke);
        canvas.drawLine(knee, foot, limbStroke);

      case ExerciseMotionPattern.legExtension:
        // Seated leg extension machine + moving weight stack + roller arm!
        drawCableTower(w * 0.20, h * 0.24, p * 22);
        final hip = Offset(w * 0.48, floorY - 38);
        final shoulder = Offset(w * 0.44, floorY - 80);
        final head = Offset(shoulder.dx - 2, shoulder.dy - 15);
        final knee = Offset(w * 0.64, floorY - 38);

        canvas.drawLine(Offset(w * 0.40, floorY - 82), Offset(w * 0.44, floorY - 32), eqPaint..strokeWidth = 4);
        canvas.drawLine(Offset(w * 0.44, floorY - 32), Offset(w * 0.66, floorY - 32), eqPaint..strokeWidth = 4);
        eqPaint.strokeWidth = 3.2;
        canvas.drawLine(Offset(w * 0.54, floorY - 32), Offset(w * 0.54, floorY), eqPaint);

        final angle = _lerp(const Offset(0, 1), const Offset(1, -0.08), p);
        final foot = Offset(knee.dx + angle.dx * 34, knee.dy + angle.dy * 34);
        // Machine swing arm & ankle roller
        canvas.drawLine(knee, foot, eqPaint);
        canvas.drawCircle(foot, 6.5, plateFill);

        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset((hip.dx + knee.dx) * 0.5, hip.dy - 4), 16);
        canvas.drawLine(hip, knee, limbStroke);
        canvas.drawLine(knee, foot, limbStroke);

      case ExerciseMotionPattern.legCurl:
        // Lying / seated hamstring curl machine + moving weight stack
        drawCableTower(w * 0.18, h * 0.28, p * 22);
        final hip = Offset(w * 0.52, floorY - 38);
        final shoulder = Offset(w * 0.34, floorY - 46);
        final head = Offset(w * 0.24, floorY - 52);
        final knee = Offset(w * 0.72, floorY - 38);

        canvas.drawLine(Offset(w * 0.30, floorY - 32), Offset(w * 0.74, floorY - 32), eqPaint..strokeWidth = 4);
        eqPaint.strokeWidth = 3.2;
        canvas.drawLine(Offset(w * 0.52, floorY - 32), Offset(w * 0.52, floorY), eqPaint);

        final foot = _lerp(Offset(w * 0.90, floorY - 38), Offset(w * 0.62, floorY - 70), p);
        canvas.drawLine(knee, foot, eqPaint);
        canvas.drawCircle(foot, 6.5, plateFill);

        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset((hip.dx + knee.dx) * 0.5, hip.dy - 4), 16);
        canvas.drawLine(hip, knee, limbStroke);
        canvas.drawLine(knee, foot, limbStroke);

      case ExerciseMotionPattern.deadliftRdl:
        // Hip-hinge RDL / Deadlift with barbell gliding along shins!
        final foot = Offset(w * 0.48, floorY - 2);
        final knee = _lerp(Offset(w * 0.46, floorY - 34), Offset(w * 0.48, floorY - 36), p);
        final hip = _lerp(Offset(w * 0.64, floorY - 62), Offset(w * 0.50, floorY - 66), p);
        final shoulder = _lerp(Offset(w * 0.34, floorY - 72), Offset(w * 0.49, floorY - 108), p);
        final head = _lerp(Offset(w * 0.22, floorY - 74), Offset(w * 0.49, floorY - 122), p);
        final hand = Offset(shoulder.dx + 4, shoulder.dy + 44);

        canvas.drawLine(foot, knee, limbStroke);
        canvas.drawLine(knee, hip, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset((hip.dx + knee.dx) * 0.5, (hip.dy + knee.dy) * 0.5), 18);
        canvas.drawLine(shoulder, hand, limbStroke);
        if (equipment == 'dumbbell') {
          drawDumbbell(hand, 0);
        } else {
          drawPlate(hand, 13);
        }

      case ExerciseMotionPattern.hipThrust:
        // Bench-backed barbell hip thrust!
        final benchTop = Offset(w * 0.28, floorY - 36);
        canvas.drawRRect(
          RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.14, floorY - 36, 28, 36), const Radius.circular(4)),
          eqFill,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.14, floorY - 36, 28, 36), const Radius.circular(4)),
          eqPaint,
        );

        final shoulder = Offset(benchTop.dx + 8, benchTop.dy - 2);
        final head = Offset(shoulder.dx - 14, shoulder.dy - 10);
        final foot = Offset(w * 0.76, floorY - 2);
        final knee = _lerp(Offset(w * 0.72, floorY - 36), Offset(w * 0.74, floorY - 40), p);
        final hip = _lerp(Offset(w * 0.52, floorY - 14), Offset(w * 0.54, floorY - 40), p);

        canvas.drawLine(foot, knee, limbStroke);
        canvas.drawLine(knee, hip, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(hip, 18);
        drawPlate(Offset(hip.dx, hip.dy - 6), 12);

      case ExerciseMotionPattern.pullUp:
        // Overhead pull-up bar + full vertical body travel!
        final barY = h * 0.16;
        canvas.drawLine(Offset(w * 0.20, barY), Offset(w * 0.80, barY), eqPaint..strokeWidth = 4);
        eqPaint.strokeWidth = 3.2;
        canvas.drawLine(Offset(w * 0.22, barY), Offset(w * 0.22, floorY), eqPaint);
        canvas.drawLine(Offset(w * 0.78, barY), Offset(w * 0.78, floorY), eqPaint);

        final rise = p * 34;
        final cx = w * 0.50;
        final shoulderY = h * 0.44 - rise;
        final hipY = shoulderY + 34;
        final head = Offset(cx, shoulderY - 12);

        canvas.drawLine(Offset(cx, hipY), Offset(cx - 8, hipY + 32), limbStroke);
        canvas.drawLine(Offset(cx, hipY), Offset(cx + 8, hipY + 32), limbStroke);
        canvas.drawLine(Offset(cx, hipY), Offset(cx, shoulderY), torsoStroke..strokeWidth = 14);
        torsoStroke.strokeWidth = isFemale ? 9.5 : 11.5;
        canvas.drawCircle(head, 9.0, headFill);
        drawMuscleGlow(Offset(cx, shoulderY + 12), 18);

        final lHand = Offset(cx - 24, barY);
        final rHand = Offset(cx + 24, barY);
        final lElbow = _lerp(Offset(cx - 20, (shoulderY + barY) * 0.5), Offset(cx - 32, shoulderY + 14), p);
        final rElbow = _lerp(Offset(cx + 20, (shoulderY + barY) * 0.5), Offset(cx + 32, shoulderY + 14), p);
        canvas.drawLine(Offset(cx - 12, shoulderY), lElbow, limbStroke);
        canvas.drawLine(lElbow, lHand, limbStroke);
        canvas.drawLine(Offset(cx + 12, shoulderY), rElbow, limbStroke);
        canvas.drawLine(rElbow, rHand, limbStroke);

      case ExerciseMotionPattern.dip:
        final barY = floorY - 56;
        canvas.drawLine(Offset(w * 0.36, floorY), Offset(w * 0.36, barY), eqPaint);
        canvas.drawLine(Offset(w * 0.36, barY), Offset(w * 0.66, barY), eqPaint);
        final lift = p * 26;
        final shoulder = Offset(w * 0.52, barY - 10 - lift);
        final hip = Offset(w * 0.48, shoulder.dy + 34);
        final head = Offset(shoulder.dx + 4, shoulder.dy - 14);
        final hand = Offset(w * 0.52, barY);
        final elbow = Offset(w * 0.40, _lerp(Offset(0, barY - 18), Offset(0, barY - 22), p).dy);

        canvas.drawLine(hip, Offset(hip.dx - 4, hip.dy + 26), limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.0, headFill);
        drawMuscleGlow(shoulder, 16);
        canvas.drawLine(shoulder, elbow, limbStroke);
        canvas.drawLine(elbow, hand, limbStroke);

      case ExerciseMotionPattern.pushUp:
        final foot = Offset(w * 0.22, floorY - 4);
        final hand = Offset(w * 0.72, floorY - 4);
        final lift = p * 26;
        final shoulder = Offset(w * 0.68, floorY - 16 - lift);
        final hip = Offset(w * 0.46, floorY - 12 - lift * 0.55);
        final head = Offset(shoulder.dx + 14, shoulder.dy - 4);
        final elbow = Offset(w * 0.64, floorY - 12 - lift * 0.4);

        canvas.drawLine(foot, hip, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.0, headFill);
        drawMuscleGlow(shoulder, 16);
        canvas.drawLine(shoulder, elbow, limbStroke);
        canvas.drawLine(elbow, hand, limbStroke);

      case ExerciseMotionPattern.lunge:
        final drop = (1 - p) * 26;
        final frontFoot = Offset(w * 0.38, floorY - 2);
        final backFoot = Offset(w * 0.72, floorY - 2);
        final hip = Offset(w * 0.54, floorY - 64 + drop);
        final shoulder = Offset(w * 0.52, hip.dy - 40);
        final head = Offset(shoulder.dx - 2, shoulder.dy - 14);
        final frontKnee = Offset(w * 0.36, floorY - 34 + drop * 0.35);
        final backKnee = Offset(w * 0.62, floorY - 30 + drop * 0.88);

        canvas.drawLine(backFoot, backKnee, backLimbStroke);
        canvas.drawLine(backKnee, hip, backLimbStroke);
        canvas.drawLine(frontFoot, frontKnee, limbStroke);
        canvas.drawLine(frontKnee, hip, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset((hip.dx + frontKnee.dx) * 0.5, (hip.dy + frontKnee.dy) * 0.5), 18);
        final hand = Offset(shoulder.dx + 2, shoulder.dy + 34);
        canvas.drawLine(shoulder, hand, limbStroke);
        drawDumbbell(hand, 0);

      case ExerciseMotionPattern.calfRaise:
        // Elevated calf block + rising smoothly onto toes!
        canvas.drawRRect(
          RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.40, floorY - 12, 34, 12), const Radius.circular(3)),
          eqFill,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.40, floorY - 12, 34, 12), const Radius.circular(3)),
          eqPaint,
        );
        final lift = p * 18;
        final toe = Offset(w * 0.46, floorY - 12);
        final heel = Offset(w * 0.56, floorY - 4 - lift);
        final ankle = Offset(w * 0.50, floorY - 16 - lift * 0.8);
        final hip = Offset(w * 0.50, floorY - 64 - lift * 0.8);
        final shoulder = Offset(w * 0.50, floorY - 104 - lift * 0.8);
        final head = Offset(w * 0.50, shoulder.dy - 14);

        canvas.drawLine(toe, heel, limbStroke);
        canvas.drawLine(ankle, hip, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset(w * 0.52, floorY - 30 - lift * 0.5), 16);
        drawPlate(Offset(shoulder.dx + 4, shoulder.dy - 2), 11);

      case ExerciseMotionPattern.coreCrunch:
        if (equipment == 'cable') {
          drawCableTower(w * 0.22, h * 0.16, p * 22);
          final knee = Offset(w * 0.58, floorY - 4);
          final hip = Offset(w * 0.64, floorY - 36);
          final shoulder = _lerp(Offset(w * 0.54, floorY - 76), Offset(w * 0.44, floorY - 38), p);
          final head = Offset(shoulder.dx - 10, shoulder.dy - 8);
          canvas.drawLine(Offset(w * 0.72, floorY - 4), knee, limbStroke);
          canvas.drawLine(knee, hip, limbStroke);
          canvas.drawLine(hip, shoulder, torsoStroke);
          canvas.drawCircle(head, 9.0, headFill);
          drawMuscleGlow(Offset(w * 0.56, floorY - 52), 16);
          canvas.drawLine(Offset(w * 0.30, h * 0.18), Offset(shoulder.dx - 4, shoulder.dy - 6), cablePaint);
        } else {
          final hip = Offset(w * 0.54, floorY - 8);
          final knee = Offset(w * 0.72, floorY - 30);
          final foot = Offset(w * 0.82, floorY - 4);
          final shoulder = _lerp(Offset(w * 0.26, floorY - 12), Offset(w * 0.36, floorY - 42), p);
          final head = Offset(shoulder.dx - 12, shoulder.dy - 6);
          canvas.drawLine(foot, knee, limbStroke);
          canvas.drawLine(knee, hip, limbStroke);
          canvas.drawLine(hip, shoulder, torsoStroke);
          canvas.drawCircle(head, 9.0, headFill);
          drawMuscleGlow(Offset(w * 0.45, floorY - 22), 16);
        }

      case ExerciseMotionPattern.hangingLegRaise:
        final barY = h * 0.14;
        canvas.drawLine(Offset(w * 0.28, barY), Offset(w * 0.72, barY), eqPaint..strokeWidth = 4);
        eqPaint.strokeWidth = 3.2;
        final shoulder = Offset(w * 0.50, barY + 34);
        final hip = Offset(w * 0.50, shoulder.dy + 34);
        final head = Offset(w * 0.50, shoulder.dy - 12);
        final foot = _lerp(Offset(w * 0.50, hip.dy + 40), Offset(w * 0.24, hip.dy - 8), p);
        canvas.drawLine(Offset(w * 0.50, barY), shoulder, limbStroke);
        canvas.drawLine(shoulder, hip, torsoStroke);
        canvas.drawCircle(head, 9.0, headFill);
        drawMuscleGlow(Offset(w * 0.48, hip.dy - 10), 16);
        canvas.drawLine(hip, foot, limbStroke);

      case ExerciseMotionPattern.plank:
        final pulse = math.sin(p * math.pi) * 3;
        final foot = Offset(w * 0.20, floorY - 4);
        final hip = Offset(w * 0.46, floorY - 26 - pulse);
        final shoulder = Offset(w * 0.70, floorY - 28 - pulse);
        final head = Offset(w * 0.82, floorY - 30 - pulse);
        final elbow = Offset(w * 0.70, floorY - 4);
        canvas.drawLine(foot, hip, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke);
        canvas.drawLine(shoulder, elbow, limbStroke);
        canvas.drawLine(elbow, Offset(w * 0.82, floorY - 4), limbStroke);
        canvas.drawCircle(head, 9.0, headFill);
        drawMuscleGlow(Offset(w * 0.56, floorY - 26), 18);

      case ExerciseMotionPattern.shrug:
        final cx = w * 0.50;
        final shrugLift = p * 10;
        final hip = Offset(cx, floorY - 48);
        final shoulder = Offset(cx, floorY - 90 - shrugLift);
        final head = Offset(cx, floorY - 106);
        canvas.drawLine(Offset(cx - 10, floorY - 2), hip, limbStroke);
        canvas.drawLine(Offset(cx + 10, floorY - 2), hip, limbStroke);
        canvas.drawLine(hip, shoulder, torsoStroke..strokeWidth = 15);
        torsoStroke.strokeWidth = isFemale ? 9.5 : 11.5;
        canvas.drawCircle(head, 9.5, headFill);
        drawMuscleGlow(Offset(cx, shoulder.dy - 2), 18);
        final lHand = Offset(cx - 18, shoulder.dy + 42);
        final rHand = Offset(cx + 18, shoulder.dy + 42);
        canvas.drawLine(Offset(cx - 14, shoulder.dy), lHand, limbStroke);
        canvas.drawLine(Offset(cx + 14, shoulder.dy), rHand, limbStroke);
        drawDumbbell(lHand, 0);
        drawDumbbell(rHand, 0);
    }
  }

  @override
  bool shouldRepaint(covariant ExerciseDemoPainter oldDelegate) =>
      oldDelegate.p != p ||
      oldDelegate.pattern != pattern ||
      oldDelegate.equipment != equipment ||
      oldDelegate.isFemale != isFemale;
}
