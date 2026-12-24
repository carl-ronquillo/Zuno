import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/widgets/exercise_demo_anatomy.dart';

enum ExerciseMotionPattern {
  benchPressFlat,
  benchPressIncline,
  benchPressDecline,
  chestSupportedTbarMachine,
  tbarLandmineRow,
  plateLoadedSeatedRow,
  bentOverRow,
  latPulldown,
  seatedCableRow,
  pecDeckMachine,
  cableFlyCrossover,
  dumbbellFly,
  tricepPushdown,
  overheadCableTricep,
  skullcrusherBench,
  bicepCurl,
  preacherCurl,
  overheadPress,
  lateralRaise,
  squat,
  hackSquatSled,
  legPress,
  legExtension,
  seatedLegCurl,
  lyingLegCurl,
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

/// Maps every single one of Zuno's 150 exercises to its exact real-world
/// movement pattern AND accurate gym machine (zero generic stickman or mismatched
/// cable machines!).
ExerciseMotionPattern resolveExerciseMotion({
  required String slug,
  required String equipment,
  required String primaryMuscle,
}) {
  final s = slug.toLowerCase();
  final eq = equipment.toLowerCase();

  // 1. Plate-Loaded Chest-Supported T-Bar Row Machine (NO cables!)
  if (s == 'chest-supported-row' ||
      s == 't-bar-row' ||
      s == 'kelso-shrug' ||
      (s.contains('chest-supported') && eq == 'machine')) {
    return ExerciseMotionPattern.chestSupportedTbarMachine;
  }
  // 2. Floor Landmine / Meadows T-Bar Row
  if (s.startsWith('t-bar') ||
      s.contains('-t-bar') ||
      s.contains('tbar') ||
      s.contains('meadows')) {
    return ExerciseMotionPattern.tbarLandmineRow;
  }
  // 3. Plate-Loaded Seated Row Machine (NO cables!)
  if (s == 'machine-seated-row') {
    return ExerciseMotionPattern.plateLoadedSeatedRow;
  }
  if (s.contains('landmine-press')) {
    return ExerciseMotionPattern.overheadPress;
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
      s.contains('face-pull')) {
    return ExerciseMotionPattern.seatedCableRow;
  }
  if (s.contains('row')) {
    return ExerciseMotionPattern.bentOverRow;
  }
  // Distinguish Pec Deck Machine vs Cable Crossover vs Dumbbell Fly!
  if (s.contains('pec-deck')) {
    return ExerciseMotionPattern.pecDeckMachine;
  }
  if (s.contains('fly')) {
    return eq == 'dumbbell'
        ? ExerciseMotionPattern.dumbbellFly
        : ExerciseMotionPattern.cableFlyCrossover;
  }
  if (s.contains('pushdown') ||
      (s.contains('cable-kickback') && primaryMuscle == 'triceps')) {
    return ExerciseMotionPattern.tricepPushdown;
  }
  if (s.contains('skullcrusher')) {
    return ExerciseMotionPattern.skullcrusherBench;
  }
  if (s.contains('tricep-extension') ||
      s.contains('overhead-extension') ||
      s.contains('katana')) {
    return ExerciseMotionPattern.overheadCableTricep;
  }
  if (s.contains('seated-leg-curl')) {
    return ExerciseMotionPattern.seatedLegCurl;
  }
  if (s.contains('leg-curl') || s.contains('nordic') || s.contains('glute-ham')) {
    return ExerciseMotionPattern.lyingLegCurl;
  }
  if (s.contains('leg-extension')) {
    return ExerciseMotionPattern.legExtension;
  }
  if (s.contains('preacher-curl') || s.contains('spider-curl')) {
    return ExerciseMotionPattern.preacherCurl;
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
  if (s.contains('hack-squat') || s.contains('pendulum-squat')) {
    return ExerciseMotionPattern.hackSquatSled;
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
  if (s.contains('plank') ||
      s.contains('dead-bug') ||
      s.contains('rollout') ||
      s.contains('pallof')) {
    return ExerciseMotionPattern.plank;
  }
  if (s.contains('crunch') || s.contains('situp') || s.contains('woodchop')) {
    return ExerciseMotionPattern.coreCrunch;
  }
  if (s.contains('shrug') ||
      s.contains('farmers') ||
      s.contains('suitcase') ||
      s.contains('plate-pinch')) {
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

String phaseLabelForRep(double cycleT, ExerciseMotionPattern pattern) {
  final isPull = switch (pattern) {
    ExerciseMotionPattern.chestSupportedTbarMachine ||
    ExerciseMotionPattern.tbarLandmineRow ||
    ExerciseMotionPattern.plateLoadedSeatedRow ||
    ExerciseMotionPattern.bentOverRow ||
    ExerciseMotionPattern.latPulldown ||
    ExerciseMotionPattern.seatedCableRow ||
    ExerciseMotionPattern.pullUp ||
    ExerciseMotionPattern.bicepCurl ||
    ExerciseMotionPattern.preacherCurl ||
    ExerciseMotionPattern.seatedLegCurl ||
    ExerciseMotionPattern.lyingLegCurl => true,
    _ => false,
  };
  if (cycleT < 0.44) {
    return isPull ? 'Control back slowly' : 'Lower with control';
  }
  if (cycleT < 0.56) return 'Full stretch';
  if (cycleT < 0.88) {
    return isPull ? 'Pull strong & squeeze' : 'Drive up strong';
  }
  return 'Hold & squeeze';
}

double biomechanicalProgress(double cycleT) {
  if (cycleT < 0.44) {
    return 1.0 - _smoothStep(cycleT / 0.44);
  }
  if (cycleT < 0.56) return 0.0;
  if (cycleT < 0.88) {
    return _smoothStep((cycleT - 0.56) / 0.32);
  }
  return 1.0;
}

double _smoothStep(double x) => x * x * (3 - 2 * x);

/// Full volumetric 3D-shaded anatomical figure + realistic moving gym equipment
/// demonstration painter (replaces stickman lines completely!).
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
  final double p; // 0 = stretch, 1 = peak contraction
  final bool isFemale;
  final bool isDark;
  final Color accent;
  final Color bodyColor;
  final Color equipmentColor;
  final Color gridColor;

  Offset _lerp(Offset a, Offset b, double t) =>
      Offset(a.dx + (b.dx - a.dx) * t, a.dy + (b.dy - a.dy) * t);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final floorY = h * 0.87;

    // Subtle studio gym floor shadow & crisp floor line
    canvas.drawRect(
      Rect.fromLTWH(0, floorY, w, h - floorY),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            Colors.black.withValues(alpha: isDark ? 0.25 : 0.06),
            Colors.transparent,
          ],
        ).createShader(Rect.fromLTWH(0, floorY, w, h - floorY)),
    );
    canvas.drawLine(
      Offset(w * 0.05, floorY),
      Offset(w * 0.95, floorY),
      Paint()
        ..color = gridColor
        ..strokeWidth = 1.6,
    );

    final a = SculptedAnatomy3D(
      canvas: canvas,
      isFemale: isFemale,
      isDark: isDark,
      accent: accent,
      p: p,
    );

    switch (pattern) {
      case ExerciseMotionPattern.chestSupportedTbarMachine:
        // AUTHENTIC PLATE-LOADED CHEST-SUPPORTED T-BAR ROW MACHINE (ZERO CABLES!)
        // Heavy A-frame base, rear diamond footplate, 45° padded chest pad,
        // front pivot hinge, pivoted steel T-Bar lever arm + Olympic plates on front horn!
        final pivot = Offset(w * 0.20, floorY - 8);
        // Base rail & support frame
        a.drawSteelBeam(Offset(w * 0.14, floorY - 3), Offset(w * 0.82, floorY - 3), width: 5.5);
        // Rear angled diamond footplate
        a.drawSteelBeam(Offset(w * 0.66, floorY - 4), Offset(w * 0.82, floorY - 24), width: 6.5);
        // Center pedestal supporting 45° chest pad
        a.drawSteelBeam(Offset(w * 0.48, floorY - 4), Offset(w * 0.48, floorY - 62), width: 6.0);
        a.drawLeatherPad(Offset(w * 0.38, floorY - 80), Offset(w * 0.59, floorY - 42), thickness: 10);

        // Lifter lying face-down against 45° chest pad with feet planted on footplate
        final foot = Offset(w * 0.74, floorY - 16);
        final knee = Offset(w * 0.65, floorY - 35);
        final hip = Offset(w * 0.59, floorY - 50);
        final shoulder = Offset(w * 0.41, floorY - 82);
        final head = Offset(shoulder.dx - 11, shoulder.dy - 14);

        a.drawMuscleLimb(hip, knee, rStart: 8.5, rMid: 8.0, rEnd: 5.8, backLimb: true);
        a.drawMuscleLimb(knee, foot, rStart: 5.6, rMid: 5.4, rEnd: 3.6, backLimb: true);
        a.drawMuscleLimb(hip, knee, rStart: 9.0, rMid: 8.4, rEnd: 6.0);
        a.drawMuscleLimb(knee, foot, rStart: 5.8, rMid: 5.6, rEnd: 3.8);
        a.drawFoot(foot, Offset(foot.dx - 7, foot.dy + 6));
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeBack: true);
        a.drawSculptedHead(shoulder, head, radius: 9.0);

        // Pivoted T-bar lever arm swinging in a true circular arc from front pivot!
        final handLow = Offset(w * 0.34, floorY - 40);
        final handHigh = Offset(w * 0.48, floorY - 58);
        final hand = _lerp(handLow, handHigh, p);
        final elbow = _lerp(
          Offset(w * 0.37, floorY - 62),
          Offset(w * 0.56, floorY - 76),
          p,
        );

        // Lever shaft extending from front floor pivot through weight horn to handle!
        final leverDir = hand - pivot;
        final hornPos = pivot + leverDir * 0.48;
        a.drawSteelBeam(pivot, hand, width: 5.0);
        canvas.drawCircle(pivot, 6.5, Paint()..color = const Color(0xFF2B313D));
        // Stacked Olympic weight plates on the front lever horn
        a.drawOlympicPlate(Offset(hornPos.dx - 4, hornPos.dy + 4), 14.5);
        a.drawOlympicPlate(Offset(hornPos.dx + 1, hornPos.dy + 1), 12.0);
        // Handle bar
        a.drawSteelBeam(Offset(hand.dx - 4, hand.dy - 6), Offset(hand.dx + 6, hand.dy + 4), width: 4.0);

        // Sculpted pulling arm
        a.drawShoulderCap(shoulder, active: true);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.8, rMid: 7.4, rEnd: 5.2, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 5.0, rMid: 4.8, rEnd: 3.4);

      case ExerciseMotionPattern.tbarLandmineRow:
        // FLOOR LANDMINE / MEADOWS T-BAR ROW (ZERO CABLES!)
        final pivot = Offset(w * 0.13, floorY - 7);
        final foot = Offset(w * 0.65, floorY - 4);
        final knee = Offset(w * 0.60, floorY - 36);
        final hip = Offset(w * 0.68, floorY - 66);
        final shoulder = Offset(w * 0.43, floorY - 88);
        final head = Offset(shoulder.dx - 14, shoulder.dy - 9);

        a.drawSteelBeam(Offset(w * 0.08, floorY - 3), Offset(w * 0.22, floorY - 3), width: 5.5);
        canvas.drawCircle(pivot, 6.5, Paint()..color = const Color(0xFF394150));

        a.drawMuscleLimb(hip, knee, rStart: 9.5, rMid: 8.8, rEnd: 6.2);
        a.drawMuscleLimb(knee, foot, rStart: 6.0, rMid: 6.2, rEnd: 3.8);
        a.drawFoot(foot, Offset(foot.dx - 11, floorY - 2));
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeBack: true);
        a.drawSculptedHead(shoulder, head, radius: 9.2);

        final hand = _lerp(Offset(shoulder.dx - 4, floorY - 36), Offset(shoulder.dx + 12, floorY - 66), p);
        final elbow = _lerp(Offset(shoulder.dx, floorY - 62), Offset(shoulder.dx + 22, floorY - 95), p);
        final dir = hand - pivot;
        final barEnd = pivot + dir * 1.15;
        a.drawSteelBeam(pivot, barEnd, width: 4.5);
        a.drawOlympicPlate(pivot + dir * 0.90, 14.0);
        // V-grip attachment
        a.drawSteelBeam(hand, Offset(hand.dx, hand.dy + 9), width: 3.4);

        a.drawShoulderCap(shoulder, active: true);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.8, rMid: 7.4, rEnd: 5.2, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 5.0, rMid: 4.6, rEnd: 3.4);

      case ExerciseMotionPattern.plateLoadedSeatedRow:
        // PLATE-LOADED SEATED HIGH/LOW ROW MACHINE (NO CABLES!)
        final hip = Offset(w * 0.62, floorY - 36);
        final shoulder = Offset(w * 0.56, floorY - 82);
        final head = Offset(shoulder.dx - 2, shoulder.dy - 16);
        final knee = Offset(w * 0.44, floorY - 34);
        final foot = Offset(w * 0.41, floorY - 4);

        // Machine chassis, seat, chest pad & overhead pivoted lever arm
        a.drawSteelBeam(Offset(w * 0.16, floorY - 3), Offset(w * 0.78, floorY - 3), width: 5.5);
        a.drawSteelBeam(Offset(w * 0.24, floorY - 4), Offset(w * 0.24, h * 0.16), width: 6.0);
        a.drawSteelBeam(Offset(w * 0.52, floorY - 4), Offset(w * 0.52, floorY - 76), width: 5.0);
        a.drawLeatherPad(Offset(w * 0.47, floorY - 78), Offset(w * 0.49, floorY - 48), thickness: 9.0);
        a.drawLeatherPad(Offset(w * 0.53, floorY - 28), Offset(w * 0.72, floorY - 28), thickness: 9.0);
        a.drawSteelBeam(Offset(w * 0.62, floorY - 28), Offset(w * 0.62, floorY - 4), width: 5.0);

        a.drawMuscleLimb(hip, knee, rStart: 9.0, rMid: 8.5, rEnd: 6.0);
        a.drawMuscleLimb(knee, foot, rStart: 5.8, rMid: 5.8, rEnd: 3.8);
        a.drawFoot(foot, Offset(foot.dx - 9, floorY - 2));
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeBack: true);
        a.drawSculptedHead(shoulder, head, radius: 9.2);

        final hand = _lerp(Offset(w * 0.30, floorY - 68), Offset(w * 0.54, floorY - 58), p);
        final elbow = _lerp(Offset(w * 0.42, floorY - 74), Offset(w * 0.68, floorY - 62), p);
        // Pivoted metal arm + Olympic plates on rear horn
        final topPivot = Offset(w * 0.24, h * 0.18);
        a.drawSteelBeam(topPivot, hand, width: 4.8);
        final plateHorn = _lerp(Offset(w * 0.22, floorY - 58), Offset(w * 0.30, floorY - 46), p);
        a.drawOlympicPlate(plateHorn, 13.5);

        a.drawShoulderCap(shoulder, active: true);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.8, rMid: 7.4, rEnd: 5.2, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 5.0, rMid: 4.8, rEnd: 3.4);

      case ExerciseMotionPattern.benchPressFlat:
      case ExerciseMotionPattern.benchPressIncline:
      case ExerciseMotionPattern.benchPressDecline:
        final inclineDeg = switch (pattern) {
          ExerciseMotionPattern.benchPressIncline => -32.0,
          ExerciseMotionPattern.benchPressDecline => 14.0,
          _ => 0.0,
        };
        final rad = inclineDeg * math.pi / 180;
        final hip = Offset(w * 0.58, floorY - 36);
        final shoulder = Offset(
          hip.dx - math.cos(rad) * 48,
          hip.dy + math.sin(rad) * 48,
        );
        final head = Offset(
          shoulder.dx - math.cos(rad) * 18,
          shoulder.dy + math.sin(rad) * 18 - 4,
        );
        final knee = Offset(hip.dx + 28, hip.dy + 4);
        final foot = Offset(knee.dx + 4, floorY - 4);

        // Commercial bench pad + steel frame + rack/smith uprights
        a.drawSteelBeam(Offset(shoulder.dx - 4, shoulder.dy + 12), Offset(shoulder.dx - 4, floorY - 2), width: 5.5);
        a.drawSteelBeam(Offset(hip.dx + 6, hip.dy + 12), Offset(hip.dx + 6, floorY - 2), width: 5.5);
        a.drawLeatherPad(
          Offset(shoulder.dx - 16, shoulder.dy + 10),
          Offset(hip.dx + 14, hip.dy + 10),
          thickness: 9.5,
        );
        if (equipment == 'smith') {
          a.drawSteelBeam(Offset(shoulder.dx + 2, h * 0.08), Offset(shoulder.dx + 2, floorY - 2), width: 4.5);
        } else if (equipment != 'dumbbell') {
          a.drawSteelBeam(Offset(shoulder.dx - 16, floorY - 2), Offset(shoulder.dx - 16, shoulder.dy - 58), width: 5.0);
        }

        a.drawMuscleLimb(hip, knee, rStart: 9.0, rMid: 8.4, rEnd: 6.0);
        a.drawMuscleLimb(knee, foot, rStart: 5.8, rMid: 5.6, rEnd: 3.8);
        a.drawFoot(foot, Offset(foot.dx + 10, floorY - 2));
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeChest: true);
        a.drawSculptedHead(shoulder, head, radius: 9.0);

        final hand = _lerp(
          Offset(shoulder.dx + 5, shoulder.dy - 14),
          Offset(shoulder.dx + 3, shoulder.dy - 56),
          p,
        );
        final elbow = _lerp(
          Offset(shoulder.dx + 11, shoulder.dy + 10),
          Offset(shoulder.dx + 6, shoulder.dy - 28),
          p,
        );
        a.drawShoulderCap(shoulder, active: true);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.8, rMid: 7.4, rEnd: 5.2, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 5.0, rMid: 4.8, rEnd: 3.4);

        if (equipment == 'dumbbell') {
          a.drawHexDumbbell(hand, 0);
        } else {
          a.drawOlympicPlate(hand, 13.5);
        }

      case ExerciseMotionPattern.bentOverRow:
        final foot = Offset(w * 0.56, floorY - 4);
        final knee = Offset(w * 0.52, floorY - 36);
        final hip = Offset(w * 0.63, floorY - 66);
        final shoulder = Offset(w * 0.37, floorY - 82);
        final head = Offset(shoulder.dx - 14, shoulder.dy - 6);

        a.drawMuscleLimb(hip, knee, rStart: 9.2, rMid: 8.6, rEnd: 6.0);
        a.drawMuscleLimb(knee, foot, rStart: 5.8, rMid: 5.8, rEnd: 3.8);
        a.drawFoot(foot, Offset(foot.dx - 10, floorY - 2));
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeBack: true);
        a.drawSculptedHead(shoulder, head, radius: 9.0);

        final hand = _lerp(Offset(shoulder.dx, floorY - 30), Offset(shoulder.dx + 14, floorY - 64), p);
        final elbow = _lerp(Offset(shoulder.dx + 2, floorY - 56), Offset(shoulder.dx + 24, floorY - 94), p);
        a.drawShoulderCap(shoulder, active: true);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.8, rMid: 7.4, rEnd: 5.2, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 5.0, rMid: 4.8, rEnd: 3.4);
        if (equipment == 'dumbbell') {
          a.drawHexDumbbell(hand, 0);
        } else {
          a.drawOlympicPlate(hand, 13.5);
        }

      case ExerciseMotionPattern.latPulldown:
        final towerX = w * 0.22;
        final pulley = Offset(w * 0.54, h * 0.14);
        a.drawCableStackTower(towerX, h * 0.11, floorY, p * 26);
        a.drawSteelBeam(Offset(towerX, h * 0.13), pulley, width: 5.0);

        final hip = Offset(w * 0.56, floorY - 36);
        final knee = Offset(hip.dx - 24, hip.dy + 2);
        final foot = Offset(knee.dx - 2, floorY - 4);
        final shoulder = Offset(hip.dx + 4 * p, hip.dy - 46);
        final head = Offset(shoulder.dx, shoulder.dy - 15);

        a.drawSteelBeam(Offset(hip.dx, hip.dy + 8), Offset(hip.dx, floorY - 2), width: 5.0);
        a.drawLeatherPad(Offset(hip.dx - 16, hip.dy + 7), Offset(hip.dx + 16, hip.dy + 7), thickness: 9);
        // Thigh hold-down foam roller
        a.drawLeatherPad(Offset(knee.dx - 4, knee.dy - 10), Offset(knee.dx + 12, knee.dy - 10), thickness: 8);

        a.drawMuscleLimb(hip, knee, rStart: 9.0, rMid: 8.4, rEnd: 6.0);
        a.drawMuscleLimb(knee, foot, rStart: 5.8, rMid: 5.8, rEnd: 3.8);
        a.drawFoot(foot, Offset(foot.dx - 10, floorY - 2));
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeBack: true);
        a.drawSculptedHead(shoulder, head, radius: 9.0);

        final hand = _lerp(Offset(pulley.dx, pulley.dy + 26), Offset(shoulder.dx - 8, shoulder.dy + 2), p);
        final elbow = _lerp(Offset(shoulder.dx - 6, shoulder.dy - 26), Offset(shoulder.dx + 4, shoulder.dy + 22), p);
        a.drawCableLine(pulley, hand);
        a.drawSteelBeam(Offset(hand.dx - 14, hand.dy), Offset(hand.dx + 14, hand.dy), width: 3.8);
        a.drawShoulderCap(shoulder, active: true);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.8, rMid: 7.4, rEnd: 5.2, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 5.0, rMid: 4.6, rEnd: 3.4);

      case ExerciseMotionPattern.seatedCableRow:
        final towerX = w * 0.17;
        final pulley = Offset(towerX + 14, floorY - 46);
        a.drawCableStackTower(towerX, h * 0.18, floorY, p * 24);
        a.drawSteelBeam(Offset(w * 0.34, floorY - 22), Offset(w * 0.80, floorY - 22), width: 5.0);
        a.drawLeatherPad(Offset(w * 0.52, floorY - 24), Offset(w * 0.78, floorY - 24), thickness: 9.0);
        a.drawSteelBeam(Offset(w * 0.36, floorY - 40), Offset(w * 0.36, floorY - 2), width: 5.5);

        final hip = Offset(w * 0.66, floorY - 30);
        final shoulder = _lerp(Offset(hip.dx - 10, hip.dy - 44), Offset(hip.dx + 4, hip.dy - 48), p);
        final head = Offset(shoulder.dx - 2, shoulder.dy - 15);
        final knee = Offset(hip.dx - 24, hip.dy - 8);
        final foot = Offset(w * 0.39, floorY - 26);

        a.drawMuscleLimb(hip, knee, rStart: 9.0, rMid: 8.4, rEnd: 6.0);
        a.drawMuscleLimb(knee, foot, rStart: 5.8, rMid: 5.6, rEnd: 3.8);
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeBack: true);
        a.drawSculptedHead(shoulder, head, radius: 9.0);

        final hand = _lerp(Offset(w * 0.38, floorY - 46), Offset(hip.dx - 10, floorY - 48), p);
        final elbow = _lerp(Offset(w * 0.49, floorY - 56), Offset(hip.dx + 12, floorY - 52), p);
        a.drawCableLine(pulley, hand);
        a.drawShoulderCap(shoulder, active: true);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.8, rMid: 7.4, rEnd: 5.2, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 5.0, rMid: 4.8, rEnd: 3.4);

      case ExerciseMotionPattern.pecDeckMachine:
        // SEATED PEC DECK FLY MACHINE (overhead boom, central pad, rotating fly arms!)
        final cx = w * 0.50;
        a.drawSteelBeam(Offset(cx, h * 0.14), Offset(cx, floorY - 2), width: 6.5);
        a.drawSteelBeam(Offset(w * 0.22, h * 0.16), Offset(w * 0.78, h * 0.16), width: 5.5);
        a.drawLeatherPad(Offset(cx, floorY - 82), Offset(cx, floorY - 44), thickness: 18);
        a.drawLeatherPad(Offset(cx - 18, floorY - 36), Offset(cx + 18, floorY - 36), thickness: 9);

        final hip = Offset(cx, floorY - 42);
        final shoulder = Offset(cx, floorY - 84);
        final head = Offset(cx, floorY - 100);
        a.drawMuscleLimb(Offset(cx - 10, hip.dy), Offset(cx - 12, floorY - 4), rStart: 8.0, rMid: 7.0, rEnd: 4.5);
        a.drawMuscleLimb(Offset(cx + 10, hip.dy), Offset(cx + 12, floorY - 4), rStart: 8.0, rMid: 7.0, rEnd: 4.5);
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, frontView: true, activeChest: true);
        a.drawSculptedHead(shoulder, head, radius: 9.0);

        final lHand = _lerp(Offset(cx - 50, floorY - 74), Offset(cx - 10, floorY - 68), p);
        final rHand = _lerp(Offset(cx + 50, floorY - 74), Offset(cx + 10, floorY - 68), p);
        final lElbow = _lerp(Offset(cx - 34, floorY - 72), Offset(cx - 24, floorY - 66), p);
        final rElbow = _lerp(Offset(cx + 34, floorY - 72), Offset(cx + 24, floorY - 66), p);

        // Pivoting steel fly arms hanging from overhead machine boom!
        a.drawSteelBeam(Offset(lHand.dx, h * 0.16), lHand, width: 4.2);
        a.drawSteelBeam(Offset(rHand.dx, h * 0.16), rHand, width: 4.2);
        a.drawShoulderCap(Offset(cx - 16, shoulder.dy), active: true);
        a.drawShoulderCap(Offset(cx + 16, shoulder.dy), active: true);
        a.drawMuscleLimb(Offset(cx - 16, shoulder.dy), lElbow, rStart: 6.4, rMid: 6.8, rEnd: 4.8, active: true);
        a.drawMuscleLimb(lElbow, lHand, rStart: 4.6, rMid: 4.4, rEnd: 3.4);
        a.drawMuscleLimb(Offset(cx + 16, shoulder.dy), rElbow, rStart: 6.4, rMid: 6.8, rEnd: 4.8, active: true);
        a.drawMuscleLimb(rElbow, rHand, rStart: 4.6, rMid: 4.4, rEnd: 3.4);

      case ExerciseMotionPattern.cableFlyCrossover:
        final cx = w * 0.50;
        a.drawCableStackTower(w * 0.13, h * 0.14, floorY, p * 22);
        a.drawCableStackTower(w * 0.87, h * 0.14, floorY, p * 22);
        final lPulley = Offset(w * 0.19, h * 0.42);
        final rPulley = Offset(w * 0.81, h * 0.42);

        final hip = Offset(cx, floorY - 44);
        final shoulder = Offset(cx, floorY - 86);
        final head = Offset(cx, floorY - 102);

        a.drawMuscleLimb(Offset(cx - 9, hip.dy), Offset(cx - 12, floorY - 4), rStart: 8.5, rMid: 7.4, rEnd: 4.6);
        a.drawMuscleLimb(Offset(cx + 9, hip.dy), Offset(cx + 12, floorY - 4), rStart: 8.5, rMid: 7.4, rEnd: 4.6);
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, frontView: true, activeChest: true);
        a.drawSculptedHead(shoulder, head, radius: 9.0);

        final lHand = _lerp(Offset(cx - 52, floorY - 76), Offset(cx - 8, floorY - 68), p);
        final rHand = _lerp(Offset(cx + 52, floorY - 76), Offset(cx + 8, floorY - 68), p);
        final lElbow = _lerp(Offset(cx - 34, floorY - 72), Offset(cx - 24, floorY - 66), p);
        final rElbow = _lerp(Offset(cx + 34, floorY - 72), Offset(cx + 24, floorY - 66), p);

        a.drawCableLine(lPulley, lHand);
        a.drawCableLine(rPulley, rHand);
        a.drawShoulderCap(Offset(cx - 16, shoulder.dy), active: true);
        a.drawShoulderCap(Offset(cx + 16, shoulder.dy), active: true);
        a.drawMuscleLimb(Offset(cx - 16, shoulder.dy), lElbow, rStart: 6.4, rMid: 6.8, rEnd: 4.8, active: true);
        a.drawMuscleLimb(lElbow, lHand, rStart: 4.6, rMid: 4.4, rEnd: 3.4);
        a.drawMuscleLimb(Offset(cx + 16, shoulder.dy), rElbow, rStart: 6.4, rMid: 6.8, rEnd: 4.8, active: true);
        a.drawMuscleLimb(rElbow, rHand, rStart: 4.6, rMid: 4.4, rEnd: 3.4);

      case ExerciseMotionPattern.dumbbellFly:
        // Flat bench + sweeping dumbbells arcing wide -> overhead chest squeeze!
        final cx = w * 0.50;
        a.drawSteelBeam(Offset(cx, floorY - 36), Offset(cx, floorY - 2), width: 6.0);
        a.drawLeatherPad(Offset(cx - 20, floorY - 38), Offset(cx + 20, floorY - 38), thickness: 11);
        final shoulder = Offset(cx, floorY - 50);
        final head = Offset(cx, floorY - 65);
        a.drawSculptedTorso(hip: Offset(cx, floorY - 36), shoulder: shoulder, frontView: true, activeChest: true);
        a.drawSculptedHead(shoulder, head, radius: 8.5);

        final ang = _lerp(const Offset(1.45, 0), const Offset(0.18, 0), p).dx;
        final lHand = Offset(cx - 14 - math.sin(ang) * 44, shoulder.dy - math.cos(ang) * 44);
        final rHand = Offset(cx + 14 + math.sin(ang) * 44, shoulder.dy - math.cos(ang) * 44);
        a.drawMuscleLimb(Offset(cx - 15, shoulder.dy), lHand, rStart: 6.2, rMid: 5.8, rEnd: 3.8, active: true);
        a.drawMuscleLimb(Offset(cx + 15, shoulder.dy), rHand, rStart: 6.2, rMid: 5.8, rEnd: 3.8, active: true);
        a.drawHexDumbbell(lHand, -ang);
        a.drawHexDumbbell(rHand, ang);

      case ExerciseMotionPattern.tricepPushdown:
        final towerX = w * 0.22;
        final pulley = Offset(towerX + 18, h * 0.16);
        a.drawCableStackTower(towerX, h * 0.13, floorY, p * 22);
        a.drawSteelBeam(Offset(towerX, h * 0.15), pulley, width: 4.8);

        final foot = Offset(w * 0.62, floorY - 4);
        final hip = Offset(w * 0.62, floorY - 52);
        final shoulder = Offset(w * 0.58, floorY - 96);
        final head = Offset(shoulder.dx - 2, shoulder.dy - 15);
        final elbow = Offset(shoulder.dx - 6, shoulder.dy + 24);
        final hand = _lerp(Offset(elbow.dx - 20, elbow.dy - 14), Offset(elbow.dx - 6, elbow.dy + 26), p);

        a.drawMuscleLimb(hip, foot, rStart: 9.0, rMid: 7.8, rEnd: 4.2);
        a.drawFoot(foot, Offset(foot.dx - 10, floorY - 2));
        a.drawSculptedTorso(hip: hip, shoulder: shoulder);
        a.drawSculptedHead(shoulder, head, radius: 9.0);
        a.drawCableLine(pulley, hand);
        a.drawShoulderCap(shoulder);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.8, rMid: 7.4, rEnd: 5.2, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 5.0, rMid: 4.8, rEnd: 3.4);

      case ExerciseMotionPattern.overheadCableTricep:
        // Standing facing away from cable tower OR seated overhead DB extension!
        final foot = Offset(w * 0.58, floorY - 4);
        final hip = Offset(w * 0.58, floorY - 52);
        final shoulder = Offset(w * 0.60, floorY - 96);
        final head = Offset(shoulder.dx + 4, shoulder.dy - 14);
        final elbow = Offset(shoulder.dx + 8, shoulder.dy - 24);
        final hand = _lerp(
          Offset(shoulder.dx - 14, shoulder.dy - 16),
          Offset(elbow.dx + 22, elbow.dy - 12),
          p,
        );

        if (equipment == 'cable') {
          a.drawCableStackTower(w * 0.20, h * 0.16, floorY, p * 22);
          a.drawCableLine(Offset(w * 0.28, floorY - 54), hand);
        }

        a.drawMuscleLimb(hip, foot, rStart: 9.0, rMid: 7.8, rEnd: 4.2);
        a.drawFoot(foot, Offset(foot.dx + 10, floorY - 2));
        a.drawSculptedTorso(hip: hip, shoulder: shoulder);
        a.drawSculptedHead(shoulder, head, radius: 9.0);
        a.drawShoulderCap(shoulder);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.8, rMid: 7.4, rEnd: 5.2, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 5.0, rMid: 4.6, rEnd: 3.4);
        if (equipment == 'dumbbell') {
          a.drawHexDumbbell(hand, 0.4);
        }

      case ExerciseMotionPattern.skullcrusherBench:
        final hip = Offset(w * 0.62, floorY - 34);
        final shoulder = Offset(w * 0.36, floorY - 34);
        final head = Offset(w * 0.25, floorY - 38);
        a.drawSteelBeam(Offset(w * 0.32, floorY - 24), Offset(w * 0.32, floorY - 2), width: 5.0);
        a.drawSteelBeam(Offset(w * 0.64, floorY - 24), Offset(w * 0.64, floorY - 2), width: 5.0);
        a.drawLeatherPad(Offset(w * 0.24, floorY - 25), Offset(w * 0.70, floorY - 25), thickness: 9.5);

        final knee = Offset(w * 0.75, floorY - 30);
        final foot = Offset(w * 0.77, floorY - 4);
        a.drawMuscleLimb(hip, knee, rStart: 8.8, rMid: 8.2, rEnd: 5.8);
        a.drawMuscleLimb(knee, foot, rStart: 5.6, rMid: 5.6, rEnd: 3.8);
        a.drawSculptedTorso(hip: hip, shoulder: shoulder);
        a.drawSculptedHead(shoulder, head, radius: 9.0);

        final elbow = Offset(shoulder.dx - 2, shoulder.dy - 26);
        final hand = _lerp(Offset(head.dx - 6, head.dy - 14), Offset(elbow.dx + 4, elbow.dy - 28), p);
        a.drawShoulderCap(shoulder);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.6, rMid: 7.4, rEnd: 5.0, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 4.8, rMid: 4.6, rEnd: 3.4);
        a.drawOlympicPlate(hand, 10.0);

      case ExerciseMotionPattern.preacherCurl:
        // Angled 45° Preacher Curl Bench supporting upper arm cleanly!
        final hip = Offset(w * 0.64, floorY - 34);
        final shoulder = Offset(w * 0.56, floorY - 78);
        final head = Offset(shoulder.dx - 4, shoulder.dy - 15);
        a.drawSteelBeam(Offset(w * 0.42, floorY - 4), Offset(w * 0.42, floorY - 64), width: 5.5);
        a.drawLeatherPad(Offset(w * 0.34, floorY - 46), Offset(w * 0.50, floorY - 68), thickness: 9.5);
        a.drawLeatherPad(Offset(w * 0.56, floorY - 28), Offset(w * 0.74, floorY - 28), thickness: 9.0);
        a.drawSteelBeam(Offset(w * 0.64, floorY - 28), Offset(w * 0.64, floorY - 2), width: 5.0);

        a.drawMuscleLimb(hip, Offset(w * 0.54, floorY - 4), rStart: 8.8, rMid: 7.6, rEnd: 4.2);
        a.drawSculptedTorso(hip: hip, shoulder: shoulder);
        a.drawSculptedHead(shoulder, head, radius: 9.0);

        final elbow = Offset(w * 0.41, floorY - 56);
        final hand = _lerp(Offset(w * 0.24, floorY - 44), Offset(w * 0.46, floorY - 76), p);
        a.drawShoulderCap(shoulder);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.6, rMid: 7.8, rEnd: 5.0, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 4.8, rMid: 4.8, rEnd: 3.4);
        if (equipment == 'dumbbell') {
          a.drawHexDumbbell(hand, 0.3);
        } else {
          a.drawOlympicPlate(hand, 10.5);
        }

      case ExerciseMotionPattern.bicepCurl:
        final foot = Offset(w * 0.56, floorY - 4);
        final hip = Offset(w * 0.56, floorY - 52);
        final shoulder = Offset(w * 0.56, floorY - 96);
        final head = Offset(shoulder.dx, shoulder.dy - 15);
        final elbow = Offset(shoulder.dx - 2, shoulder.dy + 26);
        final hand = _lerp(Offset(elbow.dx - 4, elbow.dy + 26), Offset(shoulder.dx - 16, shoulder.dy + 6), p);

        if (equipment == 'cable') {
          a.drawCableStackTower(w * 0.18, h * 0.16, floorY, p * 20);
          a.drawCableLine(Offset(w * 0.25, floorY - 12), hand);
        }

        a.drawMuscleLimb(hip, foot, rStart: 9.0, rMid: 7.8, rEnd: 4.2);
        a.drawFoot(foot, Offset(foot.dx - 10, floorY - 2));
        a.drawSculptedTorso(hip: hip, shoulder: shoulder);
        a.drawSculptedHead(shoulder, head, radius: 9.0);
        a.drawShoulderCap(shoulder);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.8, rMid: 7.8, rEnd: 5.0, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 4.8, rMid: 4.8, rEnd: 3.4);
        if (equipment == 'dumbbell') {
          a.drawHexDumbbell(hand, 0.3);
        } else if (equipment == 'barbell') {
          a.drawOlympicPlate(hand, 11.0);
        }

      case ExerciseMotionPattern.overheadPress:
        final hip = Offset(w * 0.50, floorY - 52);
        final shoulder = Offset(w * 0.50, floorY - 94);
        final head = Offset(w * 0.50, floorY - 110);

        if (equipment == 'smith') {
          a.drawSteelBeam(Offset(w * 0.46, h * 0.08), Offset(w * 0.46, floorY - 2), width: 4.5);
        }
        a.drawMuscleLimb(hip, Offset(w * 0.54, floorY - 4), rStart: 8.6, rMid: 7.4, rEnd: 4.2, backLimb: true);
        a.drawMuscleLimb(hip, Offset(w * 0.46, floorY - 4), rStart: 9.0, rMid: 7.8, rEnd: 4.2);
        a.drawSculptedTorso(hip: hip, shoulder: shoulder);
        a.drawSculptedHead(shoulder, head, radius: 9.0);

        final hand = _lerp(Offset(shoulder.dx - 8, shoulder.dy - 4), Offset(shoulder.dx - 2, shoulder.dy - 48), p);
        final elbow = _lerp(Offset(shoulder.dx - 12, shoulder.dy + 18), Offset(shoulder.dx - 4, shoulder.dy - 24), p);
        a.drawShoulderCap(shoulder, active: true);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.8, rMid: 7.4, rEnd: 5.0, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 4.8, rMid: 4.6, rEnd: 3.4);
        if (equipment == 'dumbbell') {
          a.drawHexDumbbell(hand, 0);
        } else {
          a.drawOlympicPlate(hand, 11.5);
        }

      case ExerciseMotionPattern.lateralRaise:
        final cx = w * 0.50;
        final hip = Offset(cx, floorY - 48);
        final shoulder = Offset(cx, floorY - 90);
        final head = Offset(cx, floorY - 106);

        if (equipment == 'cable') {
          a.drawCableStackTower(w * 0.14, h * 0.16, floorY, p * 18);
        }

        a.drawMuscleLimb(Offset(cx - 9, hip.dy), Offset(cx - 11, floorY - 4), rStart: 8.6, rMid: 7.4, rEnd: 4.4);
        a.drawMuscleLimb(Offset(cx + 9, hip.dy), Offset(cx + 11, floorY - 4), rStart: 8.6, rMid: 7.4, rEnd: 4.4);
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, frontView: true);
        a.drawSculptedHead(shoulder, head, radius: 9.0);

        final lSh = Offset(cx - 16, shoulder.dy);
        final rSh = Offset(cx + 16, shoulder.dy);
        final angle = p * 1.46;
        final lHand = Offset(lSh.dx - math.sin(angle) * 44, lSh.dy + math.cos(angle) * 44);
        final rHand = Offset(rSh.dx + math.sin(angle) * 44, rSh.dy + math.cos(angle) * 44);
        if (equipment == 'cable') {
          a.drawCableLine(Offset(w * 0.21, floorY - 12), rHand);
        }
        a.drawShoulderCap(lSh, active: true);
        a.drawShoulderCap(rSh, active: true);
        a.drawMuscleLimb(lSh, lHand, rStart: 6.4, rMid: 5.8, rEnd: 3.8, active: true);
        a.drawMuscleLimb(rSh, rHand, rStart: 6.4, rMid: 5.8, rEnd: 3.8, active: true);
        if (equipment != 'cable') {
          a.drawHexDumbbell(lHand, angle);
          a.drawHexDumbbell(rHand, -angle);
        }

      case ExerciseMotionPattern.hackSquatSled:
        // 45° ANGLED PLATE-LOADED HACK SQUAT SLED!
        a.drawSteelBeam(Offset(w * 0.16, floorY - 3), Offset(w * 0.86, floorY - 3), width: 5.5);
        // Twin angled chrome sled rails
        a.drawSteelBeam(Offset(w * 0.28, floorY - 6), Offset(w * 0.64, h * 0.10), width: 5.0);
        a.drawSteelBeam(Offset(w * 0.36, floorY - 6), Offset(w * 0.72, h * 0.10), width: 4.0);
        // Angled foot platform
        a.drawSteelBeam(Offset(w * 0.18, floorY - 26), Offset(w * 0.34, floorY - 4), width: 7.0);

        final foot = Offset(w * 0.27, floorY - 16);
        final hip = _lerp(Offset(w * 0.43, floorY - 38), Offset(w * 0.56, floorY - 66), p);
        final shoulder = Offset(hip.dx + 16, hip.dy - 40);
        final head = Offset(shoulder.dx + 4, shoulder.dy - 14);
        final knee = _lerp(Offset(w * 0.25, floorY - 48), Offset(w * 0.42, floorY - 42), p);

        // Sliding sled back pad & shoulder yoke loaded with plates
        a.drawLeatherPad(Offset(hip.dx + 6, hip.dy + 4), Offset(shoulder.dx + 6, shoulder.dy - 4), thickness: 10);
        a.drawOlympicPlate(Offset(hip.dx + 22, hip.dy - 8), 14.0);

        a.drawMuscleLimb(hip, knee, rStart: 10.2, rMid: 9.8, rEnd: 6.4, active: true);
        a.drawMuscleLimb(knee, foot, rStart: 6.2, rMid: 6.0, rEnd: 4.0);
        a.drawSculptedTorso(hip: hip, shoulder: shoulder);
        a.drawSculptedHead(shoulder, head, radius: 9.0);
        a.drawShoulderCap(shoulder);

      case ExerciseMotionPattern.squat:
        final foot = Offset(w * 0.50, floorY - 4);
        final knee = _lerp(Offset(w * 0.35, floorY - 34), Offset(w * 0.49, floorY - 38), p);
        final hip = _lerp(Offset(w * 0.63, floorY - 38), Offset(w * 0.52, floorY - 68), p);
        final shoulder = _lerp(Offset(w * 0.44, floorY - 76), Offset(w * 0.50, floorY - 110), p);
        final head = Offset(shoulder.dx - 4, shoulder.dy - 14);

        if (equipment == 'smith') {
          a.drawSteelBeam(Offset(w * 0.48, h * 0.08), Offset(w * 0.48, floorY - 2), width: 4.8);
        }

        a.drawMuscleLimb(hip, knee, rStart: 10.2, rMid: 9.8, rEnd: 6.4, active: true);
        a.drawMuscleLimb(knee, foot, rStart: 6.2, rMid: 6.0, rEnd: 4.0);
        a.drawFoot(foot, Offset(foot.dx - 11, floorY - 2));
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeGlutes: true);
        a.drawSculptedHead(shoulder, head, radius: 9.0);

        final barPos = Offset(shoulder.dx + 4, shoulder.dy - 4);
        a.drawShoulderCap(shoulder);
        a.drawMuscleLimb(shoulder, Offset(shoulder.dx + 12, shoulder.dy + 12), rStart: 6.2, rMid: 5.8, rEnd: 4.4);
        a.drawMuscleLimb(Offset(shoulder.dx + 12, shoulder.dy + 12), barPos, rStart: 4.4, rMid: 4.2, rEnd: 3.2);
        if (equipment == 'dumbbell') {
          a.drawHexDumbbell(Offset(shoulder.dx - 12, shoulder.dy + 14), 0.4);
        } else {
          a.drawOlympicPlate(barPos, 14.0);
        }

      case ExerciseMotionPattern.legPress:
        final seat = Offset(w * 0.30, floorY - 28);
        final shoulder = Offset(w * 0.19, floorY - 60);
        final head = Offset(shoulder.dx - 6, shoulder.dy - 14);
        a.drawSteelBeam(Offset(w * 0.14, floorY - 3), Offset(w * 0.88, floorY - 3), width: 5.5);
        a.drawLeatherPad(Offset(w * 0.15, floorY - 66), Offset(w * 0.33, floorY - 22), thickness: 10);
        a.drawSteelBeam(Offset(w * 0.32, floorY - 20), Offset(w * 0.86, floorY - 82), width: 5.0);

        final foot = _lerp(Offset(w * 0.56, floorY - 56), Offset(w * 0.78, floorY - 80), p);
        final knee = _lerp(Offset(w * 0.38, floorY - 64), Offset(w * 0.55, floorY - 54), p);
        a.drawSteelBeam(Offset(foot.dx - 10, foot.dy - 14), Offset(foot.dx + 10, foot.dy + 14), width: 6.5);
        a.drawOlympicPlate(Offset(foot.dx + 14, foot.dy - 6), 13.5);

        a.drawSculptedTorso(hip: seat, shoulder: shoulder, activeGlutes: true);
        a.drawSculptedHead(shoulder, head, radius: 9.0);
        a.drawMuscleLimb(seat, knee, rStart: 10.2, rMid: 9.8, rEnd: 6.4, active: true);
        a.drawMuscleLimb(knee, foot, rStart: 6.2, rMid: 6.0, rEnd: 4.0);

      case ExerciseMotionPattern.legExtension:
        a.drawCableStackTower(w * 0.18, h * 0.18, floorY, p * 22);
        final hip = Offset(w * 0.48, floorY - 38);
        final shoulder = Offset(w * 0.44, floorY - 82);
        final head = Offset(shoulder.dx - 2, shoulder.dy - 15);
        final knee = Offset(w * 0.65, floorY - 38);

        a.drawSteelBeam(Offset(w * 0.54, floorY - 30), Offset(w * 0.54, floorY - 2), width: 5.5);
        a.drawLeatherPad(Offset(w * 0.39, floorY - 84), Offset(w * 0.44, floorY - 30), thickness: 9.5);
        a.drawLeatherPad(Offset(w * 0.44, floorY - 30), Offset(w * 0.67, floorY - 30), thickness: 9.5);

        final dir = _lerp(const Offset(0, 1), const Offset(1, -0.08), p);
        final foot = Offset(knee.dx + dir.dx * 36, knee.dy + dir.dy * 36);
        a.drawSteelBeam(knee, foot, width: 4.2);
        canvas.drawCircle(foot, 7.0, Paint()..color = accent);

        a.drawSculptedTorso(hip: hip, shoulder: shoulder);
        a.drawSculptedHead(shoulder, head, radius: 9.0);
        a.drawMuscleLimb(hip, knee, rStart: 10.0, rMid: 9.8, rEnd: 6.2, active: true);
        a.drawMuscleLimb(knee, foot, rStart: 6.0, rMid: 5.8, rEnd: 4.0);

      case ExerciseMotionPattern.seatedLegCurl:
        // SEATED LEG CURL MACHINE (upright seat, thigh lap pad, shin roller swinging down!)
        a.drawCableStackTower(w * 0.18, h * 0.18, floorY, p * 22);
        final hip = Offset(w * 0.48, floorY - 40);
        final shoulder = Offset(w * 0.46, floorY - 84);
        final head = Offset(shoulder.dx, shoulder.dy - 15);
        final knee = Offset(w * 0.66, floorY - 40);

        a.drawSteelBeam(Offset(w * 0.54, floorY - 32), Offset(w * 0.54, floorY - 2), width: 5.5);
        a.drawLeatherPad(Offset(w * 0.41, floorY - 86), Offset(w * 0.44, floorY - 32), thickness: 9.5);
        a.drawLeatherPad(Offset(w * 0.44, floorY - 32), Offset(w * 0.67, floorY - 32), thickness: 9.5);
        // Lap lock pad above quads
        a.drawLeatherPad(Offset(w * 0.54, floorY - 50), Offset(w * 0.68, floorY - 50), thickness: 8.5);

        final foot = _lerp(Offset(w * 0.88, floorY - 42), Offset(w * 0.58, floorY - 12), p);
        a.drawSteelBeam(knee, foot, width: 4.2);
        canvas.drawCircle(foot, 7.0, Paint()..color = accent);

        a.drawSculptedTorso(hip: hip, shoulder: shoulder);
        a.drawSculptedHead(shoulder, head, radius: 9.0);
        a.drawMuscleLimb(hip, knee, rStart: 10.0, rMid: 9.6, rEnd: 6.2, active: true);
        a.drawMuscleLimb(knee, foot, rStart: 6.0, rMid: 5.8, rEnd: 4.0);

      case ExerciseMotionPattern.lyingLegCurl:
        a.drawCableStackTower(w * 0.16, h * 0.22, floorY, p * 22);
        final hip = Offset(w * 0.52, floorY - 38);
        final shoulder = Offset(w * 0.34, floorY - 46);
        final head = Offset(w * 0.23, floorY - 52);
        final knee = Offset(w * 0.72, floorY - 38);

        a.drawSteelBeam(Offset(w * 0.52, floorY - 30), Offset(w * 0.52, floorY - 2), width: 5.5);
        a.drawLeatherPad(Offset(w * 0.28, floorY - 36), Offset(w * 0.52, floorY - 30), thickness: 9.5);
        a.drawLeatherPad(Offset(w * 0.52, floorY - 30), Offset(w * 0.74, floorY - 32), thickness: 9.5);

        final foot = _lerp(Offset(w * 0.90, floorY - 38), Offset(w * 0.60, floorY - 70), p);
        a.drawSteelBeam(knee, foot, width: 4.2);
        canvas.drawCircle(foot, 7.0, Paint()..color = accent);

        a.drawSculptedTorso(hip: hip, shoulder: shoulder);
        a.drawSculptedHead(shoulder, head, radius: 8.8);
        a.drawMuscleLimb(hip, knee, rStart: 10.0, rMid: 9.6, rEnd: 6.2, active: true);
        a.drawMuscleLimb(knee, foot, rStart: 6.0, rMid: 5.8, rEnd: 4.0);

      case ExerciseMotionPattern.deadliftRdl:
        final foot = Offset(w * 0.48, floorY - 4);
        final knee = _lerp(Offset(w * 0.46, floorY - 36), Offset(w * 0.48, floorY - 38), p);
        final hip = _lerp(Offset(w * 0.65, floorY - 64), Offset(w * 0.50, floorY - 68), p);
        final shoulder = _lerp(Offset(w * 0.34, floorY - 72), Offset(w * 0.49, floorY - 108), p);
        final head = _lerp(Offset(w * 0.21, floorY - 74), Offset(w * 0.49, floorY - 122), p);
        final hand = Offset(shoulder.dx + 4, shoulder.dy + 44);

        a.drawMuscleLimb(hip, knee, rStart: 10.0, rMid: 9.4, rEnd: 6.2, active: true);
        a.drawMuscleLimb(knee, foot, rStart: 6.0, rMid: 6.0, rEnd: 4.0);
        a.drawFoot(foot, Offset(foot.dx - 11, floorY - 2));
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeGlutes: true, activeBack: true);
        a.drawSculptedHead(shoulder, head, radius: 9.0);
        a.drawShoulderCap(shoulder);
        a.drawMuscleLimb(shoulder, hand, rStart: 6.4, rMid: 5.6, rEnd: 3.6);
        if (equipment == 'dumbbell') {
          a.drawHexDumbbell(hand, 0);
        } else {
          a.drawOlympicPlate(hand, 14.0);
        }

      case ExerciseMotionPattern.hipThrust:
        final benchTop = Offset(w * 0.28, floorY - 36);
        a.drawSteelBeam(Offset(w * 0.16, floorY - 34), Offset(w * 0.16, floorY - 2), width: 6.0);
        a.drawLeatherPad(Offset(w * 0.14, floorY - 36), Offset(w * 0.30, floorY - 36), thickness: 12);

        final shoulder = Offset(benchTop.dx + 8, benchTop.dy - 2);
        final head = Offset(shoulder.dx - 14, shoulder.dy - 10);
        final foot = Offset(w * 0.76, floorY - 4);
        final knee = _lerp(Offset(w * 0.72, floorY - 36), Offset(w * 0.74, floorY - 40), p);
        final hip = _lerp(Offset(w * 0.52, floorY - 14), Offset(w * 0.54, floorY - 40), p);

        a.drawMuscleLimb(hip, knee, rStart: 10.0, rMid: 9.4, rEnd: 6.2, active: true);
        a.drawMuscleLimb(knee, foot, rStart: 6.0, rMid: 5.8, rEnd: 4.0);
        a.drawFoot(foot, Offset(foot.dx + 10, floorY - 2));
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeGlutes: true);
        a.drawSculptedHead(shoulder, head, radius: 9.0);
        a.drawOlympicPlate(Offset(hip.dx, hip.dy - 8), 13.5);

      case ExerciseMotionPattern.pullUp:
        final barY = h * 0.15;
        a.drawSteelBeam(Offset(w * 0.22, barY), Offset(w * 0.22, floorY - 2), width: 5.5);
        a.drawSteelBeam(Offset(w * 0.78, barY), Offset(w * 0.78, floorY - 2), width: 5.5);
        a.drawSteelBeam(Offset(w * 0.18, barY), Offset(w * 0.82, barY), width: 5.5);

        final rise = p * 34;
        final cx = w * 0.50;
        final shoulderY = h * 0.44 - rise;
        final hipY = shoulderY + 36;
        final head = Offset(cx, shoulderY - 13);

        a.drawMuscleLimb(Offset(cx - 8, hipY), Offset(cx - 10, hipY + 34), rStart: 8.0, rMid: 6.8, rEnd: 4.2);
        a.drawMuscleLimb(Offset(cx + 8, hipY), Offset(cx + 10, hipY + 34), rStart: 8.0, rMid: 6.8, rEnd: 4.2);
        a.drawSculptedTorso(
          hip: Offset(cx, hipY),
          shoulder: Offset(cx, shoulderY),
          frontView: true,
          activeBack: true,
        );
        a.drawSculptedHead(Offset(cx, shoulderY), head, radius: 8.8);

        final lHand = Offset(cx - 24, barY);
        final rHand = Offset(cx + 24, barY);
        final lElbow = _lerp(Offset(cx - 20, (shoulderY + barY) * 0.5), Offset(cx - 32, shoulderY + 14), p);
        final rElbow = _lerp(Offset(cx + 20, (shoulderY + barY) * 0.5), Offset(cx + 32, shoulderY + 14), p);
        a.drawShoulderCap(Offset(cx - 15, shoulderY), active: true);
        a.drawShoulderCap(Offset(cx + 15, shoulderY), active: true);
        a.drawMuscleLimb(Offset(cx - 15, shoulderY), lElbow, rStart: 6.2, rMid: 6.8, rEnd: 4.8, active: true);
        a.drawMuscleLimb(lElbow, lHand, rStart: 4.6, rMid: 4.4, rEnd: 3.2);
        a.drawMuscleLimb(Offset(cx + 15, shoulderY), rElbow, rStart: 6.2, rMid: 6.8, rEnd: 4.8, active: true);
        a.drawMuscleLimb(rElbow, rHand, rStart: 4.6, rMid: 4.4, rEnd: 3.2);

      case ExerciseMotionPattern.dip:
        final barY = floorY - 56;
        a.drawSteelBeam(Offset(w * 0.34, floorY - 2), Offset(w * 0.34, barY), width: 5.5);
        a.drawSteelBeam(Offset(w * 0.34, barY), Offset(w * 0.68, barY), width: 5.5);
        final lift = p * 26;
        final shoulder = Offset(w * 0.52, barY - 10 - lift);
        final hip = Offset(w * 0.48, shoulder.dy + 34);
        final head = Offset(shoulder.dx + 4, shoulder.dy - 14);
        final hand = Offset(w * 0.52, barY);
        final elbow = Offset(w * 0.40, barY - 18 - lift * 0.2);

        a.drawMuscleLimb(hip, Offset(hip.dx - 4, hip.dy + 28), rStart: 8.6, rMid: 7.4, rEnd: 4.4);
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeChest: true);
        a.drawSculptedHead(shoulder, head, radius: 8.8);
        a.drawShoulderCap(shoulder, active: true);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.6, rMid: 7.2, rEnd: 5.0, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 4.8, rMid: 4.6, rEnd: 3.4);

      case ExerciseMotionPattern.pushUp:
        final foot = Offset(w * 0.22, floorY - 4);
        final hand = Offset(w * 0.72, floorY - 4);
        final lift = p * 26;
        final shoulder = Offset(w * 0.68, floorY - 16 - lift);
        final hip = Offset(w * 0.46, floorY - 12 - lift * 0.55);
        final head = Offset(shoulder.dx + 14, shoulder.dy - 4);
        final elbow = Offset(w * 0.64, floorY - 12 - lift * 0.4);

        a.drawMuscleLimb(hip, foot, rStart: 8.6, rMid: 7.4, rEnd: 4.0);
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeChest: true, activeCore: true);
        a.drawSculptedHead(shoulder, head, radius: 8.6);
        a.drawShoulderCap(shoulder, active: true);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.4, rMid: 6.8, rEnd: 4.8, active: true);
        a.drawMuscleLimb(elbow, hand, rStart: 4.6, rMid: 4.4, rEnd: 3.4);

      case ExerciseMotionPattern.lunge:
        final drop = (1 - p) * 26;
        final frontFoot = Offset(w * 0.38, floorY - 4);
        final backFoot = Offset(w * 0.72, floorY - 4);
        final hip = Offset(w * 0.54, floorY - 64 + drop);
        final shoulder = Offset(w * 0.52, hip.dy - 40);
        final head = Offset(shoulder.dx - 2, shoulder.dy - 14);
        final frontKnee = Offset(w * 0.36, floorY - 34 + drop * 0.35);
        final backKnee = Offset(w * 0.62, floorY - 30 + drop * 0.88);

        a.drawMuscleLimb(hip, backKnee, rStart: 9.0, rMid: 8.4, rEnd: 5.8, backLimb: true);
        a.drawMuscleLimb(backKnee, backFoot, rStart: 5.6, rMid: 5.6, rEnd: 3.8, backLimb: true);
        a.drawMuscleLimb(hip, frontKnee, rStart: 9.8, rMid: 9.6, rEnd: 6.2, active: true);
        a.drawMuscleLimb(frontKnee, frontFoot, rStart: 6.0, rMid: 6.0, rEnd: 4.0);
        a.drawFoot(frontFoot, Offset(frontFoot.dx - 10, floorY - 2));
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeGlutes: true);
        a.drawSculptedHead(shoulder, head, radius: 9.0);
        final hand = Offset(shoulder.dx + 2, shoulder.dy + 34);
        a.drawShoulderCap(shoulder);
        a.drawMuscleLimb(shoulder, hand, rStart: 6.0, rMid: 5.4, rEnd: 3.6);
        a.drawHexDumbbell(hand, 0);

      case ExerciseMotionPattern.calfRaise:
        a.drawSteelBeam(Offset(w * 0.40, floorY - 6), Offset(w * 0.58, floorY - 6), width: 10);
        final lift = p * 18;
        final toe = Offset(w * 0.46, floorY - 12);
        final heel = Offset(w * 0.56, floorY - 4 - lift);
        final ankle = Offset(w * 0.50, floorY - 16 - lift * 0.8);
        final knee = Offset(w * 0.50, floorY - 42 - lift * 0.8);
        final hip = Offset(w * 0.50, floorY - 68 - lift * 0.8);
        final shoulder = Offset(w * 0.50, floorY - 108 - lift * 0.8);
        final head = Offset(w * 0.50, shoulder.dy - 14);

        a.drawFoot(heel, toe);
        a.drawMuscleLimb(knee, ankle, rStart: 6.4, rMid: 7.4, rEnd: 4.0, active: true);
        a.drawMuscleLimb(hip, knee, rStart: 9.4, rMid: 8.8, rEnd: 6.2);
        a.drawSculptedTorso(hip: hip, shoulder: shoulder);
        a.drawSculptedHead(shoulder, head, radius: 9.0);
        a.drawOlympicPlate(Offset(shoulder.dx + 4, shoulder.dy - 2), 11.5);

      case ExerciseMotionPattern.coreCrunch:
        if (equipment == 'cable') {
          a.drawCableStackTower(w * 0.20, h * 0.14, floorY, p * 22);
          final knee = Offset(w * 0.58, floorY - 4);
          final hip = Offset(w * 0.64, floorY - 36);
          final shoulder = _lerp(Offset(w * 0.54, floorY - 78), Offset(w * 0.44, floorY - 38), p);
          final head = Offset(shoulder.dx - 10, shoulder.dy - 8);
          a.drawMuscleLimb(Offset(w * 0.74, floorY - 4), knee, rStart: 5.2, rMid: 5.6, rEnd: 5.8);
          a.drawMuscleLimb(knee, hip, rStart: 6.2, rMid: 8.6, rEnd: 9.2);
          a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeCore: true);
          a.drawSculptedHead(shoulder, head, radius: 8.8);
          a.drawCableLine(Offset(w * 0.28, h * 0.16), Offset(shoulder.dx - 4, shoulder.dy - 6));
        } else {
          final hip = Offset(w * 0.54, floorY - 8);
          final knee = Offset(w * 0.72, floorY - 30);
          final foot = Offset(w * 0.82, floorY - 4);
          final shoulder = _lerp(Offset(w * 0.26, floorY - 12), Offset(w * 0.36, floorY - 42), p);
          final head = Offset(shoulder.dx - 12, shoulder.dy - 6);
          a.drawMuscleLimb(hip, knee, rStart: 9.0, rMid: 8.4, rEnd: 5.8);
          a.drawMuscleLimb(knee, foot, rStart: 5.8, rMid: 5.6, rEnd: 3.8);
          a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeCore: true);
          a.drawSculptedHead(shoulder, head, radius: 8.8);
        }

      case ExerciseMotionPattern.hangingLegRaise:
        final barY = h * 0.14;
        a.drawSteelBeam(Offset(w * 0.26, barY), Offset(w * 0.74, barY), width: 5.0);
        final shoulder = Offset(w * 0.50, barY + 34);
        final hip = Offset(w * 0.50, shoulder.dy + 34);
        final head = Offset(w * 0.50, shoulder.dy - 12);
        final foot = _lerp(Offset(w * 0.50, hip.dy + 40), Offset(w * 0.24, hip.dy - 8), p);
        a.drawMuscleLimb(Offset(w * 0.50, barY), shoulder, rStart: 4.0, rMid: 5.6, rEnd: 6.4);
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeCore: true);
        a.drawSculptedHead(shoulder, head, radius: 8.6);
        a.drawMuscleLimb(hip, foot, rStart: 9.0, rMid: 7.8, rEnd: 4.0);

      case ExerciseMotionPattern.plank:
        final pulse = math.sin(p * math.pi) * 2.5;
        final foot = Offset(w * 0.20, floorY - 4);
        final hip = Offset(w * 0.46, floorY - 26 - pulse);
        final shoulder = Offset(w * 0.70, floorY - 28 - pulse);
        final head = Offset(w * 0.82, floorY - 30 - pulse);
        final elbow = Offset(w * 0.70, floorY - 4);
        a.drawMuscleLimb(hip, foot, rStart: 8.8, rMid: 7.6, rEnd: 4.0);
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, activeCore: true);
        a.drawSculptedHead(shoulder, head, radius: 8.6);
        a.drawShoulderCap(shoulder);
        a.drawMuscleLimb(shoulder, elbow, rStart: 6.2, rMid: 6.4, rEnd: 4.8);
        a.drawMuscleLimb(elbow, Offset(w * 0.82, floorY - 4), rStart: 4.6, rMid: 4.2, rEnd: 3.2);

      case ExerciseMotionPattern.shrug:
        final cx = w * 0.50;
        final shrugLift = p * 10;
        final hip = Offset(cx, floorY - 48);
        final shoulder = Offset(cx, floorY - 90 - shrugLift);
        final head = Offset(cx, floorY - 106);
        a.drawMuscleLimb(Offset(cx - 9, hip.dy), Offset(cx - 11, floorY - 4), rStart: 8.6, rMid: 7.4, rEnd: 4.4);
        a.drawMuscleLimb(Offset(cx + 9, hip.dy), Offset(cx + 11, floorY - 4), rStart: 8.6, rMid: 7.4, rEnd: 4.4);
        a.drawSculptedTorso(hip: hip, shoulder: shoulder, frontView: true, activeTraps: true);
        a.drawSculptedHead(shoulder, head, radius: 9.0);
        final lHand = Offset(cx - 20, shoulder.dy + 42);
        final rHand = Offset(cx + 20, shoulder.dy + 42);
        a.drawShoulderCap(Offset(cx - 16, shoulder.dy), active: true);
        a.drawShoulderCap(Offset(cx + 16, shoulder.dy), active: true);
        a.drawMuscleLimb(Offset(cx - 16, shoulder.dy), lHand, rStart: 6.2, rMid: 5.6, rEnd: 3.6);
        a.drawMuscleLimb(Offset(cx + 16, shoulder.dy), rHand, rStart: 6.2, rMid: 5.6, rEnd: 3.6);
        a.drawHexDumbbell(lHand, 0);
        a.drawHexDumbbell(rHand, 0);
    }
  }

  @override
  bool shouldRepaint(covariant ExerciseDemoPainter oldDelegate) =>
      oldDelegate.p != p ||
      oldDelegate.pattern != pattern ||
      oldDelegate.equipment != equipment ||
      oldDelegate.isFemale != isFemale;
}
