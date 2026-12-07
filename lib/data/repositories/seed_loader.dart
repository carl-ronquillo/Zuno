import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';
import 'package:zuno/data/database/zuno_database.dart';

/// Loads bundled offline seed assets (150 exercises, 52 Filipino & gym foods)
/// into the local Drift database on first launch.
final class SeedLoader {
  SeedLoader(this._db);

  final ZunoDatabase _db;
  static const Uuid _uuid = Uuid();

  Future<void> ensureSeeded() async {
    await _seedExercisesIfEmpty();
    await _seedFoodsIfEmpty();
  }

  Future<void> _seedExercisesIfEmpty() async {
    final countExp = _db.exercisesTable.id.count();
    final countRow = await (_db.selectOnly(
      _db.exercisesTable,
    )..addColumns(<Expression<Object>>[countExp])).getSingle();
    if ((countRow.read(countExp) ?? 0) > 0) {
      return;
    }

    final raw = await rootBundle.loadString('assets/seed/exercises.json');
    final list = jsonDecode(raw) as List<Object?>;
    final companions = <ExercisesTableCompanion>[];

    for (final item in list) {
      if (item is! Map<String, Object?>) continue;
      final slug = item['slug']?.toString() ?? '';
      if (slug.isEmpty) continue;
      companions.add(
        ExercisesTableCompanion.insert(
          id: _uuid.v5(Namespace.url.value, 'zuno.ex.$slug'),
          slug: slug,
          name: item['name']?.toString() ?? slug,
          primaryMuscle: item['primary_muscle']?.toString() ?? 'chest',
          secondaryMusclesJson: Value(
            jsonEncode(item['secondary_muscles'] ?? <Object>[]),
          ),
          equipment: item['equipment']?.toString() ?? 'machine',
          movementType: item['movement_type']?.toString() ?? 'compound',
          defaultRepMin: Value((item['default_rep_min'] as num?)?.toInt() ?? 8),
          defaultRepMax: Value(
            (item['default_rep_max'] as num?)?.toInt() ?? 12,
          ),
          loadIncrementKg: Value(
            (item['load_increment_kg'] as num?)?.toDouble() ?? 2.5,
          ),
          cuesJson: Value(jsonEncode(item['cues'] ?? <Object>[])),
          commonMistakesJson: Value(
            jsonEncode(item['common_mistakes'] ?? <Object>[]),
          ),
          isMostKnown: Value((item['is_most_known'] as bool?) ?? false),
          isBestPick: Value((item['is_best_pick'] as bool?) ?? false),
          evidenceNote: Value(item['evidence_note']?.toString() ?? ''),
          traditionalNote: Value(item['traditional_note']?.toString() ?? ''),
          swapSlugsJson: Value(
            jsonEncode(item['swap_alternative_slugs'] ?? <Object>[]),
          ),
        ),
      );
    }

    await _db.batch((batch) {
      batch.insertAll(
        _db.exercisesTable,
        companions,
        mode: InsertMode.insertOrIgnore,
      );
    });
  }

  Future<void> _seedFoodsIfEmpty() async {
    final countExp = _db.foodsTable.id.count();
    final countRow = await (_db.selectOnly(
      _db.foodsTable,
    )..addColumns(<Expression<Object>>[countExp])).getSingle();
    if ((countRow.read(countExp) ?? 0) > 0) {
      return;
    }

    final raw = await rootBundle.loadString('assets/seed/filipino_foods.json');
    final list = jsonDecode(raw) as List<Object?>;
    final companions = <FoodsTableCompanion>[];

    for (final item in list) {
      if (item is! Map<String, Object?>) continue;
      final extId = item['external_id']?.toString() ?? '';
      if (extId.isEmpty) continue;
      companions.add(
        FoodsTableCompanion.insert(
          id: _uuid.v5(Namespace.url.value, 'zuno.food.$extId'),
          source: item['source']?.toString() ?? 'filipino_seed',
          externalId: Value(extId),
          name: item['name']?.toString() ?? extId,
          cookingMethod: Value(item['cooking_method']?.toString() ?? 'plain'),
          kcalPer100g: (item['kcal_per_100g'] as num?)?.toDouble() ?? 0,
          proteinPer100g: (item['protein_per_100g'] as num?)?.toDouble() ?? 0,
          carbsPer100g: (item['carbs_per_100g'] as num?)?.toDouble() ?? 0,
          fatPer100g: (item['fat_per_100g'] as num?)?.toDouble() ?? 0,
          fiberPer100g: Value(
            (item['fiber_per_100g'] as num?)?.toDouble() ?? 0,
          ),
          sodiumMgPer100g: Value(
            (item['sodium_mg_per_100g'] as num?)?.toDouble() ?? 0,
          ),
          householdMeasuresJson: Value(
            jsonEncode(item['household_measures'] ?? <Object>[]),
          ),
        ),
      );
    }

    await _db.batch((batch) {
      batch.insertAll(
        _db.foodsTable,
        companions,
        mode: InsertMode.insertOrIgnore,
      );
    });
  }
}
