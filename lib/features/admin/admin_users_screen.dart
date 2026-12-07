import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/features/admin/admin_repository.dart';

final class AdminUsersScreen extends ConsumerStatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  ConsumerState<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

final class _AdminUsersScreenState extends ConsumerState<AdminUsersScreen> {
  final _searchCtrl = TextEditingController();
  String? _statusFilter;
  List<AdminUserSummary> _users = const <AdminUserSummary>[];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final res = await ref
        .read(adminRepositoryProvider)
        .listUsers(search: _searchCtrl.text.trim(), status: _statusFilter);
    if (mounted) {
      setState(() {
        _users = res;
        _loading = false;
      });
    }
  }

  Future<void> _toggleSuspend(AdminUserSummary user) async {
    final nextStatus = user.status == 'suspended' ? 'approved' : 'suspended';
    await ref
        .read(adminRepositoryProvider)
        .setUserStatus(userId: user.id, status: nextStatus);
    await _load();
  }

  Future<void> _confirmDelete(AdminUserSummary user) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('DELETE @${user.username}?'),
        content: const Text(
          'Removes all server data and account access permanently.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('CANCEL'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('DELETE'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(adminRepositoryProvider).deleteUserAccount(user.id);
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(ZunoSpacing.s16),
          child: Column(
            children: <Widget>[
              TextField(
                controller: _searchCtrl,
                onSubmitted: (_) => _load(),
                decoration: const InputDecoration(
                  labelText: 'SEARCH USERNAME, NAME, OR EMAIL',
                ),
              ),
              const SizedBox(height: ZunoSpacing.s8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: <Widget>[
                    for (final entry in <(String?, String)>[
                      (null, 'ALL'),
                      ('approved', 'APPROVED'),
                      ('pending', 'PENDING'),
                      ('suspended', 'SUSPENDED'),
                      ('rejected', 'REJECTED'),
                    ]) ...<Widget>[
                      ZunoButton(
                        label: entry.$2,
                        fullWidth: false,
                        variant: _statusFilter == entry.$1
                            ? ZunoButtonVariant.primary
                            : ZunoButtonVariant.secondary,
                        onPressed: () {
                          setState(() => _statusFilter = entry.$1);
                          _load();
                        },
                      ),
                      const SizedBox(width: ZunoSpacing.s8),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: _loading
              ? const Center(child: DotScanner())
              : _users.isEmpty
              ? Center(
                  child: Text(
                    'No users matched.',
                    style: ZunoTextStyles.bodyLarge(colors.textSecondary),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ZunoSpacing.s16,
                  ),
                  itemCount: _users.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: ZunoSpacing.s12),
                  itemBuilder: (context, index) {
                    final u = _users[index];
                    return ZunoCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Text(
                                '@${u.username}',
                                style: ZunoTextStyles.headingMedium(
                                  colors.text,
                                ),
                              ),
                              Text(
                                u.status.toUpperCase(),
                                style: ZunoTextStyles.labelMono(
                                  u.status == 'approved'
                                      ? colors.positive
                                      : colors.accentText,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: ZunoSpacing.s4),
                          Text(
                            '${u.name} / ${u.email}',
                            style: ZunoTextStyles.bodyMedium(
                              colors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: ZunoSpacing.s12),
                          Row(
                            children: <Widget>[
                              Expanded(
                                child: ZunoButton(
                                  label: u.status == 'suspended'
                                      ? 'UNSUSPEND'
                                      : 'SUSPEND',
                                  variant: ZunoButtonVariant.secondary,
                                  onPressed: () => _toggleSuspend(u),
                                ),
                              ),
                              const SizedBox(width: ZunoSpacing.s8),
                              Expanded(
                                child: ZunoButton(
                                  label: 'DELETE DATA',
                                  variant: ZunoButtonVariant.text,
                                  onPressed: () => _confirmDelete(u),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
