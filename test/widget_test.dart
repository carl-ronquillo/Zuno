import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zuno/main.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('launch sequence completes and navigates into user shell', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: ZunoApp()));
    await tester.pump(const Duration(milliseconds: 100));

    // Advance past full first-launch sequence (3.8s) and page transition.
    await tester.pump(const Duration(milliseconds: 4000));
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('TODAY'), findsAtLeastNWidgets(1));
    expect(find.text('PLAN'), findsOneWidget);
    expect(find.text('FOOD'), findsOneWidget);
    expect(find.text('STATS'), findsOneWidget);
    expect(find.text('COACH'), findsOneWidget);

    // Switch bottom navigation branch.
    await tester.tap(find.text('PLAN'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      find.text(
        'Split picker, day editor, and muscle browser land in Phase 4.',
      ),
      findsOneWidget,
    );

    // Open Settings and toggle Light theme.
    await tester.tap(find.byKey(const Key('zuno_settings_button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('SETTINGS'), findsOneWidget);
    await tester.tap(find.text('Light'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
  });

  testWidgets('launch sequence honors system reduce motion', (tester) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(disableAnimations: true),
        child: ProviderScope(child: ZunoApp()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('TODAY'), findsAtLeastNWidgets(1));
  });
}
