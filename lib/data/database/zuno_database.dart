import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:zuno/data/database/db_key_store.dart';
import 'package:zuno/data/database/nutrition_tables.dart';
import 'package:zuno/data/database/workout_tables.dart';

part 'zuno_database.g.dart';

@DriftDatabase(
  tables: <Type>[
    UserSettingsTable,
    BodyMetricsTable,
    WeeklyCheckinsTable,
    ExercisesTable,
    PlansTable,
    PlanDaysTable,
    PlanExercisesTable,
    WorkoutSessionsTable,
    SessionExercisesTable,
    SetsTable,
    FoodsTable,
    CustomFoodsTable,
    MealLogsTable,
    MealItemsTable,
    ChatThreadsTable,
    ChatMessagesTable,
    SyncOutboxTable,
    SyncCursorTable,
  ],
)
class ZunoDatabase extends _$ZunoDatabase {
  ZunoDatabase(super.e);

  /// Opens the SQLCipher-encrypted on-device database (native hook configured
  /// in pubspec.yaml: `hooks.user_defines.sqlite3.source: sqlcipher`).
  factory ZunoDatabase.encrypted({DbKeyStore? keyStore}) {
    final store = keyStore ?? DbKeyStore();
    return ZunoDatabase(_openEncryptedConnection(store));
  }

  /// Opens an in-memory SQLite database for unit and offline tests.
  factory ZunoDatabase.inMemory() {
    return ZunoDatabase(NativeDatabase.memory());
  }

  @override
  int get schemaVersion => 1;

  Future<void> enqueueOutbox({
    required String targetTable,
    required String recordId,
    required String operation,
    required String payloadJson,
  }) async {
    await into(syncOutboxTable).insert(
      SyncOutboxTableCompanion.insert(
        targetTable: targetTable,
        recordId: recordId,
        operation: operation,
        payloadJson: payloadJson,
      ),
    );
  }

  Future<int> countPendingOutbox() async {
    final countExp = syncOutboxTable.seq.count();
    final query = selectOnly(syncOutboxTable)
      ..addColumns(<Expression<Object>>[countExp]);
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }

  Stream<int> watchPendingOutboxCount() {
    final countExp = syncOutboxTable.seq.count();
    final query = selectOnly(syncOutboxTable)
      ..addColumns(<Expression<Object>>[countExp]);
    return query.watchSingle().map((row) => row.read(countExp) ?? 0);
  }
}

LazyDatabase _openEncryptedConnection(DbKeyStore keyStore) {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'zuno_encrypted.db'));
    final keyHex = await keyStore.getOrCreateKeyHex();

    return NativeDatabase.createInBackground(
      file,
      setup: (rawDb) {
        rawDb.execute("PRAGMA key = \"x'$keyHex'\";");
        rawDb.execute('PRAGMA foreign_keys = ON;');
      },
    );
  });
}

final zunoDatabaseProvider = Provider<ZunoDatabase>((ref) {
  final db = ZunoDatabase.encrypted();
  ref.onDispose(db.close);
  return db;
});
