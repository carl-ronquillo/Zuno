import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_matrix_painter.dart';

/// All 7 Mascot Uno expressions specified in docs/spec/03-design.md.
enum UnoExpression { idle, blink, focus, happy, thinking, sleepy, sorry }

/// Mascot Uno: rounded-square LED dot-matrix face with two dot eyes, short
/// mouth line, and one Racing Red indicator dot on top.
final class UnoMascot extends StatefulWidget {
  const UnoMascot({
    super.key,
    this.expression = UnoExpression.idle,
    this.size = 56,
    this.autoBlink = true,
  });

  final UnoExpression expression;
  final double size;
  final bool autoBlink;

  @override
  State<UnoMascot> createState() => _UnoMascotState();
}

final class _UnoMascotState extends State<UnoMascot> {
  final math.Random _rng = math.Random();
  Timer? _blinkTimer;
  Timer? _thinkingTimer;
  bool _isBlinking = false;
  int _thinkStep = 0;

  @override
  void initState() {
    super.initState();
    _syncTimers();
  }

  @override
  void didUpdateWidget(covariant UnoMascot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.expression != widget.expression ||
        oldWidget.autoBlink != widget.autoBlink) {
      _syncTimers();
    }
  }

  void _syncTimers() {
    _blinkTimer?.cancel();
    _thinkingTimer?.cancel();
    _isBlinking = false;

    if (widget.expression == UnoExpression.thinking) {
      _thinkingTimer = Timer.periodic(const Duration(milliseconds: 350), (_) {
        if (mounted && !ZunoMotion.reduceMotionOf(context)) {
          setState(() => _thinkStep = (_thinkStep + 1) % 3);
        }
      });
    } else if (widget.autoBlink && widget.expression == UnoExpression.idle) {
      _scheduleNextBlink();
    }
  }

  void _scheduleNextBlink() {
    final delayMs = 4000 + _rng.nextInt(3000); // 4 to 7 seconds per spec
    _blinkTimer = Timer(Duration(milliseconds: delayMs), () {
      if (!mounted) return;
      if (ZunoMotion.reduceMotionOf(context)) return;
      setState(() => _isBlinking = true);
      Timer(const Duration(milliseconds: 140), () {
        if (!mounted) return;
        setState(() => _isBlinking = false);
        _scheduleNextBlink();
      });
    });
  }

  @override
  void dispose() {
    _blinkTimer?.cancel();
    _thinkingTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final activeExpr = _isBlinking ? UnoExpression.blink : widget.expression;
    final pitch = (widget.size - 8) / 7;
    final diameter = (pitch * 0.62).clamp(2.0, 4.0);
    final pattern = _patternFor(activeExpr, _thinkStep);

    final dots = <DotCell>[];
    for (var row = 0; row < 7; row++) {
      final line = pattern[row];
      for (var col = 0; col < 7; col++) {
        final ch = line[col];
        if (ch == '#') {
          dots.add(
            DotCell(col: col, row: row, color: colors.text, diameter: diameter),
          );
        } else if (ch == '!') {
          dots.add(
            DotCell(
              col: col,
              row: row,
              color: colors.accent,
              diameter: diameter,
            ),
          );
        } else if (ch == '+') {
          dots.add(
            DotCell(
              col: col,
              row: row,
              color: colors.positive,
              diameter: diameter,
            ),
          );
        }
      }
    }

    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: ZunoRadius.mdBorder,
        border: Border.all(
          color: colors.line,
          width: ZunoSpacing.borderHairline,
        ),
      ),
      alignment: Alignment.center,
      child: DotMatrixView(
        columns: 7,
        rows: 7,
        pitch: pitch,
        dots: dots,
        unlitColor: colors.dotIdle.withValues(alpha: 0.25),
        unlitDiameter: (diameter * 0.45).clamp(1.2, 2.0),
        semanticLabel: 'Mascot Uno ${activeExpr.name}',
      ),
    );
  }

  static List<String> _patternFor(UnoExpression expr, int thinkStep) {
    return switch (expr) {
      UnoExpression.idle => const <String>[
        '...!...',
        '.......',
        '.#...#.',
        '.#...#.',
        '.......',
        '..###..',
        '.......',
      ],
      UnoExpression.blink => const <String>[
        '...!...',
        '.......',
        '.......',
        '.#...#.',
        '.......',
        '..###..',
        '.......',
      ],
      UnoExpression.focus => const <String>[
        '...!...',
        '.......',
        '##...##',
        '.......',
        '.......',
        '..###..',
        '.......',
      ],
      UnoExpression.happy => const <String>[
        '...!...',
        '..+..+.',
        '.#...#.',
        '.......',
        '.#...#.',
        '..###..',
        '.......',
      ],
      UnoExpression.thinking => <String>[
        '...!...',
        '.......',
        '.#...#.',
        '.......',
        '.......',
        thinkStep == 0 ? '..!...#' : (thinkStep == 1 ? '..#.!.#' : '..#.#.!'),
        '.......',
      ],
      UnoExpression.sleepy => const <String>[
        '...!...',
        '.......',
        '.......',
        '##...##',
        '.......',
        '...#...',
        '.......',
      ],
      UnoExpression.sorry => const <String>[
        '...!...',
        '.......',
        '.#...#.',
        '.......',
        '..###..',
        '.#...#.',
        '.......',
      ],
    };
  }
}
