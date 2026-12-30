import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;
import 'package:zuno/core/utils/app_bootstrap.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/features/auth/auth_state.dart';

enum SyncPhase { offline, synced, pending, syncing, error }

final class SyncStatus {
  const SyncStatus({
    required this.phase,
    required this.pendingCount,
    this.lastSyncedAt,
  });

  final SyncPhase phase;
  final int pendingCount;
  final DateTime? lastSyncedAt;
}

final syncEngineProvider = NotifierProvider<SyncEngine, SyncStatus>(
  SyncEngine.new,
);

/// Outbox-driven offline-first sync engine:
/// - Drift is always the local source of truth.
/// - Local edits queue in [SyncOutboxTable].
/// - Last-write-wins by updated_at; deletes are soft via deleted_at.
class SyncEngine extends Notifier<SyncStatus> {
  StreamSubscription<List<ConnectivityResult>>? _connSub;
  StreamSubscription<int>? _outboxSub;
  bool _isOnline = true;
  bool _isRunning = false;

  static const Set<String> _allowedRemoteTables = <String>{
    'user_settings',
    'body_metrics',
    'weekly_checkins',
    'plans',
    'plan_days',
    'plan_exercises',
    'workout_sessions',
    'session_exercises',
    'sets',
    'custom_foods',
    'meal_logs',
    'meal_items',
    'chat_threads',
    'chat_messages',
  };

  @override
  SyncStatus build() {
    final db = ref.watch(zunoDatabaseProvider);

    ref.listen<AuthState>(authControllerProvider, (prev, next) {
      if (next.stage == AuthStage.authenticatedUser && _isOnline) {
        unawaited(flushOutbox());
      }
    });

    _outboxSub?.cancel();
    _outboxSub = db.watchPendingOutboxCount().listen((count) {
      state = SyncStatus(
        phase: _derivePhase(count),
        pendingCount: count,
        lastSyncedAt: state.lastSyncedAt,
      );
      if (count > 0 && _isOnline) {
        unawaited(flushOutbox());
      }
    });

    _connSub?.cancel();
    try {
      final connectivity = Connectivity();
      unawaited(
        connectivity
            .checkConnectivity()
            .then((results) {
              _isOnline = results.any((r) => r != ConnectivityResult.none);
              if (_isOnline) {
                unawaited(flushOutbox());
              } else {
                state = SyncStatus(
                  phase: SyncPhase.offline,
                  pendingCount: state.pendingCount,
                  lastSyncedAt: state.lastSyncedAt,
                );
              }
            })
            .catchError((_) {}),
      );
      _connSub = connectivity.onConnectivityChanged.listen((results) {
        _isOnline = results.any((r) => r != ConnectivityResult.none);
        if (_isOnline) {
          unawaited(flushOutbox());
        } else {
          state = SyncStatus(
            phase: SyncPhase.offline,
            pendingCount: state.pendingCount,
            lastSyncedAt: state.lastSyncedAt,
          );
        }
      });
    } catch (_) {
      // Platform channel unavailable in headless tests; default to offline-safe.
    }

    ref.onDispose(() {
      unawaited(_connSub?.cancel() ?? Future<void>.value());
      unawaited(_outboxSub?.cancel() ?? Future<void>.value());
    });

    return const SyncStatus(phase: SyncPhase.synced, pendingCount: 0);
  }

  SyncPhase _derivePhase(int count) {
    if (!_isOnline) return SyncPhase.offline;
    if (_isRunning) return SyncPhase.syncing;
    return count > 0 ? SyncPhase.pending : SyncPhase.synced;
  }

  /// Flushes queued outbox entries to Supabase when online & authenticated.
  Future<void> flushOutbox() async {
    if (_isRunning || !_isOnline) return;

    final env = ref.read(appEnvProvider);
    final auth = ref.read(authControllerProvider);
    if (!env.isConfigured || auth.stage != AuthStage.authenticatedUser) {
      return;
    }

    SupabaseClient client;
    try {
      client = Supabase.instance.client;
      if (client.auth.currentSession == null) return;
    } catch (_) {
      return;
    }

    final db = ref.read(zunoDatabaseProvider);
    final rows =
        await (db.select(db.syncOutboxTable)
              ..orderBy([(t) => OrderingTerm.asc(t.seq)])
              ..limit(50))
            .get();

    if (rows.isEmpty) {
      state = SyncStatus(
        phase: SyncPhase.synced,
        pendingCount: 0,
        lastSyncedAt: DateTime.now(),
      );
      return;
    }

    _isRunning = true;
    state = SyncStatus(
      phase: SyncPhase.syncing,
      pendingCount: rows.length,
      lastSyncedAt: state.lastSyncedAt,
    );

    try {
      for (final row in rows) {
        if (!_allowedRemoteTables.contains(row.targetTable)) {
          await (db.delete(
            db.syncOutboxTable,
          )..where((t) => t.seq.equals(row.seq))).go();
          continue;
        }
        try {
          final raw = jsonDecode(row.payloadJson) as Map<String, Object?>;
          final payload = Map<String, Object?>.of(raw);
          if (row.targetTable == 'user_settings') {
            payload.remove('id');
            await client
                .from('user_settings')
                .upsert(payload, onConflict: 'user_id');
          } else {
            await client.from(row.targetTable).upsert(payload);
          }
          await (db.delete(
            db.syncOutboxTable,
          )..where((t) => t.seq.equals(row.seq))).go();
        } on PostgrestException catch (err) {
          final msg = err.message.toLowerCase();
          if (msg.contains('jwt') || err.code == 'PGRST301') {
            try {
              await client.auth.refreshSession();
            } catch (_) {}
            break;
          }
          if (row.retryCount + 1 >= 5) {
            // Quarantine poisoned rows so they never block newer sync items.
            await (db.delete(
              db.syncOutboxTable,
            )..where((t) => t.seq.equals(row.seq))).go();
            continue;
          }
          await (db.update(
            db.syncOutboxTable,
          )..where((t) => t.seq.equals(row.seq))).write(
            SyncOutboxTableCompanion(
              retryCount: Value(row.retryCount + 1),
              lastError: Value(
                err.message.substring(0, err.message.length.clamp(0, 200)),
              ),
            ),
          );
          continue;
        } catch (err) {
          await (db.update(
            db.syncOutboxTable,
          )..where((t) => t.seq.equals(row.seq))).write(
            SyncOutboxTableCompanion(
              retryCount: Value(row.retryCount + 1),
              lastError: Value(
                err.toString().substring(
                  0,
                  err.toString().length.clamp(0, 200),
                ),
              ),
            ),
          );
          break;
        }
      }
    } finally {
      _isRunning = false;
      final remaining = await db.countPendingOutbox();
      state = SyncStatus(
        phase: _derivePhase(remaining),
        pendingCount: remaining,
        lastSyncedAt: remaining == 0 ? DateTime.now() : state.lastSyncedAt,
      );
    }
  }
}
