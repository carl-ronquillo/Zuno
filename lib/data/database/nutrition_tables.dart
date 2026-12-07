import 'package:drift/drift.dart';

/// Drift table definitions for nutrition, coach chat, and offline sync outbox.
class FoodsTable extends Table {
  TextColumn get id => text()();
  TextColumn get source => text()();
  TextColumn get externalId => text().nullable()();
  TextColumn get barcode => text().nullable()();
  TextColumn get name => text()();
  TextColumn get cookingMethod => text().withDefault(const Constant('plain'))();
  RealColumn get kcalPer100g => real()();
  RealColumn get proteinPer100g => real()();
  RealColumn get carbsPer100g => real()();
  RealColumn get fatPer100g => real()();
  RealColumn get fiberPer100g => real().withDefault(const Constant(0))();
  RealColumn get sodiumMgPer100g => real().withDefault(const Constant(0))();
  TextColumn get householdMeasuresJson =>
      text().withDefault(const Constant('[]'))();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class CustomFoodsTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get name => text()();
  TextColumn get cookingMethod => text().withDefault(const Constant('plain'))();
  RealColumn get kcalPer100g => real()();
  RealColumn get proteinPer100g => real().withDefault(const Constant(0))();
  RealColumn get carbsPer100g => real().withDefault(const Constant(0))();
  RealColumn get fatPer100g => real().withDefault(const Constant(0))();
  RealColumn get fiberPer100g => real().withDefault(const Constant(0))();
  RealColumn get sodiumMgPer100g => real().withDefault(const Constant(0))();
  RealColumn get servingGrams => real().withDefault(const Constant(100))();
  TextColumn get servingLabel =>
      text().withDefault(const Constant('1 serving'))();
  BoolColumn get isRecipe => boolean().withDefault(const Constant(false))();
  TextColumn get ingredientsJson => text().withDefault(const Constant('[]'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class MealLogsTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get loggedOn => text()(); // YYYY-MM-DD
  TextColumn get mealType => text()(); // breakfast, lunch, dinner, snack
  BoolColumn get isPhotoEstimate =>
      boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class MealItemsTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get mealLogId => text()();
  TextColumn get foodId => text().nullable()();
  TextColumn get customFoodId => text().nullable()();
  TextColumn get foodNameSnapshot => text()();
  RealColumn get grams => real()();
  RealColumn get kcal => real()();
  RealColumn get proteinG => real()();
  RealColumn get carbsG => real()();
  RealColumn get fatG => real()();
  RealColumn get fiberG => real().withDefault(const Constant(0))();
  RealColumn get sodiumMg => real().withDefault(const Constant(0))();
  TextColumn get confidence => text().nullable()();
  BoolColumn get isEstimate => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class ChatThreadsTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get title => text().withDefault(const Constant('Coach'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

class ChatMessagesTable extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get threadId => text()();
  TextColumn get role => text()();
  TextColumn get content => text()();
  TextColumn get provider => text().nullable()();
  TextColumn get modelId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Offline sync outbox queue (last-write-wins by updatedAt, soft deletes).
class SyncOutboxTable extends Table {
  IntColumn get seq => integer().autoIncrement()();
  TextColumn get targetTable => text()();
  TextColumn get recordId => text()();
  TextColumn get operation => text()(); // upsert, delete
  TextColumn get payloadJson => text()();
  DateTimeColumn get queuedAt => dateTime().withDefault(currentDateAndTime)();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
}

class SyncCursorTable extends Table {
  TextColumn get targetTable => text()();
  DateTimeColumn get lastSyncedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{targetTable};
}
