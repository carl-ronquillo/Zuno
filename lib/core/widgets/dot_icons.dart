import 'package:flutter/widgets.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_matrix_painter.dart';

/// Custom 7x7 dot-matrix glyphs from docs/spec/03-design.md.
enum ZunoIconGlyph {
  home,
  plan,
  food,
  progress,
  coach,
  timer,
  check,
  plus,
  swap,
  settings,
  dashboard,
  approvals,
  users,
  controls,
}

/// Renders a 7x7 dot-matrix icon via the shared [DotMatrixPainter].
final class ZunoDotIcon extends StatelessWidget {
  const ZunoDotIcon({
    super.key,
    required this.glyph,
    this.color,
    this.accentColor,
    this.size = 24,
    this.semanticLabel,
  });

  final ZunoIconGlyph glyph;
  final Color? color;
  final Color? accentColor;
  final double size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final primary = color ?? colors.text;
    final accent = accentColor ?? primary;
    final pitch = size / 7;
    final diameter = (pitch * 0.68).clamp(2.0, 4.0);
    final pattern = _patterns[glyph]!;

    final dots = <DotCell>[];
    for (var row = 0; row < 7; row++) {
      final line = pattern[row];
      for (var col = 0; col < 7; col++) {
        final ch = line[col];
        if (ch == '#') {
          dots.add(
            DotCell(col: col, row: row, color: primary, diameter: diameter),
          );
        } else if (ch == '!') {
          dots.add(
            DotCell(col: col, row: row, color: accent, diameter: diameter),
          );
        }
      }
    }

    return DotMatrixView(
      columns: 7,
      rows: 7,
      pitch: pitch,
      dots: dots,
      semanticLabel: semanticLabel,
    );
  }
}

/// Precomputed 7x7 glyph bitmaps (`#` = primary, `!` = optional accent).
const Map<ZunoIconGlyph, List<String>> _patterns =
    <ZunoIconGlyph, List<String>>{
      ZunoIconGlyph.home: <String>[
        '...#...',
        '..###..',
        '.#...#.',
        '#.....#',
        '#..!..#',
        '#..#..#',
        '#######',
      ],
      ZunoIconGlyph.plan: <String>[
        '#######',
        '#.....#',
        '#.#!#.#',
        '#.....#',
        '#.#.#.#',
        '#.....#',
        '#######',
      ],
      ZunoIconGlyph.food: <String>[
        '.#...#.',
        '.#...#.',
        '.#####.',
        '...#...',
        '..#!#..',
        '...#...',
        '..###..',
      ],
      ZunoIconGlyph.progress: <String>[
        '......!',
        '.....#.',
        '...#.#.',
        '..#..#.',
        '.#...#.',
        '#....#.',
        '#######',
      ],
      ZunoIconGlyph.coach: <String>[
        '...!...',
        '.#####.',
        '#.....#',
        '#.#.#.#',
        '#..#..#',
        '.#####.',
        '..#....',
      ],
      ZunoIconGlyph.timer: <String>[
        '..###..',
        '.......',
        '.#####.',
        '#..!..#',
        '#..##.#',
        '#.....#',
        '.#####.',
      ],
      ZunoIconGlyph.check: <String>[
        '.......',
        '......!',
        '.....#.',
        '#...#..',
        '.#.#...',
        '..#....',
        '.......',
      ],
      ZunoIconGlyph.plus: <String>[
        '...#...',
        '...#...',
        '...#...',
        '###!###',
        '...#...',
        '...#...',
        '...#...',
      ],
      ZunoIconGlyph.swap: <String>[
        '....#..',
        '.....#.',
        '######!',
        '.......',
        '!######',
        '.#.....',
        '..#....',
      ],
      ZunoIconGlyph.settings: <String>[
        '...#...',
        '.#.#.#.',
        '..###..',
        '###!###',
        '..###..',
        '.#.#.#.',
        '...#...',
      ],
      ZunoIconGlyph.dashboard: <String>[
        '###.###',
        '#.#.#!#',
        '###.###',
        '.......',
        '###.###',
        '#.#.#.#',
        '###.###',
      ],
      ZunoIconGlyph.approvals: <String>[
        '.#####.',
        '#.....#',
        '#....!#',
        '#.#.#.#',
        '#..#..#',
        '#.....#',
        '.#####.',
      ],
      ZunoIconGlyph.users: <String>[
        '..###..',
        '..#!#..',
        '..###..',
        '.......',
        '.#####.',
        '#.....#',
        '#.....#',
      ],
      ZunoIconGlyph.controls: <String>[
        '.#.....',
        '#!#####',
        '.#.....',
        '....#..',
        '####!##',
        '....#..',
        '.......',
      ],
    };
