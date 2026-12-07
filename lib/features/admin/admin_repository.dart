import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zuno/core/utils/app_bootstrap.dart';

final class AdminStatsSnapshot {
  const AdminStatsSnapshot({
    required this.usersByStatus,
    required this.dau,
    required this.wau,
    required this.mau,
    required this.storageBytes,
    required this.activeFoodPhotos,
    required this.aiProviders,
    required this.recentWorkoutsCount,
    required this.recentMealsCount,
  });

  final Map<String, int> usersByStatus;
  final int dau;
  final int wau;
  final int mau;
  final int storageBytes;
  final int activeFoodPhotos;
  final List<AdminProviderStat> aiProviders;
  final int recentWorkoutsCount;
  final int recentMealsCount;
}

final class AdminProviderStat {
  const AdminProviderStat({
    required this.provider,
    required this.total,
    required this.failures,
  });

  final String provider;
  final int total;
  final int failures;
}

final class AdminUserSummary {
  const AdminUserSummary({
    required this.id,
    required this.username,
    required this.name,
    required this.email,
    required this.status,
    required this.createdAt,
    this.rejectReason,
  });

  final String id;
  final String username;
  final String name;
  final String email;
  final String status;
  final DateTime createdAt;
  final String? rejectReason;
}

final class AdminAiControlConfig {
  const AdminAiControlConfig({
    required this.photoDailyCap,
    required this.chatDailyCap,
    required this.providerOrder,
    required this.aiEnabled,
  });

  final int photoDailyCap;
  final int chatDailyCap;
  final List<String> providerOrder;
  final bool aiEnabled;
}

final class AdminAuditEntry {
  const AdminAuditEntry({
    required this.id,
    required this.action,
    required this.targetType,
    required this.targetId,
    required this.createdAt,
  });

  final String id;
  final String action;
  final String targetType;
  final String targetId;
  final DateTime createdAt;
}

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  final env = ref.watch(appEnvProvider);
  return AdminRepository(isConfigured: env.isConfigured);
});

/// Strictly invokes admin SECURITY DEFINER RPCs and Edge Functions.
/// Never queries private user workout, meal, or chat tables directly.
final class AdminRepository {
  const AdminRepository({required this.isConfigured});

  final bool isConfigured;

  SupabaseClient get _client => Supabase.instance.client;

  Future<AdminStatsSnapshot> fetchStats() async {
    if (!isConfigured) {
      return const AdminStatsSnapshot(
        usersByStatus: <String, int>{'pending': 0, 'approved': 0},
        dau: 0,
        wau: 0,
        mau: 0,
        storageBytes: 0,
        activeFoodPhotos: 0,
        aiProviders: <AdminProviderStat>[],
        recentWorkoutsCount: 0,
        recentMealsCount: 0,
      );
    }

    final raw = await _client.rpc<Object?>('admin_stats');
    final map = (raw as Map<Object?, Object?>?) ?? <Object?, Object?>{};

    final statusRaw =
        (map['users_by_status'] as Map<Object?, Object?>?) ??
        <Object?, Object?>{};
    final usersByStatus = <String, int>{
      for (final e in statusRaw.entries)
        e.key.toString(): (e.value as num?)?.toInt() ?? 0,
    };

    final providersRaw = (map['ai_providers'] as List<Object?>?) ?? <Object?>[];
    final providers = <AdminProviderStat>[
      for (final item in providersRaw)
        if (item is Map<Object?, Object?>)
          AdminProviderStat(
            provider: item['provider']?.toString() ?? 'unknown',
            total: (item['total'] as num?)?.toInt() ?? 0,
            failures: (item['failures'] as num?)?.toInt() ?? 0,
          ),
    ];

    int sumDaily(Object? rawList) {
      if (rawList is! List<Object?>) return 0;
      var total = 0;
      for (final entry in rawList) {
        if (entry is Map<Object?, Object?>) {
          total += (entry['count'] as num?)?.toInt() ?? 0;
        }
      }
      return total;
    }

    return AdminStatsSnapshot(
      usersByStatus: usersByStatus,
      dau: (map['dau'] as num?)?.toInt() ?? 0,
      wau: (map['wau'] as num?)?.toInt() ?? 0,
      mau: (map['mau'] as num?)?.toInt() ?? 0,
      storageBytes: (map['storage_bytes'] as num?)?.toInt() ?? 0,
      activeFoodPhotos: (map['active_food_photos'] as num?)?.toInt() ?? 0,
      aiProviders: providers,
      recentWorkoutsCount: sumDaily(map['workouts_daily']),
      recentMealsCount: sumDaily(map['meals_daily']),
    );
  }

  Future<List<AdminUserSummary>> fetchPendingUsers() async {
    if (!isConfigured) return const <AdminUserSummary>[];
    final raw = await _client.rpc<List<Object?>>('admin_pending_users');
    return _parseUsers(raw, defaultStatus: 'pending');
  }

  Future<List<AdminUserSummary>> listUsers({
    String search = '',
    String? status,
  }) async {
    if (!isConfigured) return const <AdminUserSummary>[];
    final raw = await _client.rpc<List<Object?>>(
      'admin_list_users',
      params: <String, Object?>{'p_search': search, 'p_status': status},
    );
    return _parseUsers(raw);
  }

  Future<void> setUserStatus({
    required String userId,
    required String status,
    String? reason,
    bool sendEmail = false,
  }) async {
    if (!isConfigured) return;
    await _client.rpc<Object?>(
      'admin_set_user_status',
      params: <String, Object?>{
        'p_target_user_id': userId,
        'p_status': status,
        'p_reason': reason,
      },
    );
    if (sendEmail && (status == 'approved' || status == 'rejected')) {
      await _client.functions.invoke(
        'notify-decision',
        body: <String, Object?>{
          'user_id': userId,
          'decision': status,
          if (reason != null && reason.isNotEmpty) 'reason': reason,
        },
      );
    }
  }

  Future<void> bulkSetStatus({
    required List<String> userIds,
    required String status,
    String? reason,
  }) async {
    if (!isConfigured || userIds.isEmpty) return;
    await _client.rpc<Object?>(
      'admin_bulk_set_user_status',
      params: <String, Object?>{
        'p_target_user_ids': userIds,
        'p_status': status,
        'p_reason': reason,
      },
    );
    if (status == 'approved' || status == 'rejected') {
      for (final uid in userIds) {
        await _client.functions.invoke(
          'notify-decision',
          body: <String, Object?>{
            'user_id': uid,
            'decision': status,
            if (reason != null && reason.isNotEmpty) 'reason': reason,
          },
        );
      }
    }
  }

  Future<void> deleteUserAccount(String userId) async {
    if (!isConfigured) return;
    await _client.functions.invoke(
      'delete-account',
      body: <String, Object>{'target_user_id': userId, 'confirm': 'DELETE'},
    );
  }

  Future<AdminAiControlConfig> fetchOrUpdateAiControls({
    int? photoDailyCap,
    int? chatDailyCap,
    List<String>? providerOrder,
    bool? aiEnabled,
  }) async {
    if (!isConfigured) {
      return const AdminAiControlConfig(
        photoDailyCap: 5,
        chatDailyCap: 30,
        providerOrder: <String>['openrouter', 'groq', 'cloudflare'],
        aiEnabled: true,
      );
    }
    final raw = await _client.rpc<Object?>(
      'admin_ai_controls',
      params: <String, Object?>{
        'p_photo_daily_cap': photoDailyCap,
        'p_chat_daily_cap': chatDailyCap,
        'p_provider_order': providerOrder,
        'p_ai_enabled': aiEnabled,
      },
    );
    final map = (raw as Map<Object?, Object?>?) ?? <Object?, Object?>{};
    final orderRaw = (map['provider_order'] as List<Object?>?) ?? <Object?>[];
    return AdminAiControlConfig(
      photoDailyCap: (map['photo_daily_cap'] as num?)?.toInt() ?? 5,
      chatDailyCap: (map['chat_daily_cap'] as num?)?.toInt() ?? 30,
      providerOrder: orderRaw.map((e) => e.toString()).toList(),
      aiEnabled: (map['ai_enabled'] as bool?) ?? true,
    );
  }

  Future<List<AdminAuditEntry>> fetchAuditLog() async {
    if (!isConfigured) return const <AdminAuditEntry>[];
    final raw = await _client.rpc<List<Object?>>('admin_list_audit_log');
    return <AdminAuditEntry>[
      for (final item in raw)
        if (item is Map<Object?, Object?>)
          AdminAuditEntry(
            id: item['id']?.toString() ?? '',
            action: item['action']?.toString() ?? '',
            targetType: item['target_type']?.toString() ?? '',
            targetId: item['target_id']?.toString() ?? '',
            createdAt:
                DateTime.tryParse(item['created_at']?.toString() ?? '') ??
                DateTime.now(),
          ),
    ];
  }

  List<AdminUserSummary> _parseUsers(
    List<Object?> raw, {
    String? defaultStatus,
  }) {
    return <AdminUserSummary>[
      for (final item in raw)
        if (item is Map<Object?, Object?>)
          AdminUserSummary(
            id: item['id']?.toString() ?? '',
            username: item['username']?.toString() ?? '',
            name: item['name']?.toString() ?? '',
            email: item['email']?.toString() ?? '',
            status: item['status']?.toString() ?? defaultStatus ?? 'pending',
            rejectReason: item['reject_reason']?.toString(),
            createdAt:
                DateTime.tryParse(item['created_at']?.toString() ?? '') ??
                DateTime.now(),
          ),
    ];
  }
}
