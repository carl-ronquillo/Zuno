import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/data/sync/sync_engine.dart';

/// Quiet dot-matrix sync status indicator shown in the top bar.
final class SyncStatusDot extends ConsumerWidget {
  const SyncStatusDot({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = ZunoColors.of(context);
    final status = ref.watch(syncEngineProvider);

    final (dotColor, label) = switch (status.phase) {
      SyncPhase.offline => (colors.caution, 'OFFLINE'),
      SyncPhase.syncing => (colors.accent, 'SYNC'),
      SyncPhase.pending => (colors.caution, '${status.pendingCount} Q'),
      SyncPhase.error => (colors.accent, 'RETRY'),
      SyncPhase.synced => (colors.positive, 'LOCAL'),
    };

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => ref.read(syncEngineProvider.notifier).flushOutbox(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: ZunoSpacing.s8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: ZunoSpacing.s4),
            Text(label, style: ZunoTextStyles.labelMono(colors.textSecondary)),
          ],
        ),
      ),
    );
  }
}
