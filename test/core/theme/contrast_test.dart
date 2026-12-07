import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';

double _relativeLuminance(Color c) {
  double linearize(double channel) {
    return channel <= 0.03928
        ? channel / 12.92
        : math.pow((channel + 0.055) / 1.055, 2.4).toDouble();
  }

  final r = linearize(c.r);
  final g = linearize(c.g);
  final b = linearize(c.b);
  return 0.2126 * r + 0.7152 * g + 0.0722 * b;
}

double _contrastRatio(Color a, Color b) {
  final la = _relativeLuminance(a);
  final lb = _relativeLuminance(b);
  final lighter = math.max(la, lb);
  final darker = math.min(la, lb);
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  group('WCAG AA color token contrast (docs/spec/03-design.md)', () {
    test('dark theme body text pairs reach >= 4.5:1', () {
      const c = ZunoColors.dark;
      expect(_contrastRatio(c.text, c.background), greaterThanOrEqualTo(4.5));
      expect(_contrastRatio(c.text, c.surface1), greaterThanOrEqualTo(4.5));
      expect(_contrastRatio(c.text, c.surface2), greaterThanOrEqualTo(4.5));
      expect(
        _contrastRatio(c.textSecondary, c.background),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(c.textSecondary, c.surface1),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(c.textSecondary, c.surface2),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(c.caution, c.background),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(c.positive, c.background),
        greaterThanOrEqualTo(4.5),
      );
    });

    test('dark theme accent and large text / UI pairs reach >= 3.0:1', () {
      const c = ZunoColors.dark;
      expect(_contrastRatio(c.accent, c.background), greaterThanOrEqualTo(3.0));
      expect(_contrastRatio(c.accent, c.surface1), greaterThanOrEqualTo(3.0));
      expect(_contrastRatio(c.onAccent, c.accent), greaterThanOrEqualTo(3.0));
      expect(
        _contrastRatio(c.onAccent, c.accentPressed),
        greaterThanOrEqualTo(4.5),
      );
    });

    test('light theme body text pairs reach >= 4.5:1', () {
      const c = ZunoColors.light;
      expect(_contrastRatio(c.text, c.background), greaterThanOrEqualTo(4.5));
      expect(_contrastRatio(c.text, c.surface1), greaterThanOrEqualTo(4.5));
      expect(_contrastRatio(c.text, c.surface2), greaterThanOrEqualTo(4.5));
      expect(
        _contrastRatio(c.textSecondary, c.background),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(c.textSecondary, c.surface1),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(c.accentText, c.background),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(c.accentText, c.surface1),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(c.caution, c.background),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(c.positive, c.background),
        greaterThanOrEqualTo(4.5),
      );
    });

    test('light theme accent fills and button labels reach >= 3.0:1', () {
      const c = ZunoColors.light;
      expect(_contrastRatio(c.accent, c.background), greaterThanOrEqualTo(3.0));
      expect(_contrastRatio(c.accent, c.surface1), greaterThanOrEqualTo(3.0));
      expect(_contrastRatio(c.onAccent, c.accent), greaterThanOrEqualTo(3.0));
    });
  });
}
