import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/features/admin/admin_repository.dart';

final _pendingUsersProvider = FutureProvider<List<AdminUserSummary>>((ref) {
  return ref.watch(adminRepositoryProvider).fetchPendingUsers();
});

final class AdminApprovalsScreen extends ConsumerStatefulWidget {
  const AdminApprovalsScreen({super.key});

  @override
  ConsumerState<AdminApprovalsScreen> createState() =>
      _AdminApprovalsScreenState();
}

final class _AdminApprovalsScreenState
    extends ConsumerState<AdminApprovalsScreen> {
  final Set<String> _selected = <String>{};
  bool _busy = false;

  Future<void> _decideSingle(
    String userId,
    String status, {
    String? reason,
  }) async {
    setState(() => _busy = true);
    try {
      await ref
          .read(adminRepositoryProvider)
          .setUserStatus(
            userId: userId,
            status: status,
            reason: reason,
            sendEmail: true,
          );
      _selected.remove(userId);
      ref.invalidate(_pendingUsersProvider);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _bulkApprove() async {
    if (_selected.isEmpty) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(adminRepositoryProvider)
          .bulkSetStatus(userIds: _selected.toList(), status: 'approved');
      _selected.clear();
      ref.invalidate(_pendingUsersProvider);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _promptReject(AdminUserSummary user) async {
    final ctrl = TextEditingController();
    final reason = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('REJECT ${user.username.toUpperCase()}'),
        content: TextField(
          controller: ctrl,
          decoration: const InputDecoration(
            labelText: 'REASON (SHOWN TO USER)',
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('CANCEL'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: const Text('REJECT'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (reason != null) {
      await _decideSingle(user.id, 'rejected', reason: reason);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final pendingAsync = ref.watch(_pendingUsersProvider);

    return Column(
      children: <Widget>[
        if (_selected.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(ZunoSpacing.s16),
            child: ZunoButton(
              label: 'APPROVE SELECTED (${_selected.length})',
              onPressed: _busy ? null : _bulkApprove,
            ),
          ),
        Expanded(
          child: pendingAsync.when(
            loading: () => const Center(child: DotScanner()),
            error: (_, _) => Center(
              child: Text(
                'Could not load approval queue.',
                style: ZunoTextStyles.bodyMedium(colors.accentText),
              ),
            ),
            data: (users) {
              if (users.isEmpty) {
                return Center(
                  child: Text(
                    'Approval queue is clear.',
                    style: ZunoTextStyles.bodyLarge(colors.textSecondary),
                  ),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.all(ZunoSpacing.s16),
                itemCount: users.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: ZunoSpacing.s12),
                itemBuilder: (context, index) {
                  final u = users[index];
                  final checked = _selected.contains(u.id);
                  return ZunoCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => setState(() {
                            if (checked) {
                              _selected.remove(u.id);
                            } else {
                              _selected.add(u.id);
                            }
                          }),
                          child: Row(
                            children: <Widget>[
                              Container(
                                width: 18,
                                height: 18,
                                decoration: BoxDecoration(
                                  color: checked
                                      ? colors.accent
                                      : colors.surface2,
                                  borderRadius: ZunoRadius.smBorder,
                                  border: Border.all(color: colors.line),
                                ),
                              ),
                              const SizedBox(width: ZunoSpacing.s12),
                              Expanded(
                                child: Text(
                                  '${u.name} (@${u.username})',
                                  style: ZunoTextStyles.headingMedium(
                                    colors.text,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: ZunoSpacing.s4),
                        Text(
                          u.email,
                          style: ZunoTextStyles.labelMono(colors.textSecondary),
                        ),
                        const SizedBox(height: ZunoSpacing.s12),
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: ZunoButton(
                                label: 'APPROVE',
                                onPressed: _busy
                                    ? null
                                    : () => _decideSingle(u.id, 'approved'),
                              ),
                            ),
                            const SizedBox(width: ZunoSpacing.s8),
                            Expanded(
                              child: ZunoButton(
                                label: 'REJECT',
                                variant: ZunoButtonVariant.secondary,
                                onPressed: _busy
                                    ? null
                                    : () => _promptReject(u),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
