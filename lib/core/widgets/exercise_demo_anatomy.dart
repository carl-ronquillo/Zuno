import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Volumetric 3D-shaded sculpted anatomy + realistic gym machine primitives
/// matching Zuno's matte-clay 3D Male/Female studio models (zero stickman lines!).
final class SculptedAnatomy3D {
  const SculptedAnatomy3D({
    required this.canvas,
    required this.isFemale,
    required this.isDark,
    required this.accent,
    required this.p,
  });

  final Canvas canvas;
  final bool isFemale;
  final bool isDark;
  final Color accent;
  final double p; // 0..1 contraction progress

  // Matte-clay studio 3D skin/sculpt tones matching assets/models/body_*.png
  static const Color _clayHighlight = Color(0xFFE7ECF2);
  static const Color _clayMid = Color(0xFFB3BCC8);
  static const Color _clayShadow = Color(0xFF5D6675);
  static const Color _backClayHi = Color(0xFFA0A9B6);
  static const Color _backClayLow = Color(0xFF474F5E);
  static const Color _outlineDark = Color(0xFF2B313D);

  // Realistic gym machine tones (gunmetal steel, leather pad, chrome shaft)
  Color get _steelLight => isDark ? const Color(0xFF9EA8B8) : const Color(0xFF7B8596);
  Color get _steelDark => isDark ? const Color(0xFF4B5362) : const Color(0xFF3E4552);
  Color get _padMain => isDark ? const Color(0xFF282E3B) : const Color(0xFF2D3340);
  Color get _padHighlight => isDark ? const Color(0xFF434C5E) : const Color(0xFF4C566A);

  /// Draws a volumetric, anatomically tapered 3D-shaded muscle segment (quad,
  /// hamstring, calf, upper arm, forearm) between [a] and [b] with studio light
  /// gradient and optional glowing Racing Red active muscle highlight.
  void drawMuscleLimb(
    Offset a,
    Offset b, {
    required double rStart,
    required double rMid,
    required double rEnd,
    bool active = false,
    bool backLimb = false,
    double bellyShift = 0.42,
  }) {
    final dx = b.dx - a.dx;
    final dy = b.dy - a.dy;
    final len = math.sqrt(dx * dx + dy * dy);
    if (len < 1.0) return;

    final scale = isFemale ? 0.87 : 1.0;
    final r0 = rStart * scale;
    final r1 = rMid * scale;
    final r2 = rEnd * scale;

    final ux = dx / len;
    final uy = dy / len;
    // Perpendicular unit normal
    final nx = -uy;
    final ny = ux;

    final pMid = Offset(a.dx + dx * bellyShift, a.dy + dy * bellyShift);
    final aLeft = Offset(a.dx + nx * r0, a.dy + ny * r0);
    final aRight = Offset(a.dx - nx * r0, a.dy - ny * r0);
    final mLeft = Offset(pMid.dx + nx * r1, pMid.dy + ny * r1);
    final mRight = Offset(pMid.dx - nx * r1, pMid.dy - ny * r1);
    final bLeft = Offset(b.dx + nx * r2, b.dy + ny * r2);
    final bRight = Offset(b.dx - nx * r2, b.dy - ny * r2);

    final path = Path()
      ..moveTo(aLeft.dx, aLeft.dy)
      ..quadraticBezierTo(mLeft.dx, mLeft.dy, bLeft.dx, bLeft.dy)
      ..arcToPoint(bRight, radius: Radius.circular(r2), clockwise: true)
      ..quadraticBezierTo(mRight.dx, mRight.dy, aRight.dx, aRight.dy)
      ..arcToPoint(aLeft, radius: Radius.circular(r0), clockwise: true)
      ..close();

    final bounds = path.getBounds().inflate(2);
    final hiColor = backLimb
        ? _backClayHi
        : (active ? Color.lerp(_clayHighlight, accent, 0.35 + 0.42 * p)! : _clayHighlight);
    final midColor = backLimb
        ? const Color(0xFF778191)
        : (active ? Color.lerp(_clayMid, accent, 0.52 + 0.38 * p)! : _clayMid);
    final shColor = backLimb
        ? _backClayLow
        : (active ? Color.lerp(_clayShadow, const Color(0xFF8C1423), 0.55 + 0.35 * p)! : _clayShadow);

    // 3D cylindrical studio lighting across limb width
    final gradStart = Offset(pMid.dx - nx * r1 - 2, pMid.dy - ny * r1 - 2);
    final gradEnd = Offset(pMid.dx + nx * r1 + 2, pMid.dy + ny * r1 + 2);
    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[hiColor, midColor, shColor],
          stops: const <double>[0.0, 0.52, 1.0],
        ).createShader(Rect.fromPoints(gradStart, gradEnd).expandToInclude(bounds)),
    );

    if (active && !backLimb) {
      canvas.drawCircle(
        pMid,
        r1 * 1.55,
        Paint()
          ..shader = RadialGradient(
            colors: <Color>[
              accent.withValues(alpha: 0.24 + 0.32 * p),
              accent.withValues(alpha: 0),
            ],
          ).createShader(Rect.fromCircle(center: pMid, radius: r1 * 1.55)),
      );
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = _outlineDark.withValues(alpha: backLimb ? 0.45 : 0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.05,
    );
  }

  /// Draws a sculpted 3D side-view or front-view anatomical torso with chest,
  /// upper back/lats, waist taper, and glutes/core highlight.
  void drawSculptedTorso({
    required Offset hip,
    required Offset shoulder,
    bool frontView = false,
    bool activeChest = false,
    bool activeBack = false,
    bool activeCore = false,
    bool activeGlutes = false,
    bool activeTraps = false,
  }) {
    final dx = shoulder.dx - hip.dx;
    final dy = shoulder.dy - hip.dy;
    final len = math.sqrt(dx * dx + dy * dy);
    if (len < 2) return;

    if (frontView) {
      final shoulderHalfW = isFemale ? 14.5 : 18.5;
      final waistHalfW = isFemale ? 9.5 : 12.0;
      final hipHalfW = isFemale ? 14.0 : 12.8;
      final cx = (hip.dx + shoulder.dx) * 0.5;
      final midY = hip.dy + dy * 0.44;
      final chestY = hip.dy + dy * 0.78;

      final path = Path()
        ..moveTo(cx - shoulderHalfW, shoulder.dy - 2)
        ..quadraticBezierTo(cx, shoulder.dy - 7, cx + shoulderHalfW, shoulder.dy - 2)
        ..quadraticBezierTo(cx + shoulderHalfW * 0.92, chestY, cx + waistHalfW, midY)
        ..quadraticBezierTo(cx + hipHalfW, hip.dy - 2, cx + hipHalfW * 0.85, hip.dy + 6)
        ..quadraticBezierTo(cx, hip.dy + 10, cx - hipHalfW * 0.85, hip.dy + 6)
        ..quadraticBezierTo(cx - hipHalfW, hip.dy - 2, cx - waistHalfW, midY)
        ..quadraticBezierTo(cx - shoulderHalfW * 0.92, chestY, cx - shoulderHalfW, shoulder.dy - 2)
        ..close();

      final bounds = path.getBounds();
      canvas.drawPath(
        path,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[_clayHighlight, _clayMid, _clayShadow],
            stops: <double>[0.0, 0.55, 1.0],
          ).createShader(bounds),
      );
      canvas.drawPath(
        path,
        Paint()
          ..color = _outlineDark.withValues(alpha: 0.7)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.15,
      );

      // Sculpted pecs & abs contour lines
      final pecY = shoulder.dy + (hip.dy - shoulder.dy) * 0.28;
      if (activeChest) {
        _drawMusclePatch(Offset(cx - 7.5, pecY), 8.5, 6.2);
        _drawMusclePatch(Offset(cx + 7.5, pecY), 8.5, 6.2);
      }
      if (activeTraps) {
        _drawMusclePatch(Offset(cx, shoulder.dy - 2), 14, 6);
      }
      if (activeBack) {
        _drawMusclePatch(Offset(cx - 10, pecY + 7), 6.5, 11);
        _drawMusclePatch(Offset(cx + 10, pecY + 7), 6.5, 11);
      }
      if (activeCore) {
        _drawMusclePatch(Offset(cx, midY + 1), 8.5, 11);
      }
      return;
    }

    // Side-profile 3D anatomical torso (ribcage, chest bulge, waist curve, glute mass)
    final ux = dx / len;
    final uy = dy / len;
    final nx = -uy;
    final ny = ux;
    final chestW = isFemale ? 9.5 : 11.5;
    final waistW = isFemale ? 6.6 : 8.2;
    final hipW = isFemale ? 10.2 : 9.4;

    final pWaist = Offset(hip.dx + dx * 0.42, hip.dy + dy * 0.42);
    final pChest = Offset(hip.dx + dx * 0.76, hip.dy + dy * 0.76);

    final path = Path()
      ..moveTo(hip.dx + nx * hipW, hip.dy + ny * hipW)
      ..quadraticBezierTo(
        pWaist.dx + nx * waistW,
        pWaist.dy + ny * waistW,
        pChest.dx + nx * chestW,
        pChest.dy + ny * chestW,
      )
      ..quadraticBezierTo(
        shoulder.dx + nx * (chestW * 0.8),
        shoulder.dy + ny * (chestW * 0.8),
        shoulder.dx,
        shoulder.dy,
      )
      ..quadraticBezierTo(
        shoulder.dx - nx * (chestW * 0.85),
        shoulder.dy - ny * (chestW * 0.85),
        pChest.dx - nx * (chestW * 0.95),
        pChest.dy - ny * (chestW * 0.95),
      )
      ..quadraticBezierTo(
        pWaist.dx - nx * (waistW * 0.9),
        pWaist.dy - ny * (waistW * 0.9),
        hip.dx - nx * hipW,
        hip.dy - ny * hipW,
      )
      ..arcToPoint(
        Offset(hip.dx + nx * hipW, hip.dy + ny * hipW),
        radius: Radius.circular(hipW),
        clockwise: false,
      )
      ..close();

    final bounds = path.getBounds();
    canvas.drawPath(
      path,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[_clayHighlight, _clayMid, _clayShadow],
          stops: <double>[0.0, 0.55, 1.0],
        ).createShader(bounds),
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = _outlineDark.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.15,
    );

    // Highlight active sculpted torso muscle group in glowing Racing Red
    if (activeChest) {
      _drawMusclePatch(Offset(pChest.dx + nx * 4, pChest.dy + ny * 4), 10, 7);
    }
    if (activeBack) {
      _drawMusclePatch(Offset(pChest.dx - nx * 3, pChest.dy - ny * 3), 12, 9);
    }
    if (activeCore) {
      _drawMusclePatch(pWaist, 9.5, 9.5);
    }
    if (activeGlutes) {
      _drawMusclePatch(hip, 11.5, 10.5);
    }
  }

  /// Draws a 3D-shaded sculpted head & anatomical neck.
  void drawSculptedHead(Offset shoulder, Offset headCenter, {double radius = 9.5}) {
    // Neck column
    drawMuscleLimb(
      shoulder,
      headCenter,
      rStart: 4.8,
      rMid: 4.2,
      rEnd: 4.0,
    );
    // 3D studio-lit cranium oval
    final rect = Rect.fromCenter(
      center: headCenter,
      width: radius * 1.92,
      height: radius * 2.12,
    );
    canvas.drawOval(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.35, -0.4),
          radius: 0.95,
          colors: const <Color>[_clayHighlight, _clayMid, _clayShadow],
          stops: const <double>[0.0, 0.58, 1.0],
        ).createShader(rect),
    );
    canvas.drawOval(
      rect,
      Paint()
        ..color = _outlineDark.withValues(alpha: 0.72)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    );
  }

  /// Draws a sculpted 3D deltoid shoulder cap.
  void drawShoulderCap(Offset shoulder, {bool active = false, bool backLimb = false}) {
    final r = isFemale ? 6.6 : 8.0;
    final rect = Rect.fromCircle(center: shoulder, radius: r);
    final hi = backLimb
        ? _backClayHi
        : (active ? Color.lerp(_clayHighlight, accent, 0.4 + 0.4 * p)! : _clayHighlight);
    final sh = backLimb
        ? _backClayLow
        : (active ? Color.lerp(_clayShadow, const Color(0xFF8C1423), 0.5 + 0.35 * p)! : _clayShadow);
    canvas.drawCircle(
      shoulder,
      r,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.35, -0.35),
          colors: <Color>[hi, sh],
        ).createShader(rect),
    );
    if (active && !backLimb) {
      _drawMusclePatch(shoulder, r * 1.35, r * 1.35);
    }
  }

  /// Draws a compact athletic foot/shoe planted cleanly on floor or footplate.
  void drawFoot(Offset ankle, Offset toe, {bool backLimb = false}) {
    drawMuscleLimb(
      ankle,
      toe,
      rStart: 4.0,
      rMid: 4.2,
      rEnd: 3.4,
      backLimb: backLimb,
    );
  }

  void _drawMusclePatch(Offset c, double rx, double ry) {
    final rect = Rect.fromCenter(center: c, width: rx * 2, height: ry * 2);
    canvas.drawOval(
      rect,
      Paint()
        ..shader = RadialGradient(
          colors: <Color>[
            accent.withValues(alpha: 0.55 + 0.38 * p),
            accent.withValues(alpha: 0.14 + 0.14 * p),
            accent.withValues(alpha: 0),
          ],
          stops: const <double>[0.0, 0.55, 1.0],
        ).createShader(rect),
    );
  }

  // ===========================================================================
  // REALISTIC 3D-SHADED GYM EQUIPMENT PRIMITIVES
  // ===========================================================================

  /// Draws a heavy brushed-steel structural machine tube between [a] and [b].
  void drawSteelBeam(Offset a, Offset b, {double width = 5.5}) {
    final bounds = Rect.fromPoints(a, b).inflate(width);
    canvas.drawLine(
      a,
      b,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.38)
        ..strokeWidth = width + 2.0
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      a,
      b,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[_steelLight, _steelDark],
        ).createShader(bounds)
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round,
    );
  }

  /// Draws a stitched leather gym pad (bench, chest pad, seat, backrest).
  void drawLeatherPad(Offset a, Offset b, {double thickness = 9.5}) {
    canvas.drawLine(
      a,
      b,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.45)
        ..strokeWidth = thickness + 2.2
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      a,
      b,
      Paint()
        ..color = _padMain
        ..strokeWidth = thickness
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(a.dx, a.dy - thickness * 0.24),
      Offset(b.dx, b.dy - thickness * 0.24),
      Paint()
        ..color = _padHighlight.withValues(alpha: 0.72)
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
  }

  /// Draws a realistic 3D Olympic bumper plate with recessed inner collar & red ring.
  void drawOlympicPlate(Offset center, double radius) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    // Outer rubber bevel
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.35, -0.35),
          colors: <Color>[
            const Color(0xFF424957),
            const Color(0xFF1A1E27),
          ],
        ).createShader(rect),
    );
    // Racing Red Olympic competition ring
    canvas.drawCircle(
      center,
      radius * 0.74,
      Paint()
        ..color = accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = (radius * 0.22).clamp(2.0, 4.0),
    );
    // Chrome center hub sleeve
    canvas.drawCircle(center, radius * 0.30, Paint()..color = _steelLight);
    canvas.drawCircle(center, radius * 0.14, Paint()..color = const Color(0xFF161922));
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );
  }

  /// Draws a realistic 3D hex dumbbell in hand.
  void drawHexDumbbell(Offset hand, double angle) {
    canvas.save();
    canvas.translate(hand.dx, hand.dy);
    canvas.rotate(angle);
    // Knurled chrome handle
    canvas.drawLine(
      const Offset(-11, 0),
      const Offset(11, 0),
      Paint()
        ..color = _steelLight
        ..strokeWidth = 3.2
        ..strokeCap = StrokeCap.round,
    );
    for (final x in const <double>[-15, 8]) {
      final r = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, -6.5, 7, 13),
        const Radius.circular(2.4),
      );
      canvas.drawRRect(
        r,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[Color(0xFF464E5D), Color(0xFF1D212B)],
          ).createShader(r.outerRect),
      );
      canvas.drawRect(
        Rect.fromLTWH(x + 2, -5, 3, 10),
        Paint()..color = accent.withValues(alpha: 0.85),
      );
    }
    canvas.restore();
  }

  /// Draws a realistic commercial cable weight-stack tower with individual steel
  /// weight bricks, twin chrome guide rods, red selector pin, and pulley wheel.
  void drawCableStackTower(double x, double topY, double floorY, double stackLift) {
    // Twin vertical chrome guide rods & shroud frame
    drawSteelBeam(Offset(x - 13, topY), Offset(x - 13, floorY), width: 3.4);
    drawSteelBeam(Offset(x + 13, topY), Offset(x + 13, floorY), width: 3.4);
    drawSteelBeam(Offset(x - 16, topY), Offset(x + 16, topY), width: 4.5);
    drawSteelBeam(Offset(x - 18, floorY), Offset(x + 18, floorY), width: 4.5);

    // Resting bottom bricks
    for (var i = 0; i < 3; i++) {
      final by = floorY - 8 - i * 6.5;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x - 10, by, 20, 5),
          const Radius.circular(1.2),
        ),
        Paint()..color = const Color(0xFF343B49),
      );
    }
    // Moving selected weight bricks rising with contraction
    final stackTop = floorY - 56 - stackLift;
    for (var i = 0; i < 4; i++) {
      final by = stackTop + i * 6.5;
      final isPinRow = i == 3;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x - 10.5, by, 21, 5.2),
          const Radius.circular(1.4),
        ),
        Paint()..color = isPinRow ? accent : const Color(0xFF535D70),
      );
    }
  }

  /// Draws a taut braided steel cable with pulley sheave wheel.
  void drawCableLine(Offset from, Offset to, {bool drawPulleyAtStart = true}) {
    if (drawPulleyAtStart) {
      canvas.drawCircle(from, 5.8, Paint()..color = const Color(0xFF232834));
      canvas.drawCircle(
        from,
        5.8,
        Paint()
          ..color = _steelLight
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6,
      );
      canvas.drawCircle(from, 2.0, Paint()..color = accent);
    }
    canvas.drawLine(
      from,
      to,
      Paint()
        ..color = accent.withValues(alpha: 0.9)
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
  }
}
