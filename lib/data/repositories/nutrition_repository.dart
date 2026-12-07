import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:zuno/core/utils/app_bootstrap.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/features/auth/auth_state.dart';

final nutritionRepositoryProvider = Provider<NutritionRepository>((ref) {
  final db = ref.watch(zunoDatabaseProvider);
  final userId =
      ref.watch(authControllerProvider).userId ?? 'local-offline-user';
  final env = ref.watch(appEnvProvider);
  return NutritionRepository(
    db: db,
    userId: userId,
    isSupabaseConfigured: env.isConfigured,
  );
});

final class DailyNutritionTotals {
  const DailyNutritionTotals({
    required this.kcal,
    required this.proteinG,
    required this.carbsG,
    required this.fatG,
    required this.fiberG,
    required this.sodiumMg,
    required this.itemsByMeal,
  });

  final double kcal;
  final double proteinG;
  final double carbsG;
  final double fatG;
  final double fiberG;
  final double sodiumMg;
  final Map<String, List<MealItemsTableData>> itemsByMeal;
}

/// Offline-first nutrition repository: local Filipino/USDA cache first,
/// USDA FoodData Central via Edge Function proxy, Open Food Facts barcode lookup,
/// custom foods/recipes, and meal logging with outbox sync.
final class NutritionRepository {
  NutritionRepository({
    required this.db,
    required this.userId,
    required this.isSupabaseConfigured,
  });

  final ZunoDatabase db;
  final String userId;
  final bool isSupabaseConfigured;
  static const Uuid _uuid = Uuid();

  Future<List<FoodsTableData>> searchLocalFoods(
    String query, {
    bool favoritesOnly = false,
  }) async {
    final all =
        await (db.select(db.foodsTable)
              ..where((t) => t.deletedAt.isNull())
              ..orderBy([
                (t) => OrderingTerm.desc(t.isFavorite),
                (t) => OrderingTerm.asc(t.name),
              ]))
            .get();
    final q = query.trim().toLowerCase();
    return all.where((f) {
      if (favoritesOnly && !f.isFavorite) return false;
      if (q.isEmpty) return true;
      return f.name.toLowerCase().contains(q) ||
          f.cookingMethod.toLowerCase().contains(q);
    }).toList();
  }

  /// Searches USDA via `usda-proxy` Edge Function and caches results locally.
  Future<List<FoodsTableData>> searchUsdaAndCache(String query) async {
    if (!isSupabaseConfigured || query.trim().length < 2) {
      return const <FoodsTableData>[];
    }
    try {
      final resp = await Supabase.instance.client.functions.invoke(
        'usda-proxy',
        body: <String, Object>{'action': 'search', 'query': query.trim()},
      );
      final data = resp.data;
      if (data is! Map<Object?, Object?>) return const <FoodsTableData>[];
      final items = (data['items'] as List<Object?>?) ?? <Object?>[];
      final cached = <FoodsTableData>[];
      for (final raw in items) {
        if (raw is! Map<Object?, Object?>) continue;
        final id = raw['id']?.toString() ?? _uuid.v4();
        final comp = FoodsTableCompanion.insert(
          id: id,
          source: 'usda',
          externalId: Value(raw['external_id']?.toString()),
          name: raw['name']?.toString() ?? 'USDA Food',
          cookingMethod: Value(raw['cooking_method']?.toString() ?? 'plain'),
          kcalPer100g: (raw['kcal_per_100g'] as num?)?.toDouble() ?? 0,
          proteinPer100g: (raw['protein_per_100g'] as num?)?.toDouble() ?? 0,
          carbsPer100g: (raw['carbs_per_100g'] as num?)?.toDouble() ?? 0,
          fatPer100g: (raw['fat_per_100g'] as num?)?.toDouble() ?? 0,
          fiberPer100g: Value((raw['fiber_per_100g'] as num?)?.toDouble() ?? 0),
          sodiumMgPer100g: Value(
            (raw['sodium_mg_per_100g'] as num?)?.toDouble() ?? 0,
          ),
        );
        await db.into(db.foodsTable).insertOnConflictUpdate(comp);
        final stored = await (db.select(
          db.foodsTable,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (stored != null) cached.add(stored);
      }
      return cached;
    } catch (_) {
      return const <FoodsTableData>[];
    }
  }

  /// Looks up a barcode locally first, then Open Food Facts API, caching locally.
  Future<FoodsTableData?> lookupBarcode(String barcode) async {
    final code = barcode.trim();
    if (code.isEmpty) return null;
    final local =
        await (db.select(db.foodsTable)
              ..where((t) => t.barcode.equals(code) & t.deletedAt.isNull()))
            .getSingleOrNull();
    if (local != null) return local;

    try {
      final uri = Uri.https(
        'world.openfoodfacts.org',
        '/api/v2/product/$code.json',
      );
      final res = await http
          .get(
            uri,
            headers: const <String, String>{
              'User-Agent': 'ZunoWorkoutPlanner/1.0 (Android)',
            },
          )
          .timeout(const Duration(seconds: 10));
      if (res.statusCode != 200) return null;
      final json = jsonDecode(res.body) as Map<String, Object?>;
      final product = json['product'] as Map<String, Object?>?;
      if (product == null) return null;
      final nutr =
          (product['nutriments'] as Map<String, Object?>?) ??
          <String, Object?>{};
      final id = _uuid.v5(Namespace.url.value, 'zuno.off.$code');
      await db
          .into(db.foodsTable)
          .insertOnConflictUpdate(
            FoodsTableCompanion.insert(
              id: id,
              source: 'open_food_facts',
              externalId: Value(code),
              barcode: Value(code),
              name:
                  (product['product_name']?.toString().trim().isNotEmpty ??
                      false)
                  ? product['product_name'].toString().trim()
                  : 'Packaged Food ($code)',
              kcalPer100g: (nutr['energy-kcal_100g'] as num?)?.toDouble() ?? 0,
              proteinPer100g: (nutr['proteins_100g'] as num?)?.toDouble() ?? 0,
              carbsPer100g:
                  (nutr['carbohydrates_100g'] as num?)?.toDouble() ?? 0,
              fatPer100g: (nutr['fat_100g'] as num?)?.toDouble() ?? 0,
              fiberPer100g: Value(
                (nutr['fiber_100g'] as num?)?.toDouble() ?? 0,
              ),
              sodiumMgPer100g: Value(
                ((nutr['sodium_100g'] as num?)?.toDouble() ?? 0) * 1000,
              ),
            ),
          );
      return await (db.select(
        db.foodsTable,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
    } catch (_) {
      return null;
    }
  }

  Future<void> toggleFavorite(String foodId, bool isFavorite) async {
    await (db.update(db.foodsTable)..where((t) => t.id.equals(foodId))).write(
      FoodsTableCompanion(isFavorite: Value(isFavorite)),
    );
  }

  Future<void> logFoodItem({
    required String loggedOn,
    required String mealType,
    required FoodsTableData food,
    required double grams,
    bool isEstimate = false,
    String? confidence,
  }) async {
    final now = DateTime.now();
    var meal =
        await (db.select(db.mealLogsTable)
              ..where(
                (t) =>
                    t.userId.equals(userId) &
                    t.loggedOn.equals(loggedOn) &
                    t.mealType.equals(mealType) &
                    t.deletedAt.isNull(),
              )
              ..limit(1))
            .getSingleOrNull();

    if (meal == null) {
      final mealId = _uuid.v4();
      await db
          .into(db.mealLogsTable)
          .insert(
            MealLogsTableCompanion.insert(
              id: mealId,
              userId: userId,
              loggedOn: loggedOn,
              mealType: mealType,
              isPhotoEstimate: Value(isEstimate),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
          );
      meal = await (db.select(
        db.mealLogsTable,
      )..where((t) => t.id.equals(mealId))).getSingle();
    }

    final factor = grams / 100.0;
    final itemId = _uuid.v4();
    await db
        .into(db.mealItemsTable)
        .insert(
          MealItemsTableCompanion.insert(
            id: itemId,
            userId: userId,
            mealLogId: meal.id,
            foodId: Value(food.id),
            foodNameSnapshot: '${food.name} (${food.cookingMethod})',
            grams: grams,
            kcal: double.parse((food.kcalPer100g * factor).toStringAsFixed(1)),
            proteinG: double.parse(
              (food.proteinPer100g * factor).toStringAsFixed(1),
            ),
            carbsG: double.parse(
              (food.carbsPer100g * factor).toStringAsFixed(1),
            ),
            fatG: double.parse((food.fatPer100g * factor).toStringAsFixed(1)),
            fiberG: Value(
              double.parse((food.fiberPer100g * factor).toStringAsFixed(1)),
            ),
            sodiumMg: Value(
              double.parse((food.sodiumMgPer100g * factor).toStringAsFixed(1)),
            ),
            confidence: Value(confidence),
            isEstimate: Value(isEstimate),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );
    await db.enqueueOutbox(
      targetTable: 'meal_items',
      recordId: itemId,
      operation: 'upsert',
      payloadJson: jsonEncode(<String, Object?>{
        'id': itemId,
        'user_id': userId,
        'meal_log_id': meal.id,
        'food_name_snapshot': food.name,
        'grams': grams,
        'kcal': food.kcalPer100g * factor,
        'updated_at': now.toIso8601String(),
      }),
    );
  }

  Future<void> quickAddMacros({
    required String loggedOn,
    required String mealType,
    required String label,
    required double kcal,
    required double proteinG,
    required double carbsG,
    required double fatG,
  }) async {
    final synthetic = FoodsTableData(
      id: _uuid.v4(),
      source: 'admin',
      name: label.isEmpty ? 'Quick Add' : label,
      cookingMethod: 'quick',
      kcalPer100g: kcal,
      proteinPer100g: proteinG,
      carbsPer100g: carbsG,
      fatPer100g: fatG,
      fiberPer100g: 0,
      sodiumMgPer100g: 0,
      householdMeasuresJson: '[]',
      isFavorite: false,
      updatedAt: DateTime.now(),
    );
    await logFoodItem(
      loggedOn: loggedOn,
      mealType: mealType,
      food: synthetic,
      grams: 100,
    );
  }

  Future<void> copyDayToDate(String sourceDate, String targetDate) async {
    final srcLogs =
        await (db.select(db.mealLogsTable)..where(
              (t) =>
                  t.userId.equals(userId) &
                  t.loggedOn.equals(sourceDate) &
                  t.deletedAt.isNull(),
            ))
            .get();
    for (final log in srcLogs) {
      final items = await (db.select(
        db.mealItemsTable,
      )..where((t) => t.mealLogId.equals(log.id) & t.deletedAt.isNull())).get();
      for (final item in items) {
        await quickAddMacros(
          loggedOn: targetDate,
          mealType: log.mealType,
          label: item.foodNameSnapshot,
          kcal: item.kcal,
          proteinG: item.proteinG,
          carbsG: item.carbsG,
          fatG: item.fatG,
        );
      }
    }
  }

  Future<void> createCustomFood({
    required String name,
    required double kcalPer100g,
    required double proteinPer100g,
    required double carbsPer100g,
    required double fatPer100g,
    double servingGrams = 100,
    String cookingMethod = 'plain',
  }) async {
    final now = DateTime.now();
    final id = _uuid.v4();
    await db
        .into(db.customFoodsTable)
        .insert(
          CustomFoodsTableCompanion.insert(
            id: id,
            userId: userId,
            name: name.trim(),
            cookingMethod: Value(cookingMethod),
            kcalPer100g: kcalPer100g,
            proteinPer100g: Value(proteinPer100g),
            carbsPer100g: Value(carbsPer100g),
            fatPer100g: Value(fatPer100g),
            servingGrams: Value(servingGrams),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );
    await db
        .into(db.foodsTable)
        .insertOnConflictUpdate(
          FoodsTableCompanion.insert(
            id: id,
            source: 'admin',
            name: name.trim(),
            cookingMethod: Value(cookingMethod),
            kcalPer100g: kcalPer100g,
            proteinPer100g: proteinPer100g,
            carbsPer100g: carbsPer100g,
            fatPer100g: fatPer100g,
          ),
        );
  }

  Future<DailyNutritionTotals> getDailyTotals(String dateIso) async {
    final logs =
        await (db.select(db.mealLogsTable)..where(
              (t) =>
                  t.userId.equals(userId) &
                  t.loggedOn.equals(dateIso) &
                  t.deletedAt.isNull(),
            ))
            .get();
    final itemsByMeal = <String, List<MealItemsTableData>>{
      'breakfast': <MealItemsTableData>[],
      'lunch': <MealItemsTableData>[],
      'dinner': <MealItemsTableData>[],
      'snack': <MealItemsTableData>[],
    };

    var kcal = 0.0;
    var p = 0.0;
    var c = 0.0;
    var f = 0.0;
    var fiber = 0.0;
    var sodium = 0.0;

    for (final log in logs) {
      final items = await (db.select(
        db.mealItemsTable,
      )..where((t) => t.mealLogId.equals(log.id) & t.deletedAt.isNull())).get();
      itemsByMeal[log.mealType]?.addAll(items);
      for (final i in items) {
        kcal += i.kcal;
        p += i.proteinG;
        c += i.carbsG;
        f += i.fatG;
        fiber += i.fiberG;
        sodium += i.sodiumMg;
      }
    }

    return DailyNutritionTotals(
      kcal: kcal,
      proteinG: p,
      carbsG: c,
      fatG: f,
      fiberG: fiber,
      sodiumMg: sodium,
      itemsByMeal: itemsByMeal,
    );
  }

  Future<void> deleteMealItem(String id) async {
    final now = DateTime.now();
    await (db.update(db.mealItemsTable)..where((t) => t.id.equals(id))).write(
      MealItemsTableCompanion(deletedAt: Value(now), updatedAt: Value(now)),
    );
  }

  /// Best-effort local database match for photo-estimated food names.
  /// Calories and macros ALWAYS come from the matched database entry.
  Future<FoodsTableData?> matchEstimatedFood(
    String name,
    String cookingMethod,
  ) async {
    final all = await searchLocalFoods('');
    if (all.isEmpty) return null;
    final target = '${name.toLowerCase()} ${cookingMethod.toLowerCase()}';
    final words = target
        .split(RegExp(r'[^a-z0-9]+'))
        .where((w) => w.length >= 3)
        .toSet();

    FoodsTableData? best;
    var bestScore = -1;
    for (final f in all) {
      final hay = '${f.name.toLowerCase()} ${f.cookingMethod.toLowerCase()}';
      var score = 0;
      for (final w in words) {
        if (hay.contains(w)) score += 2;
      }
      if (cookingMethod.isNotEmpty &&
          f.cookingMethod.toLowerCase() == cookingMethod.toLowerCase()) {
        score += 3;
      }
      if (score > bestScore) {
        bestScore = score;
        best = f;
      }
    }
    return best;
  }
}
