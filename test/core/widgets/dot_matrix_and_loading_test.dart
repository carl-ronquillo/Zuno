import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_theme.dart';
import 'package:zuno/core/widgets/dot_icons.dart';
import 'package:zuno/core/widgets/dot_matrix_painter.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: ZunoTheme.dark(),
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('DotMatrix logo and icons', () {
    test('5x7 Z logo marks final dot (4,6) as accent', () {
      expect(ZunoLogoData.columns, 5);
      expect(ZunoLogoData.rows, 7);
      expect(ZunoLogoData.isAccentDot(4, 6), isTrue);
      expect(ZunoLogoData.isAccentDot(0, 0), isFalse);
      expect(ZunoLogoData.coords.last, (4, 6));
    });

    testWidgets('all 7x7 dot icon glyphs render cleanly', (tester) async {
      await tester.pumpWidget(
        _wrap(
          Wrap(
            children: <Widget>[
              for (final glyph in ZunoIconGlyph.values)
                ZunoDotIcon(glyph: glyph),
            ],
          ),
        ),
      );
      expect(
        find.byType(ZunoDotIcon),
        findsNWidgets(ZunoIconGlyph.values.length),
      );
    });
  });

  group('DelayedDotScanner anti-flicker timing', () {
    testWidgets('stays hidden for fast loads under 300ms', (tester) async {
      await tester.pumpWidget(_wrap(const DelayedDotScanner(isLoading: true)));
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.byType(DotScanner), findsNothing);

      await tester.pumpWidget(_wrap(const DelayedDotScanner(isLoading: false)));
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.byType(DotScanner), findsNothing);
    });

    testWidgets('shows after 300ms and remains visible at least 400ms', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(const DelayedDotScanner(isLoading: true)));
      await tester.pump(const Duration(milliseconds: 320));
      expect(find.byType(DotScanner), findsOneWidget);

      await tester.pumpWidget(_wrap(const DelayedDotScanner(isLoading: false)));
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.byType(DotScanner), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 250));
      expect(find.byType(DotScanner), findsNothing);
    });
  });

  group('DotProgressRow', () {
    testWidgets('clamps out-of-range progress cleanly', (tester) async {
      await tester.pumpWidget(_wrap(const DotProgressRow(progress: 1.5)));
      expect(find.byType(DotMatrixView), findsOneWidget);
    });
  });
}
