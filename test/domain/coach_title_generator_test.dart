import 'package:flutter_test/flutter_test.dart';
import 'package:zuno/domain/coach_title_generator.dart';
import 'package:zuno/features/coach/coach_history_view.dart';

void main() {
  group('CoachTitleGenerator', () {
    test('uses friendly default for greeting-only conversations', () {
      expect(
        CoachTitleGenerator.generate(<String>['hi']),
        'Quick Chat with Uno',
      );
      expect(
        CoachTitleGenerator.generate(<String>['Hey Uno!', 'thanks']),
        'Quick Chat with Uno',
      );
      expect(CoachTitleGenerator.generate(<String>[]), 'Quick Chat with Uno');
    });

    test('upgrades title from follow-up topic after initial greeting', () {
      expect(
        CoachTitleGenerator.generate(<String>[
          'hi',
          'Easy high-protein Filipino meals?',
        ]),
        'High-Protein Filipino Meals',
      );
      expect(
        CoachTitleGenerator.generate(<String>[
          'hello',
          'Good swap if this machine is busy?',
        ]),
        'Busy Machine Exercise Swap',
      );
      expect(
        CoachTitleGenerator.generate(<String>[
          'Help me pick a weekly workout split',
        ]),
        'Weekly Workout Split',
      );
      expect(
        CoachTitleGenerator.generate(<String>['Why am I stuck on a lift?']),
        'Breaking a Lift Plateau',
      );
    });

    test(
      'strips conversational prefixes, leading articles, and caps length',
      () {
        expect(
          CoachTitleGenerator.generate(<String>[
            'can you tell me a good bench press grip width?',
          ]),
          'Good Bench Press Grip Width',
        );
        final longTitle = CoachTitleGenerator.generate(<String>[
          'supercalifragilisticexpialidocious overhead barbell shoulder hypertrophy routine',
        ]);
        expect(longTitle.length, lessThanOrEqualTo(38));
      },
    );
  });

  group('CoachHistoryView.formatTimestamp', () {
    test('formats today, yesterday, and older dates cleanly', () {
      final now = DateTime(2026, 12, 31, 15, 30);
      expect(
        CoachHistoryView.formatTimestamp(
          DateTime(2026, 12, 31, 9, 5),
          now: now,
        ),
        'Today, 9:05 AM',
      );
      expect(
        CoachHistoryView.formatTimestamp(
          DateTime(2026, 12, 30, 20, 15),
          now: now,
        ),
        'Yesterday, 8:15 PM',
      );
      expect(
        CoachHistoryView.formatTimestamp(
          DateTime(2026, 12, 26, 14, 0),
          now: now,
        ),
        'Dec 26',
      );
    });
  });
}
