import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';

enum UnoPose {
  idle,
  peek,
  dockedLeft,
  dockedTop,
  dockedBottom,
  dragging,
  dizzy,
  giggle,
  sleepy,
  thinking,
  happy,
  pointing,
}

enum UnoBubbleTail { bottomRight, bottomLeft, topCenter, bottomCenter }

/// Handcrafted 2D retro TV-head robot mascot ("Uno") styled in Zuno's exact
/// obsidian, ice-grey, and racing-red palette with organic multi-part motion:
/// irregular eye blinks, curious eye glances, springy dual antennas, head tilt,
/// waving/pointing/chin-tap articulated arms, edge-aware poses, drag physics,
/// dizzy spirals, giggle, sleepy Zzz, and squash-and-stretch hops.
final class UnoTvMascot extends StatefulWidget {
  const UnoTvMascot({
    super.key,
    this.pose = UnoPose.idle,
    this.size = 96,
    this.onTap,
    this.animate = true,
    this.dragTilt = Offset.zero,
    this.semanticLabel = 'Uno',
  });

  final UnoPose pose;
  final double size;
  final VoidCallback? onTap;
  final bool animate;
  final Offset dragTilt;
  final String semanticLabel;

  @override
  State<UnoTvMascot> createState() => _UnoTvMascotState();
}

final class _UnoTvMascotState extends State<UnoTvMascot>
    with TickerProviderStateMixin {
  late final AnimationController _cycleCtrl;
  late final AnimationController _tapCtrl;

  @override
  void initState() {
    super.initState();
    // 10-second choreographed loop so movements feel organic and varied
    // rather than short repetitive bobbing.
    _cycleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 10000),
    );
    _tapCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimation();
  }

  @override
  void didUpdateWidget(covariant UnoTvMascot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animate != widget.animate) {
      _syncAnimation();
    }
  }

  void _syncAnimation() {
    final reduce = ZunoMotion.reduceMotionOf(context);
    if (widget.animate && !reduce) {
      if (!_cycleCtrl.isAnimating) {
        _cycleCtrl.repeat();
      }
    } else {
      _cycleCtrl.stop();
      _cycleCtrl.value = 0.08;
    }
  }

  void _handleTap() {
    if (!ZunoMotion.reduceMotionOf(context)) {
      HapticFeedback.lightImpact();
      _tapCtrl
        ..reset()
        ..forward();
    }
    widget.onTap?.call();
  }

  @override
  void dispose() {
    _cycleCtrl.dispose();
    _tapCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final painted = AnimatedBuilder(
      animation: Listenable.merge(<Listenable>[_cycleCtrl, _tapCtrl]),
      builder: (context, _) {
        return CustomPaint(
          size: Size(widget.size, widget.size),
          painter: _UnoTvPainter(
            t: _cycleCtrl.value,
            tapT: _tapCtrl.value,
            pose: widget.pose,
            dragTilt: widget.dragTilt,
            isDark: colors.isDark,
            accent: colors.accent,
          ),
        );
      },
    );

    return Semantics(
      label: widget.semanticLabel,
      button: widget.onTap != null,
      child: widget.onTap == null
          ? painted
          : GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: _handleTap,
              child: painted,
            ),
    );
  }
}

/// Crisp 2D chat speech bubble anchored around Uno's TV head with a
/// small pointed tail aimed directly at Uno from any edge.
final class UnoSpeechBubble extends StatelessWidget {
  const UnoSpeechBubble({
    super.key,
    required this.text,
    this.onTap,
    this.tailOnBottomRight = true,
    this.tailDirection,
  });

  final String text;
  final VoidCallback? onTap;
  final bool tailOnBottomRight;
  final UnoBubbleTail? tailDirection;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final fill = colors.isDark ? ZunoPalette.iceGrey : ZunoPalette.obsidian;
    final fg = colors.isDark ? ZunoPalette.obsidian : ZunoPalette.pureWhite;
    final effectiveTail =
        tailDirection ??
        (tailOnBottomRight
            ? UnoBubbleTail.bottomRight
            : UnoBubbleTail.bottomLeft);
    final borderColor = colors.accent.withValues(alpha: 0.85);

    final box = Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor, width: 1.4),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.24),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Text(
        text,
        style: ZunoTextStyles.bodyMedium(
          fg,
        ).copyWith(fontSize: 11.5, fontWeight: FontWeight.w700, height: 1.15),
      ),
    );

    final tailWidget = CustomPaint(
      size: const Size(12, 7),
      painter: _BubbleTailPainter(
        fill: fill,
        border: borderColor,
        direction: effectiveTail,
      ),
    );

    final Widget bubble;
    if (effectiveTail == UnoBubbleTail.topCenter) {
      bubble = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[tailWidget, box],
      );
    } else if (effectiveTail == UnoBubbleTail.bottomCenter) {
      bubble = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[box, tailWidget],
      );
    } else {
      final isRight = effectiveTail == UnoBubbleTail.bottomRight;
      bubble = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: isRight
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: <Widget>[
          box,
          Padding(
            padding: EdgeInsets.only(
              right: isRight ? 12 : 0,
              left: isRight ? 0 : 14,
            ),
            child: tailWidget,
          ),
        ],
      );
    }

    if (onTap == null) return bubble;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: bubble,
    );
  }
}

final class _BubbleTailPainter extends CustomPainter {
  const _BubbleTailPainter({
    required this.fill,
    required this.border,
    required this.direction,
  });

  final Color fill;
  final Color border;
  final UnoBubbleTail direction;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    final edge = Path();
    switch (direction) {
      case UnoBubbleTail.bottomRight:
        path
          ..moveTo(0, 0)
          ..lineTo(size.width, size.height)
          ..lineTo(size.width * 0.72, 0)
          ..close();
        edge
          ..moveTo(0, 0)
          ..lineTo(size.width, size.height)
          ..lineTo(size.width * 0.72, 0);
      case UnoBubbleTail.bottomLeft:
        path
          ..moveTo(size.width, 0)
          ..lineTo(0, size.height)
          ..lineTo(size.width * 0.28, 0)
          ..close();
        edge
          ..moveTo(size.width, 0)
          ..lineTo(0, size.height)
          ..lineTo(size.width * 0.28, 0);
      case UnoBubbleTail.bottomCenter:
        path
          ..moveTo(size.width * 0.12, 0)
          ..lineTo(size.width * 0.5, size.height)
          ..lineTo(size.width * 0.88, 0)
          ..close();
        edge
          ..moveTo(size.width * 0.12, 0)
          ..lineTo(size.width * 0.5, size.height)
          ..lineTo(size.width * 0.88, 0);
      case UnoBubbleTail.topCenter:
        path
          ..moveTo(size.width * 0.12, size.height)
          ..lineTo(size.width * 0.5, 0)
          ..lineTo(size.width * 0.88, size.height)
          ..close();
        edge
          ..moveTo(size.width * 0.12, size.height)
          ..lineTo(size.width * 0.5, 0)
          ..lineTo(size.width * 0.88, size.height);
    }
    canvas.drawPath(path, Paint()..color = fill);
    canvas.drawPath(
      edge,
      Paint()
        ..color = border
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant _BubbleTailPainter oldDelegate) =>
      oldDelegate.fill != fill ||
      oldDelegate.border != border ||
      oldDelegate.direction != direction;
}

final class _UnoTvPainter extends CustomPainter {
  const _UnoTvPainter({
    required this.t,
    required this.tapT,
    required this.pose,
    required this.dragTilt,
    required this.isDark,
    required this.accent,
  });

  final double t; // 0..1 over 10 seconds
  final double tapT; // 0..1 quick tap reaction
  final UnoPose pose;
  final Offset dragTilt;
  final bool isDark;
  final Color accent;

  /// Smooth bump window returning 0..1 inside [start, end].
  double _window(double start, double end) {
    if (t < start || t > end) return 0.0;
    final u = (t - start) / (end - start);
    return math.sin(u * math.pi);
  }

  /// Natural double-blink & single-blink timings across the 10s cycle.
  double _blinkAmount() {
    if (pose == UnoPose.happy ||
        pose == UnoPose.giggle ||
        pose == UnoPose.dizzy ||
        pose == UnoPose.dragging ||
        pose == UnoPose.sleepy) {
      return 0.0;
    }
    final b1 = _window(0.14, 0.165);
    final b2 = _window(0.49, 0.515);
    final b3 = _window(0.525, 0.548); // cute quick double-blink!
    final b4 = _window(0.83, 0.855);
    return math.max(math.max(b1, b2), math.max(b3, b4));
  }

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final rad = t * 2 * math.pi;

    // Mirror horizontally when docked on left edge; flip upside-down when hanging from top!
    final mirrorX = pose == UnoPose.dockedLeft;
    final hangUpsideDown = pose == UnoPose.dockedTop;
    final isSideDocked =
        pose == UnoPose.peek || pose == UnoPose.dockedLeft;

    canvas.save();
    if (mirrorX) {
      canvas.translate(s, 0);
      canvas.scale(-1, 1);
    } else if (hangUpsideDown) {
      canvas.translate(s * 0.5, s * 0.5);
      canvas.rotate(math.pi + math.sin(rad * 3) * 0.08);
      canvas.translate(-s * 0.5, -s * 0.5);
    }

    // Zuno matte 2D palette (editorial cel-shaded, zero glossy AI gradients)
    const ink = Color(0xFF14161D);
    const bodyMain = Color(0xFFE7EDF3); // warm ice-grey TV shell
    const bodyShade = Color(0xFFC5CFD9); // cel-shaded bevel underside
    const bodyHighlight = Color(0xFFF6F9FC);
    const screenBg = Color(0xFF141821); // deep obsidian CRT glass
    const screenGlint = Color(0xFF242B3A);
    const limbMain = Color(0xFF8C98A8); // matte steel arms/legs
    const limbShade = Color(0xFF6B7686);
    const eyeGlow = Color(0xFFF5F8FC);
    final red = accent;
    final redDark = ZunoPalette.racingRedPressed;

    final inkStroke = Paint()
      ..color = ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = (s * 0.026).clamp(1.4, 3.0)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // --- Organic Choreographed Motion Variables ---
    final tapPop = tapT > 0 ? math.sin(tapT * math.pi) : 0.0;
    var hop = 0.0;
    var headTilt = 0.0;
    var leanX = 0.0;
    var eyeLookX = 0.0;
    var eyeLookY = 0.0;
    var leftArmWave = 0.0;
    var rightArmRaise = 0.0;
    var antennaSway = 0.0;
    var extraSquashX = 1.0;
    var extraStretchY = 1.0;

    switch (pose) {
      case UnoPose.peek:
      case UnoPose.dockedLeft:
        final peekOut = _window(0.08, 0.42) * 0.8 + _window(0.62, 0.90);
        leanX = -s * 0.06 * peekOut - tapPop * s * 0.05;
        headTilt = -0.10 - 0.09 * peekOut + math.sin(rad * 2) * 0.03;
        leftArmWave = _window(0.14, 0.38) + _window(0.68, 0.88) + tapPop;
        eyeLookX = -0.35 - 0.25 * _window(0.12, 0.44);
        eyeLookY = math.sin(rad * 3) * 0.12;
        antennaSway = math.sin(rad * 5) * 0.10 + peekOut * 0.16;
      case UnoPose.dockedTop:
        // Hanging playfully from top bezel waving both hands
        hop = math.sin(rad * 4) * s * 0.025;
        headTilt = math.sin(rad * 3) * 0.06;
        leftArmWave = 0.75 + 0.25 * math.sin(rad * 6).abs();
        rightArmRaise = 0.6;
        eyeLookY = -0.15;
        antennaSway = math.sin(rad * 5) * 0.18;
      case UnoPose.dockedBottom:
        // Perched happily along bottom bar bouncing & kicking sneakers!
        final sitBounce = _window(0.15, 0.32) + _window(0.60, 0.78);
        hop = sitBounce * s * 0.055 + tapPop * s * 0.07;
        headTilt = math.sin(rad * 3) * 0.06;
        leftArmWave = _window(0.20, 0.42) + tapPop;
        eyeLookY = -0.22;
        eyeLookX = math.sin(rad * 2) * 0.35;
        antennaSway = math.sin(rad * 4) * 0.10 + sitBounce * 0.16;
      case UnoPose.dragging:
        // Excited "Wooo!" mid-air carry — leans & stretches into drag velocity!
        final dxClamp = dragTilt.dx.clamp(-1.0, 1.0);
        final dyClamp = dragTilt.dy.clamp(-1.0, 1.0);
        headTilt = (dxClamp * 0.34) + math.sin(rad * 18) * 0.06;
        extraStretchY = 1.08 + dyClamp.abs() * 0.10;
        extraSquashX = 0.93;
        leftArmWave = 1.0;
        rightArmRaise = 1.0;
        eyeLookX = dxClamp * 0.45;
        eyeLookY = dyClamp * 0.35;
        antennaSway = -dxClamp * 0.42 + math.sin(rad * 16) * 0.14;
      case UnoPose.dizzy:
        // Wobbly swaying after being shaken/tossed too much!
        leanX = math.sin(rad * 10) * s * 0.065;
        headTilt = math.sin(rad * 10 - 0.6) * 0.24;
        leftArmWave = 0.45;
        rightArmRaise = 0.35;
        antennaSway = math.sin(rad * 12) * 0.34;
      case UnoPose.giggle:
        // Squished tickled laugh!
        final laughShake = math.sin(rad * 26);
        hop = laughShake.abs() * s * 0.04;
        headTilt = laughShake * 0.10;
        extraSquashX = 1.08;
        extraStretchY = 0.93;
        leftArmWave = 0.9;
        rightArmRaise = 0.9;
        antennaSway = laughShake * 0.22;
      case UnoPose.sleepy:
        // Slow dreamy sway with drooping head
        headTilt = 0.12 + math.sin(rad * 2) * 0.05;
        eyeLookY = 0.25;
        antennaSway = 0.18 + math.sin(rad * 2) * 0.04;
      case UnoPose.idle:
        final curious = _window(0.18, 0.38);
        final waveBeat = _window(0.55, 0.72);
        final miniHop = _window(0.86, 0.94);
        hop = miniHop * s * 0.075 + tapPop * s * 0.09;
        headTilt =
            curious * 0.11 -
            waveBeat * 0.06 +
            math.sin(rad * 2) * 0.025;
        eyeLookX =
            _window(0.18, 0.30) * 0.45 - _window(0.30, 0.42) * 0.40;
        eyeLookY = -curious * 0.15;
        leftArmWave = waveBeat + tapPop;
        antennaSway =
            math.sin(rad * 4 - 0.5) * 0.07 + miniHop * 0.22 + curious * 0.12;
      case UnoPose.thinking:
        headTilt = 0.08 + math.sin(rad * 3) * 0.04;
        eyeLookX = math.sin(rad * 4) * 0.45;
        eyeLookY = -0.32;
        rightArmRaise = 1.0;
        antennaSway = math.sin(rad * 6) * 0.12;
      case UnoPose.happy:
        final bounce = math.sin(rad * 8).abs();
        hop = bounce * s * 0.085 + tapPop * s * 0.06;
        headTilt = math.sin(rad * 4) * 0.08;
        leftArmWave = 1.0;
        rightArmRaise = 1.0;
        antennaSway = math.sin(rad * 8 - 0.6) * 0.20;
      case UnoPose.pointing:
        leanX = -s * 0.03 * math.sin(rad * 3);
        headTilt = -0.06 + math.sin(rad * 2) * 0.03;
        leftArmWave = 0.6 + 0.4 * math.sin(rad * 6).abs();
        eyeLookX = -0.30;
        antennaSway = math.sin(rad * 4) * 0.09;
    }

    // Squash & stretch tied to hop + drag/giggle physics
    final stretchY =
        (1.0 + (hop / s) * 0.42 - (tapPop > 0.85 ? 0.06 : 0.0)) *
        extraStretchY;
    final squashX = (1.0 / math.sqrt(stretchY)) * extraSquashX;
    final breathY = math.sin(rad * (pose == UnoPose.sleepy ? 2 : 4)) * s * 0.008;

    // Ground contact shadow (omitted in edge-peeks, top hang, and mid-air drag)
    if (!isSideDocked && !hangUpsideDown && pose != UnoPose.dragging) {
      final shadowScale = (1.0 - (hop / (s * 0.24))).clamp(0.65, 1.0);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(s * 0.5, s * 0.945),
          width: s * 0.46 * shadowScale,
          height: s * 0.065 * shadowScale,
        ),
        Paint()..color = Colors.black.withValues(alpha: isDark ? 0.38 : 0.14),
      );
    }

    canvas.save();
    final anchor = isSideDocked
        ? Offset(s * 0.92, s * 0.60)
        : Offset(s * 0.50, s * 0.92);
    canvas.translate(anchor.dx + leanX, anchor.dy - hop);
    canvas.scale(squashX, stretchY);
    canvas.translate(-anchor.dx, -anchor.dy);

    // --- 1. LEGS & CHUNKY GYM SNEAKERS ---
    if (!isSideDocked && !hangUpsideDown) {
      final leftFootLift = pose == UnoPose.happy
          ? math.max(0.0, math.sin(rad * 8)) * s * 0.03
          : pose == UnoPose.dragging
          ? (math.sin(rad * 22) * 0.5 + 0.5) * s * 0.055
          : pose == UnoPose.dockedBottom
          ? (math.sin(rad * 8) * 0.5 + 0.5) * s * 0.038
          : _window(0.72, 0.80) * s * 0.025;
      final rightFootLift = pose == UnoPose.happy
          ? math.max(0.0, -math.sin(rad * 8)) * s * 0.03
          : pose == UnoPose.dragging
          ? (-math.sin(rad * 22) * 0.5 + 0.5) * s * 0.055
          : pose == UnoPose.dockedBottom
          ? (-math.sin(rad * 8) * 0.5 + 0.5) * s * 0.038
          : 0.0;

      void drawLegAndShoe(double cx, double lift, bool flip) {
        final topY = s * 0.72;
        final footY = s * 0.85 - lift;
        // Leg tube
        final legRect = RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(cx, (topY + footY) * 0.5),
            width: s * 0.085,
            height: (footY - topY).abs() + s * 0.04,
          ),
          Radius.circular(s * 0.03),
        );
        canvas.drawRRect(legRect, Paint()..color = limbMain);
        canvas.drawRRect(legRect, inkStroke);

        // Red sock cuff
        final cuffRect = Rect.fromCenter(
          center: Offset(cx, footY - s * 0.015),
          width: s * 0.095,
          height: s * 0.04,
        );
        canvas.drawRect(cuffRect, Paint()..color = red);
        canvas.drawRect(cuffRect, inkStroke);

        // Chunky retro sneaker
        final shoeShift = flip ? s * 0.028 : -s * 0.028;
        final shoeRect = RRect.fromRectAndCorners(
          Rect.fromCenter(
            center: Offset(cx + shoeShift, footY + s * 0.04),
            width: s * 0.21,
            height: s * 0.105,
          ),
          topLeft: Radius.circular(s * 0.06),
          topRight: Radius.circular(s * 0.06),
          bottomLeft: Radius.circular(s * 0.025),
          bottomRight: Radius.circular(s * 0.025),
        );
        canvas.drawRRect(shoeRect, Paint()..color = red);
        // White sole stripe
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(
              shoeRect.left + s * 0.008,
              shoeRect.bottom - s * 0.026,
              shoeRect.width - s * 0.016,
              s * 0.022,
            ),
            Radius.circular(s * 0.01),
          ),
          Paint()..color = bodyMain,
        );
        canvas.drawRRect(shoeRect, inkStroke);
      }

      drawLegAndShoe(s * 0.38, leftFootLift, false);
      drawLegAndShoe(s * 0.62, rightFootLift, true);
    }

    // --- 2. LOWER WAIST / PELVIS COLLAR ---
    final waistRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(s * 0.50, s * 0.72 + breathY * 0.5),
        width: s * 0.38,
        height: s * 0.11,
      ),
      Radius.circular(s * 0.05),
    );
    canvas.drawRRect(waistRect, Paint()..color = bodyShade);
    canvas.drawRRect(waistRect, inkStroke);

    // --- 3. ROTATABLE UPPER TV HEAD + ARMS + ANTENNAS ---
    canvas.save();
    final neckPivot = Offset(s * 0.50, s * 0.68 + breathY);
    canvas.translate(neckPivot.dx, neckPivot.dy);
    canvas.rotate(headTilt);
    canvas.translate(-neckPivot.dx, -neckPivot.dy);

    // --- 3a. ARTICULATED ARMS (drawn from side ear-muffs) ---
    _drawArms(
      canvas: canvas,
      s: s,
      rad: rad,
      leftArmWave: leftArmWave,
      rightArmRaise: rightArmRaise,
      limbMain: limbMain,
      limbShade: limbShade,
      red: red,
      redDark: redDark,
      bodyMain: bodyMain,
      inkStroke: inkStroke,
    );

    // --- 3b. DUAL SPRING ANTENNAS ---
    void drawAntenna(double baseX, double dir, double extraBend) {
      final base = Offset(baseX, s * 0.22);
      final angle = dir * 0.42 + antennaSway + extraBend;
      final tip = Offset(
        base.dx + math.sin(angle) * s * 0.145,
        base.dy - math.cos(angle) * s * 0.145,
      );
      final ctrl = Offset(
        base.dx + math.sin(angle * 0.4) * s * 0.06,
        base.dy - s * 0.075,
      );

      // Antenna socket collar
      canvas.drawCircle(base, s * 0.028, Paint()..color = red);
      canvas.drawCircle(base, s * 0.028, inkStroke);

      // Flexible steel rod
      final rod = Path()
        ..moveTo(base.dx, base.dy)
        ..quadraticBezierTo(ctrl.dx, ctrl.dy, tip.dx, tip.dy);
      canvas.drawPath(
        rod,
        Paint()
          ..color = bodyMain
          ..style = PaintingStyle.stroke
          ..strokeWidth = s * 0.036
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawPath(
        rod,
        Paint()
          ..color = ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = s * 0.014
          ..strokeCap = StrokeCap.round,
      );

      // Glowing red ball tip
      if (pose == UnoPose.thinking) {
        canvas.drawCircle(
          tip,
          s * 0.055,
          Paint()..color = red.withValues(alpha: 0.25 + 0.18 * math.sin(rad * 8).abs()),
        );
      }
      canvas.drawCircle(tip, s * 0.036, Paint()..color = red);
      canvas.drawCircle(
        Offset(tip.dx - s * 0.01, tip.dy - s * 0.01),
        s * 0.011,
        Paint()..color = bodyHighlight.withValues(alpha: 0.75),
      );
      canvas.drawCircle(tip, s * 0.036, inkStroke);
    }

    drawAntenna(s * 0.34, -1, 0);
    drawAntenna(s * 0.66, 1, 0.04 * math.sin(rad * 5));

    // --- 3c. SIDE EAR-MUFF MOUNTS ---
    void drawEar(double x, bool isLeft) {
      final rect = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(x, s * 0.46),
          width: s * 0.09,
          height: s * 0.19,
        ),
        Radius.circular(s * 0.045),
      );
      canvas.drawRRect(rect, Paint()..color = red);
      canvas.drawRRect(rect, inkStroke);
      // Inner metallic cap
      final cap = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(x + (isLeft ? -s * 0.012 : s * 0.012), s * 0.46),
          width: s * 0.04,
          height: s * 0.11,
        ),
        Radius.circular(s * 0.02),
      );
      canvas.drawRRect(cap, Paint()..color = bodyMain);
      canvas.drawRRect(cap, inkStroke);
    }

    drawEar(s * 0.195, true);
    drawEar(s * 0.805, false);

    // --- 3d. CHUNKY RETRO TV HEAD CHASSIS ---
    final tvRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(s * 0.20, s * 0.21, s * 0.60, s * 0.49),
      Radius.circular(s * 0.11),
    );
    // Base shell
    canvas.drawRRect(tvRect, Paint()..color = bodyMain);
    // Clean 2D cel-shaded underside & right bevel
    canvas.save();
    canvas.clipRRect(tvRect);
    canvas.drawRect(
      Rect.fromLTWH(s * 0.20, s * 0.62, s * 0.60, s * 0.09),
      Paint()..color = bodyShade,
    );
    canvas.drawRect(
      Rect.fromLTWH(s * 0.74, s * 0.21, s * 0.07, s * 0.49),
      Paint()..color = bodyShade.withValues(alpha: 0.7),
    );
    // Crisp top-left rim highlight
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(s * 0.23, s * 0.225, s * 0.46, s * 0.028),
        Radius.circular(s * 0.015),
      ),
      Paint()..color = bodyHighlight,
    );
    canvas.restore();
    canvas.drawRRect(tvRect, inkStroke);

    // --- 3e. BEVELED OBSIDIAN CRT SCREEN ---
    final screenRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(s * 0.265, s * 0.265, s * 0.47, s * 0.32),
      Radius.circular(s * 0.065),
    );
    canvas.drawRRect(screenRect, Paint()..color = screenBg);

    // Subtle 2D flat glass glint stripe
    canvas.save();
    canvas.clipRRect(screenRect);
    final glint = Path()
      ..moveTo(s * 0.29, s * 0.26)
      ..lineTo(s * 0.40, s * 0.26)
      ..lineTo(s * 0.30, s * 0.43)
      ..lineTo(s * 0.26, s * 0.43)
      ..close();
    canvas.drawPath(glint, Paint()..color = screenGlint);

    // --- 3f. EXPRESSIVE EYES & FACE INSIDE CRT SCREEN ---
    final blink = _blinkAmount();
    final lookDx = eyeLookX * s * 0.055;
    final lookDy = eyeLookY * s * 0.035;
    final leftEyeCenter = Offset(s * 0.415 + lookDx, s * 0.425 + lookDy);
    final rightEyeCenter = Offset(s * 0.585 + lookDx, s * 0.425 + lookDy);

    if (pose == UnoPose.happy || pose == UnoPose.giggle) {
      // Joyful curved ^ ^ eyes + big smile + cute red pixel cheeks
      final arcPaint = Paint()
        ..color = eyeGlow
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.034
        ..strokeCap = StrokeCap.round;
      for (final c in <Offset>[leftEyeCenter, rightEyeCenter]) {
        canvas.drawArc(
          Rect.fromCenter(center: c, width: s * 0.095, height: s * 0.08),
          math.pi * 1.12,
          math.pi * 0.76,
          false,
          arcPaint,
        );
      }
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(s * 0.34, s * 0.49),
          width: s * 0.058,
          height: s * 0.032,
        ),
        Paint()..color = red.withValues(alpha: 0.62),
      );
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(s * 0.66, s * 0.49),
          width: s * 0.058,
          height: s * 0.032,
        ),
        Paint()..color = red.withValues(alpha: 0.62),
      );
      final smile = Path()
        ..moveTo(s * 0.44, s * 0.495)
        ..quadraticBezierTo(s * 0.50, s * 0.56, s * 0.56, s * 0.495);
      canvas.drawPath(
        smile,
        Paint()
          ..color = eyeGlow
          ..style = PaintingStyle.stroke
          ..strokeWidth = s * 0.026
          ..strokeCap = StrokeCap.round,
      );
    } else if (pose == UnoPose.dragging) {
      // Excited "Wooo!" big shiny O O eyes + open surprised happy mouth!
      for (final c in <Offset>[leftEyeCenter, rightEyeCenter]) {
        canvas.drawCircle(c, s * 0.056, Paint()..color = eyeGlow);
        canvas.drawCircle(
          Offset(c.dx - s * 0.014, c.dy - s * 0.014),
          s * 0.017,
          Paint()..color = screenBg,
        );
        canvas.drawCircle(
          Offset(c.dx + s * 0.014, c.dy - s * 0.018),
          s * 0.012,
          Paint()..color = red,
        );
      }
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(s * 0.50 + lookDx * 0.4, s * 0.525),
          width: s * 0.082,
          height: s * 0.068,
        ),
        Paint()..color = red,
      );
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(s * 0.50 + lookDx * 0.4, s * 0.525),
          width: s * 0.082,
          height: s * 0.068,
        ),
        Paint()
          ..color = eyeGlow
          ..style = PaintingStyle.stroke
          ..strokeWidth = s * 0.018,
      );
    } else if (pose == UnoPose.dizzy) {
      // Spinning spiral @ @ eyes + wavy woozy mouth!
      final spinAngle = rad * 14;
      final spiralPaint = Paint()
        ..color = eyeGlow
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.022
        ..strokeCap = StrokeCap.round;
      for (var ei = 0; ei < 2; ei++) {
        final center = ei == 0 ? leftEyeCenter : rightEyeCenter;
        final dir = ei == 0 ? 1.0 : -1.0;
        final spiral = Path();
        for (var i = 0; i <= 26; i++) {
          final frac = i / 26.0;
          final ang = spinAngle * dir + frac * math.pi * 4.5;
          final r = frac * s * 0.055;
          final px = center.dx + math.cos(ang) * r;
          final py = center.dy + math.sin(ang) * r;
          if (i == 0) {
            spiral.moveTo(px, py);
          } else {
            spiral.lineTo(px, py);
          }
        }
        canvas.drawPath(spiral, spiralPaint);
      }
      // Wavy woozy mouth
      final wavy = Path()..moveTo(s * 0.41, s * 0.525);
      for (var i = 1; i <= 6; i++) {
        final u = i / 6.0;
        final wy = s * 0.525 + math.sin(u * math.pi * 3 + rad * 12) * s * 0.016;
        wavy.lineTo(s * (0.41 + u * 0.18), wy);
      }
      canvas.drawPath(
        wavy,
        Paint()
          ..color = red
          ..style = PaintingStyle.stroke
          ..strokeWidth = s * 0.022
          ..strokeCap = StrokeCap.round,
      );
    } else if (pose == UnoPose.sleepy) {
      // Relaxed half-closed crescent sleepy eyes + tiny breathing "o" mouth
      final sleepyPaint = Paint()
        ..color = eyeGlow
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.028
        ..strokeCap = StrokeCap.round;
      for (final c in <Offset>[leftEyeCenter, rightEyeCenter]) {
        canvas.drawArc(
          Rect.fromCenter(center: c, width: s * 0.085, height: s * 0.055),
          0.12 * math.pi,
          0.76 * math.pi,
          false,
          sleepyPaint,
        );
      }
      final breathR = s * (0.018 + 0.007 * math.sin(rad * 2).abs());
      canvas.drawCircle(
        Offset(s * 0.50, s * 0.525),
        breathR,
        Paint()..color = eyeGlow.withValues(alpha: 0.75),
      );
    } else if (pose == UnoPose.thinking) {
      // Asymmetric curious eyes + animated loading dots along bottom of screen
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: leftEyeCenter,
            width: s * 0.062,
            height: s * 0.095,
          ),
          Radius.circular(s * 0.032),
        ),
        Paint()..color = eyeGlow,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(rightEyeCenter.dx, rightEyeCenter.dy + s * 0.01),
            width: s * 0.068,
            height: s * 0.06,
          ),
          Radius.circular(s * 0.03),
        ),
        Paint()..color = eyeGlow,
      );
      // 3 bouncing thinking dots
      for (var i = 0; i < 3; i++) {
        final bounce = math.sin(rad * 10 - i * 1.1).abs();
        canvas.drawCircle(
          Offset(s * (0.43 + i * 0.07), s * 0.535 - bounce * s * 0.022),
          s * 0.016,
          Paint()..color = red,
        );
      }
    } else {
      // Classic adorable tall pill eyes (from attached reference!) with smooth blink
      final eyeH = (s * 0.125 * (1.0 - blink * 0.88)).clamp(s * 0.016, s * 0.13);
      final eyeW = s * 0.056 + blink * s * 0.012;
      for (final c in <Offset>[leftEyeCenter, rightEyeCenter]) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: c, width: eyeW, height: eyeH),
            Radius.circular(eyeW * 0.5),
          ),
          Paint()..color = eyeGlow,
        );
      }
      // Subtle cute smile during wave/peek/tap
      if (leftArmWave > 0.1 ||
          isSideDocked ||
          pose == UnoPose.dockedTop ||
          pose == UnoPose.dockedBottom ||
          pose == UnoPose.pointing) {
        final mouth = Path()
          ..moveTo(s * 0.455 + lookDx * 0.5, s * 0.515)
          ..quadraticBezierTo(
            s * 0.50 + lookDx * 0.5,
            s * 0.545,
            s * 0.545 + lookDx * 0.5,
            s * 0.515,
          );
        canvas.drawPath(
          mouth,
          Paint()
            ..color = eyeGlow
            ..style = PaintingStyle.stroke
            ..strokeWidth = s * 0.022
            ..strokeCap = StrokeCap.round,
        );
      }
    }
    canvas.restore();
    canvas.drawRRect(screenRect, inkStroke);

    // --- 3g. BOTTOM CHIN DIAL, RED POWER BAR & SPEAKER SLOTS (from photo!) ---
    final dialBar = RRect.fromRectAndRadius(
      Rect.fromLTWH(s * 0.295, s * 0.625, s * 0.19, s * 0.032),
      Radius.circular(s * 0.016),
    );
    canvas.drawRRect(dialBar, Paint()..color = screenBg);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(s * 0.295, s * 0.625, s * 0.085, s * 0.032),
        Radius.circular(s * 0.016),
      ),
      Paint()..color = red,
    );
    // Tiny white knob
    canvas.drawCircle(
      Offset(s * 0.35, s * 0.641),
      s * 0.015,
      Paint()..color = bodyHighlight,
    );

    // Two crisp speaker grill lines on bottom right
    final grillPaint = Paint()
      ..color = ink.withValues(alpha: 0.72)
      ..strokeWidth = s * 0.015
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(s * 0.57, s * 0.632),
      Offset(s * 0.68, s * 0.632),
      grillPaint,
    );
    canvas.drawLine(
      Offset(s * 0.57, s * 0.654),
      Offset(s * 0.68, s * 0.654),
      grillPaint,
    );

    // --- 3h. EXTRA OVERLAY FX (dizzy orbiting stars / sleepy Zzz) ---
    if (pose == UnoPose.dizzy) {
      for (var i = 0; i < 3; i++) {
        final ang = rad * 10 + i * (2 * math.pi / 3);
        final sx = s * 0.50 + math.cos(ang) * s * 0.30;
        final sy = s * 0.13 + math.sin(ang) * s * 0.055;
        canvas.drawCircle(
          Offset(sx, sy),
          s * 0.026,
          Paint()..color = i.isEven ? red : ZunoPalette.iceGrey,
        );
        canvas.drawCircle(Offset(sx, sy), s * 0.026, inkStroke);
      }
    } else if (pose == UnoPose.sleepy) {
      final rise = (t * 2) % 1.0;
      final zPaint = Paint()
        ..color = red.withValues(alpha: (1.0 - rise) * 0.9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.02
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      final zx = s * (0.76 + rise * 0.08);
      final zy = s * (0.18 - rise * 0.12);
      final zPath = Path()
        ..moveTo(zx, zy)
        ..lineTo(zx + s * 0.06, zy)
        ..lineTo(zx, zy + s * 0.06)
        ..lineTo(zx + s * 0.06, zy + s * 0.06);
      canvas.drawPath(zPath, zPaint);
    }

    canvas.restore(); // end head tilt
    canvas.restore(); // end squash/stretch
    canvas.restore(); // end edge mirror/flip
  }

  void _drawArms({
    required Canvas canvas,
    required double s,
    required double rad,
    required double leftArmWave,
    required double rightArmRaise,
    required Color limbMain,
    required Color limbShade,
    required Color red,
    required Color redDark,
    required Color bodyMain,
    required Paint inkStroke,
  }) {
    final armWidth = s * 0.068;

    void drawArticulatedArm({
      required Offset shoulder,
      required Offset elbow,
      required Offset hand,
    }) {
      // Upper arm (matte steel blue-grey)
      final upper = Path()
        ..moveTo(shoulder.dx, shoulder.dy)
        ..lineTo(elbow.dx, elbow.dy);
      canvas.drawPath(
        upper,
        Paint()
          ..color = inkStroke.color
          ..style = PaintingStyle.stroke
          ..strokeWidth = armWidth + inkStroke.strokeWidth * 1.9
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawPath(
        upper,
        Paint()
          ..color = limbMain
          ..style = PaintingStyle.stroke
          ..strokeWidth = armWidth
          ..strokeCap = StrokeCap.round,
      );

      // Forearm (racing red athletic sleeve, matching photo's two-tone arms!)
      final lower = Path()
        ..moveTo(elbow.dx, elbow.dy)
        ..lineTo(hand.dx, hand.dy);
      canvas.drawPath(
        lower,
        Paint()
          ..color = inkStroke.color
          ..style = PaintingStyle.stroke
          ..strokeWidth = armWidth + inkStroke.strokeWidth * 1.9
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawPath(
        lower,
        Paint()
          ..color = red
          ..style = PaintingStyle.stroke
          ..strokeWidth = armWidth
          ..strokeCap = StrokeCap.round,
      );

      // Crisp white wrist/elbow stripe band
      canvas.drawCircle(elbow, armWidth * 0.54, Paint()..color = bodyMain);
      canvas.drawCircle(elbow, armWidth * 0.54, inkStroke);

      // Cute mitten/glove hand
      canvas.drawCircle(hand, s * 0.052, Paint()..color = red);
      canvas.drawCircle(
        Offset(hand.dx, hand.dy + s * 0.01),
        s * 0.028,
        Paint()..color = redDark.withValues(alpha: 0.45),
      );
      canvas.drawCircle(hand, s * 0.052, inkStroke);
    }

    // LEFT ARM (viewer's left — waves hello in peek/idle/happy/pointing!)
    final lShoulder = Offset(s * 0.17, s * 0.48);
    if (leftArmWave > 0.05) {
      final waveOsc = math.sin(rad * 14) * 0.28 * leftArmWave;
      final lElbow = Offset(
        s * 0.085,
        s * (0.48 - 0.10 * leftArmWave),
      );
      final lHand = Offset(
        lElbow.dx + math.sin(-0.45 + waveOsc) * s * 0.13,
        lElbow.dy - math.cos(-0.45 + waveOsc) * s * 0.14,
      );
      drawArticulatedArm(shoulder: lShoulder, elbow: lElbow, hand: lHand);
    } else {
      final sway = math.sin(rad * 2) * s * 0.015;
      drawArticulatedArm(
        shoulder: lShoulder,
        elbow: Offset(s * 0.10, s * 0.57 + sway),
        hand: Offset(s * 0.145, s * 0.67 + sway),
      );
    }

    // RIGHT ARM (viewer's right — grips screen edge when docked, chin-tap in thinking, cheer/flail!)
    final rShoulder = Offset(s * 0.83, s * 0.48);
    if (pose == UnoPose.peek || pose == UnoPose.dockedLeft) {
      drawArticulatedArm(
        shoulder: rShoulder,
        elbow: Offset(s * 0.89, s * 0.56),
        hand: Offset(s * 0.93, s * 0.52),
      );
    } else if (pose == UnoPose.thinking) {
      // Hand raised to chin thoughtfully
      final tapChin = math.sin(rad * 10) * s * 0.01;
      drawArticulatedArm(
        shoulder: rShoulder,
        elbow: Offset(s * 0.89, s * 0.60),
        hand: Offset(s * 0.68, s * 0.64 + tapChin),
      );
    } else if (rightArmRaise > 0.05) {
      // Cheering arm raised up!
      final cheerOsc = math.sin(rad * 14 + 1.0) * 0.22;
      final rElbow = Offset(s * 0.915, s * 0.39);
      final rHand = Offset(
        rElbow.dx + math.sin(0.42 + cheerOsc) * s * 0.13,
        rElbow.dy - math.cos(0.42 + cheerOsc) * s * 0.14,
      );
      drawArticulatedArm(shoulder: rShoulder, elbow: rElbow, hand: rHand);
    } else {
      final sway = math.sin(rad * 2 + 1.2) * s * 0.015;
      drawArticulatedArm(
        shoulder: rShoulder,
        elbow: Offset(s * 0.90, s * 0.57 + sway),
        hand: Offset(s * 0.855, s * 0.67 + sway),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _UnoTvPainter oldDelegate) {
    return oldDelegate.t != t ||
        oldDelegate.tapT != tapT ||
        oldDelegate.pose != pose ||
        oldDelegate.dragTilt != dragTilt ||
        oldDelegate.isDark != isDark ||
        oldDelegate.accent != accent;
  }
}
