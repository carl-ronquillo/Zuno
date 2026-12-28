import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image/image.dart' as img;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:zuno/core/utils/app_bootstrap.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/nutrition_repository.dart';
import 'package:zuno/features/auth/auth_state.dart';

final coachRepositoryProvider = Provider<CoachRepository>((ref) {
  final db = ref.watch(zunoDatabaseProvider);
  final userId =
      ref.watch(authControllerProvider).userId ?? 'local-offline-user';
  final env = ref.watch(appEnvProvider);
  final nutrition = ref.watch(nutritionRepositoryProvider);
  return CoachRepository(
    db: db,
    userId: userId,
    isSupabaseConfigured: env.isConfigured,
    nutrition: nutrition,
  );
});

final class EstimatedPlateItem {
  const EstimatedPlateItem({
    required this.detectedName,
    required this.cookingMethod,
    required this.estimatedGrams,
    required this.confidence,
    required this.matchedFood,
  });

  final String detectedName;
  final String cookingMethod;
  final double estimatedGrams;
  final String confidence; // high, medium, low
  final FoodsTableData? matchedFood;

  EstimatedPlateItem copyWith({
    double? estimatedGrams,
    FoodsTableData? matchedFood,
  }) {
    return EstimatedPlateItem(
      detectedName: detectedName,
      cookingMethod: cookingMethod,
      estimatedGrams: estimatedGrams ?? this.estimatedGrams,
      confidence: confidence,
      matchedFood: matchedFood ?? this.matchedFood,
    );
  }
}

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

/// Manages coach chat threads/history in Drift and food photo compression,
/// EXIF stripping, private upload, and database-backed macro matching.
final class CoachRepository {
  CoachRepository({
    required this.db,
    required this.userId,
    required this.isSupabaseConfigured,
    required this.nutrition,
  });

  final ZunoDatabase db;
  final String userId;
  final bool isSupabaseConfigured;
  final NutritionRepository nutrition;
  static const Uuid _uuid = Uuid();

  /// Creates a crisp, plain-English title reflecting the context of a Uno chat.
  static String generateContextTitle(List<String> userMessages) {
    const greetings = <String>{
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

    String? best;
    for (final raw in userMessages) {
      final clean = raw
          .trim()
          .replaceAll(RegExp(r'\s+'), ' ')
          .replaceAll(RegExp(r'[!?.]+$'), '');
      if (clean.isEmpty) continue;
      final lower = clean.toLowerCase();
      if (greetings.contains(lower)) continue;
      best = clean;
      break;
    }
    if (best == null) {
      return 'Quick Chat with Uno';
    }

    final lower = best.toLowerCase();
    // Smart gym & nutrition context labels for common topics
    if (lower.contains('filipino') && (lower.contains('meal') || lower.contains('food') || lower.contains('protein'))) {
      return 'High-Protein Filipino Meals';
    }
    if ((lower.contains('swap') || lower.contains('substitute') || lower.contains('alternative') || lower.contains('replace')) &&
        lower.contains('machine')) {
      return 'Busy Machine Exercise Swap';
    }
    if (lower.contains('how much protein') || (lower.contains('protein') && lower.contains('daily'))) {
      return 'Daily Protein Target';
    }
    if (lower.contains('post-workout') || lower.contains('post workout')) {
      return 'Post-Workout Snack Ideas';
    }
    if (lower.contains('split') && (lower.contains('week') || lower.contains('day') || lower.contains('plan') || lower.contains('workout'))) {
      return 'Weekly Workout Split';
    }
    if (lower.contains('stuck') || lower.contains('plateau') || lower.contains('stall')) {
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

    // Strip conversational filler prefixes and leading articles for a clean Title Case label.
    var topic = best
        .replaceFirst(
          RegExp(
            r'^(hey uno|hi uno|hello uno|uno|can you|could you|please|help me|tell me|what is|what are|whats|how do i|how to|how much|how many|how long|should i|i want to|i need to|why am i|why is|give me)\b[\s,:-]*',
            caseSensitive: false,
          ),
          '',
        )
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

    const smallWords = <String>{'a', 'an', 'the', 'to', 'for', 'of', 'in', 'on', 'or', 'and', 'with', 'my'};
    final titled = <String>[];
    for (var i = 0; i < words.length; i++) {
      final w = words[i];
      final lw = w.toLowerCase();
      if (i > 0 && smallWords.contains(lw)) {
        titled.add(lw);
      } else if (w.length <= 3 && w == w.toUpperCase() && RegExp(r'^[A-Z0-9]+$').hasMatch(w)) {
        titled.add(w);
      } else {
        titled.add('${w[0].toUpperCase()}${w.substring(1).toLowerCase()}');
      }
    }
    final result = titled.join(' ');
    return result.length > 38 ? '${result.substring(0, 35).trim()}...' : result;
  }

  Future<String> createThread({String title = 'New Chat'}) async {
    final id = _uuid.v4();
    final now = DateTime.now();
    await db
        .into(db.chatThreadsTable)
        .insert(
          ChatThreadsTableCompanion.insert(
            id: id,
            userId: userId,
            title: Value(title),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );
    return id;
  }

  Future<String> getOrCreateDefaultThread() async {
    final existing =
        await (db.select(db.chatThreadsTable)
              ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
              ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])
              ..limit(1))
            .getSingleOrNull();
    if (existing != null) return existing.id;
    return createThread(title: 'Uno');
  }

  /// Lists all non-empty saved conversations for this account newest-first.
  Future<List<CoachThreadSummary>> listThreadsWithSummaries() async {
    final threads =
        await (db.select(db.chatThreadsTable)
              ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
              ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
            .get();

    final summaries = <CoachThreadSummary>[];
    for (final t in threads) {
      final msgs = await getMessages(t.id);
      if (msgs.isEmpty) continue;
      final userTexts = msgs
          .where((m) => m.role == 'user')
          .map((m) => m.content)
          .toList();
      var title = t.title.trim();
      if (title.isEmpty ||
          title == 'Uno' ||
          title == 'Coach' ||
          title == 'New Chat') {
        title = generateContextTitle(userTexts);
        await (db.update(db.chatThreadsTable)..where((x) => x.id.equals(t.id)))
            .write(ChatThreadsTableCompanion(title: Value(title)));
      }
      final last = msgs.last;
      final preview = last.content.replaceAll(RegExp(r'\s+'), ' ').trim();
      summaries.add(
        CoachThreadSummary(
          id: t.id,
          title: title,
          lastMessagePreview: preview,
          messageCount: msgs.length,
          updatedAt: last.createdAt.isAfter(t.updatedAt)
              ? last.createdAt
              : t.updatedAt,
        ),
      );
    }
    summaries.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return summaries;
  }

  Future<void> deleteThread(String threadId) async {
    final now = DateTime.now();
    await (db.update(db.chatThreadsTable)..where((t) => t.id.equals(threadId)))
        .write(
          ChatThreadsTableCompanion(
            deletedAt: Value(now),
            updatedAt: Value(now),
          ),
        );
    await (db.update(
      db.chatMessagesTable,
    )..where((t) => t.threadId.equals(threadId))).write(
      ChatMessagesTableCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
  }

  Future<List<ChatMessagesTableData>> getMessages(String threadId) {
    return (db.select(db.chatMessagesTable)
          ..where((t) => t.threadId.equals(threadId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  /// Sends a fitness/nutrition message to `coach-chat` Edge Function and stores
  /// the full conversation locally forever with an automatic context title.
  Future<String> sendCoachMessage({
    required String threadId,
    required String message,
  }) async {
    final trimmed = message.trim();
    if (trimmed.isEmpty) return '';
    final capped = trimmed.length > 4000 ? trimmed.substring(0, 4000) : trimmed;
    final now = DateTime.now();

    // Ensure thread row exists locally before saving the message.
    final existingThread = await (db.select(
      db.chatThreadsTable,
    )..where((t) => t.id.equals(threadId))).getSingleOrNull();
    if (existingThread == null) {
      await db
          .into(db.chatThreadsTable)
          .insert(
            ChatThreadsTableCompanion.insert(
              id: threadId,
              userId: userId,
              title: Value(generateContextTitle(<String>[capped])),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
          );
    }

    await db
        .into(db.chatMessagesTable)
        .insert(
          ChatMessagesTableCompanion.insert(
            id: _uuid.v4(),
            userId: userId,
            threadId: threadId,
            role: 'user',
            content: capped,
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );

    final allMsgsSoFar = await getMessages(threadId);
    final userMsgs = allMsgsSoFar
        .where((m) => m.role == 'user')
        .map((m) => m.content)
        .toList();
    final contextTitle = generateContextTitle(userMsgs);
    await (db.update(db.chatThreadsTable)..where((t) => t.id.equals(threadId)))
        .write(
          ChatThreadsTableCompanion(
            title: Value(contextTitle),
            updatedAt: Value(now),
          ),
        );

    String replyText;
    String? provider;
    String? modelId;

    if (!isSupabaseConfigured) {
      replyText = _offlineRuleFallback(capped);
      provider = 'offline_rules';
    } else {
      try {
        final client = Supabase.instance.client;
        final uid = client.auth.currentUser?.id;
        if (uid == null) {
          replyText = 'Sign in to chat live with Uno.';
        } else {
          // Ensure the thread exists on Supabase with its context title.
          try {
            await client.from('chat_threads').upsert(<String, Object>{
              'id': threadId,
              'user_id': uid,
              'title': contextTitle,
            }, onConflict: 'id');
          } catch (_) {}

          FunctionResponse resp;
          try {
            resp = await client.functions.invoke(
              'coach-chat',
              body: <String, Object>{'thread_id': threadId, 'message': capped},
            );
          } on FunctionException catch (e) {
            if (e.status == 401) {
              await client.auth.refreshSession();
              resp = await client.functions.invoke(
                'coach-chat',
                body: <String, Object>{'thread_id': threadId, 'message': capped},
              );
            } else {
              rethrow;
            }
          }
          final data = resp.data;
          if (data is Map<Object?, Object?> && data['reply'] != null) {
            replyText = data['reply'].toString();
            provider = data['provider']?.toString();
            modelId = data['model_id']?.toString();
          } else {
            replyText =
                'Uno had trouble answering right now. Try sending your question again.';
          }
        }
      } on FunctionException catch (e) {
        if (e.status == 429) {
          replyText =
              'You hit today\'s message limit for Uno. Try again tomorrow.';
        } else if (e.status == 503) {
          replyText =
              'Uno is temporarily busy. Wait a few seconds and try again.';
        } else if (e.status == 401 || e.status == 403) {
          replyText =
              'Your session needs a quick refresh. Sign out and back in if this continues.';
        } else {
          replyText =
              'Uno ran into a server hiccup (code ${e.status}). Try again in a moment.';
        }
      } catch (_) {
        replyText =
            'Uno could not reach the server. Check your Wi-Fi or mobile data and try again.';
      }
    }

    final replyNow = DateTime.now();
    await db
        .into(db.chatMessagesTable)
        .insert(
          ChatMessagesTableCompanion.insert(
            id: _uuid.v4(),
            userId: userId,
            threadId: threadId,
            role: 'assistant',
            content: replyText,
            provider: Value(provider),
            modelId: Value(modelId),
            createdAt: Value(replyNow),
            updatedAt: Value(replyNow),
          ),
        );
    await (db.update(db.chatThreadsTable)..where((t) => t.id.equals(threadId)))
        .write(ChatThreadsTableCompanion(updatedAt: Value(replyNow)));
    return replyText;
  }

  /// Strips all EXIF metadata by re-encoding to clean JPEG <= 1280px wide.
  static Uint8List compressAndStripExif(Uint8List rawBytes) {
    final decoded = img.decodeImage(rawBytes);
    if (decoded == null) {
      throw const FormatException('Unsupported image format.');
    }
    final resized = decoded.width > 1280
        ? img.copyResize(decoded, width: 1280)
        : decoded;
    // Re-encoding fresh pixel buffer strips all EXIF/GPS/camera tags.
    return Uint8List.fromList(img.encodeJpg(resized, quality: 82));
  }

  /// Uploads EXIF-stripped JPEG to private `food-photos/<uid>/<uuid>.jpg`,
  /// invokes `estimate-food`, and maps every returned item to local DB foods.
  Future<List<EstimatedPlateItem>> estimateMealPhoto(
    Uint8List rawImageBytes,
  ) async {
    final cleanJpeg = compressAndStripExif(rawImageBytes);
    if (!isSupabaseConfigured) {
      throw StateError('Photo estimate requires internet and Supabase config.');
    }

    final client = Supabase.instance.client;
    final uid = client.auth.currentUser?.id;
    if (uid == null) {
      throw StateError('Sign in to run a food photo estimate.');
    }

    final path = '$uid/${_uuid.v4()}.jpg';
    await client.storage
        .from('food-photos')
        .uploadBinary(
          path,
          cleanJpeg,
          fileOptions: const FileOptions(
            contentType: 'image/jpeg',
            upsert: false,
          ),
        );

    final resp = await client.functions.invoke(
      'estimate-food',
      body: <String, Object>{'storage_path': path},
    );
    final data = resp.data;
    if (data is! Map<Object?, Object?>) {
      throw StateError('Photo estimate returned an invalid response.');
    }
    final itemsRaw = (data['items'] as List<Object?>?) ?? <Object?>[];
    final results = <EstimatedPlateItem>[];
    for (final raw in itemsRaw) {
      if (raw is! Map<Object?, Object?>) continue;
      final name = raw['name']?.toString() ?? 'Food item';
      final method = raw['cooking_method']?.toString() ?? 'plain';
      final grams = ((raw['estimated_grams'] as num?)?.toDouble() ?? 150).clamp(
        10.0,
        2000.0,
      );
      final conf = raw['confidence']?.toString() ?? 'medium';
      final match = await nutrition.matchEstimatedFood(name, method);
      results.add(
        EstimatedPlateItem(
          detectedName: name,
          cookingMethod: method,
          estimatedGrams: grams,
          confidence: conf,
          matchedFood: match,
        ),
      );
    }
    return results;
  }

  static String _offlineRuleFallback(String prompt) {
    final p = prompt.toLowerCase();
    if (p.contains('stall') || p.contains('plateau') || p.contains('bench')) {
      return 'Quick gym tip: If your lift has stalled for 3 sessions, run a 1-week lighter deload (drop weight about 15% and trim sets by a third), or swap to a fresh variation for 4 to 6 weeks.';
    }
    if (p.contains('protein')) {
      return 'Quick gym tip: Aim for 1.6 to 2.2 g of protein per kg of body weight each day, spread across 3 to 5 meals.';
    }
    if (p.contains('deload')) {
      return 'Quick gym tip: Take a lighter week when strength dips for 2+ sessions or joints feel beat up. Drop weights 10 to 15% and trim accessory sets for 5 to 7 days.';
    }
    return 'Uno needs an internet connection for custom answers. Your workouts, rest timer, and food logs keep working offline.';
  }
}
