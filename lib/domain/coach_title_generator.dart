/// Pure domain models and context-based title generation for Uno chat threads.
library;

final class CoachThreadSummary {
  const CoachThreadSummary({
    required this.id,
    required this.title,
    required this.lastMessagePreview,
    required this.messageCount,
    required this.updatedAt,
  });

  final String id;
  final String title;
  final String lastMessagePreview;
  final int messageCount;
  final DateTime updatedAt;
}

/// Generates concise, plain-English titles from a conversation's user messages
/// so past Uno chats are easy to browse in Chat History.
final class CoachTitleGenerator {
  const CoachTitleGenerator._();

  static const Set<String> _greetings = <String>{
    'hi',
    'hello',
    'hey',
    'yo',
    'sup',
    'hola',
    'good morning',
    'good afternoon',
    'good evening',
    'hey uno',
    'hi uno',
    'hello uno',
    'thanks',
    'thank you',
    'ok',
    'okay',
  };

  static const Set<String> _smallWords = <String>{
    'a',
    'an',
    'the',
    'to',
    'for',
    'of',
    'in',
    'on',
    'or',
    'and',
    'with',
    'my',
  };

  static String generate(List<String> userMessages) {
    String? best;
    for (final raw in userMessages) {
      final clean = raw
          .trim()
          .replaceAll(RegExp(r'\s+'), ' ')
          .replaceAll(RegExp(r'[!?.]+$'), '');
      if (clean.isEmpty) continue;
      if (_greetings.contains(clean.toLowerCase())) continue;
      best = clean;
      break;
    }
    if (best == null) {
      return 'Quick Chat with Uno';
    }

    final lower = best.toLowerCase();
    if (lower.contains('filipino') &&
        (lower.contains('meal') ||
            lower.contains('food') ||
            lower.contains('protein'))) {
      return 'High-Protein Filipino Meals';
    }
    if ((lower.contains('swap') ||
            lower.contains('substitute') ||
            lower.contains('alternative') ||
            lower.contains('replace')) &&
        lower.contains('machine')) {
      return 'Busy Machine Exercise Swap';
    }
    if (lower.contains('how much protein') ||
        (lower.contains('protein') && lower.contains('daily'))) {
      return 'Daily Protein Target';
    }
    if (lower.contains('post-workout') || lower.contains('post workout')) {
      return 'Post-Workout Snack Ideas';
    }
    if (lower.contains('split') &&
        (lower.contains('week') ||
            lower.contains('day') ||
            lower.contains('plan') ||
            lower.contains('workout'))) {
      return 'Weekly Workout Split';
    }
    if (lower.contains('stuck') ||
        lower.contains('plateau') ||
        lower.contains('stall')) {
      return 'Breaking a Lift Plateau';
    }
    if (lower.contains('rest') && lower.contains('set')) {
      return 'Rest Time Between Sets';
    }
    if (lower.contains('add weight') || lower.contains('next set')) {
      return 'Adding Weight Next Set';
    }
    if (lower.contains('recovery week') || lower.contains('lighter week')) {
      return 'Light Recovery Week';
    }
    if (lower.contains('form') && lower.contains('tired')) {
      return 'Keeping Good Form';
    }
    if (lower.contains('calorie') && lower.contains('stuffed')) {
      return 'Hitting Daily Calories';
    }

    final prefixPattern = RegExp(
      r'^(hey uno|hi uno|hello uno|uno|can you|could you|please|help me|tell me|what is|what are|whats|how do i|how to|how much|how many|how long|should i|i want to|i need to|why am i|why is|give me)\b[\s,:-]*',
      caseSensitive: false,
    );
    var topic = best;
    while (true) {
      final stripped = topic.replaceFirst(prefixPattern, '').trim();
      if (stripped == topic || stripped.length < 4) break;
      topic = stripped;
    }
    topic = topic
        .replaceFirst(RegExp(r'^(a|an|the)\b\s*', caseSensitive: false), '')
        .trim();
    if (topic.length < 4) topic = best;

    final words = topic
        .replaceAll(RegExp(r'[^a-zA-Z0-9\s\-/]'), '')
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .take(5)
        .toList();
    if (words.isEmpty) return 'Workout Chat';

    final titled = <String>[];
    for (var i = 0; i < words.length; i++) {
      final w = words[i];
      final lw = w.toLowerCase();
      if (i > 0 && _smallWords.contains(lw)) {
        titled.add(lw);
      } else if (w.length <= 3 &&
          w == w.toUpperCase() &&
          RegExp(r'^[A-Z0-9]+$').hasMatch(w)) {
        titled.add(w);
      } else {
        titled.add('${w[0].toUpperCase()}${w.substring(1).toLowerCase()}');
      }
    }
    final result = titled.join(' ');
    return result.length > 38 ? '${result.substring(0, 35).trim()}...' : result;
  }
}
