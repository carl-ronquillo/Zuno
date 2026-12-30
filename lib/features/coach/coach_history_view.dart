import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/domain/coach_title_generator.dart';

/// Inline Chat History panel rendered inside Uno's chat sheet/screen.
/// Lists saved non-empty conversations with context titles, previews, and
/// friendly timestamps.
final class CoachHistoryView extends StatelessWidget {
  const CoachHistoryView({
    super.key,
    required this.threads,
    required this.activeThreadId,
    required this.onNewChat,
    required this.onOpenThread,
    required this.onDeleteThread,
  });

  final List<CoachThreadSummary> threads;
  final String? activeThreadId;
  final VoidCallback onNewChat;
  final ValueChanged<String> onOpenThread;
  final ValueChanged<CoachThreadSummary> onDeleteThread;

  static String formatTimestamp(DateTime dt, {DateTime? now}) {
    final ref = now ?? DateTime.now();
    final today = DateTime(ref.year, ref.month, ref.day);
    final target = DateTime(dt.year, dt.month, dt.day);
    final diffDays = today.difference(target).inDays;
    final hour12 = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final min = dt.minute.toString().padLeft(2, '0');
    final ampm = dt.hour >= 12 ? 'PM' : 'AM';
    if (diffDays == 0) return 'Today, $hour12:$min $ampm';
    if (diffDays == 1) return 'Yesterday, $hour12:$min $ampm';
    const months = <String>[
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[dt.month - 1]} ${dt.day}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(
            ZunoSpacing.s16,
            ZunoSpacing.s12,
            ZunoSpacing.s16,
            ZunoSpacing.s8,
          ),
          child: ZunoButton(
            label: 'Start New Empty Chat',
            icon: Icons.add_comment_rounded,
            compact: true,
            onPressed: onNewChat,
          ),
        ),
        Expanded(
          child: threads.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(ZunoSpacing.s24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(
                          Icons.history_rounded,
                          size: 40,
                          color: colors.textSecondary,
                        ),
                        const SizedBox(height: ZunoSpacing.s12),
                        Text(
                          'No past chats yet',
                          style: ZunoTextStyles.headingMedium(colors.text),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Your conversations with Uno will automatically be saved here with a title when you leave the app.',
                          textAlign: TextAlign.center,
                          style: ZunoTextStyles.bodyMedium(
                            colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(ZunoSpacing.s16),
                  itemCount: threads.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: ZunoSpacing.s8),
                  itemBuilder: (_, i) {
                    final item = threads[i];
                    final isCurrent = item.id == activeThreadId;
                    return ZunoCard(
                      padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
                      onTap: () => onOpenThread(item.id),
                      child: Row(
                        children: <Widget>[
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: isCurrent
                                  ? colors.accent.withValues(alpha: 0.16)
                                  : colors.surface2,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.chat_bubble_outline_rounded,
                              size: 18,
                              color: isCurrent
                                  ? colors.accent
                                  : colors.textSecondary,
                            ),
                          ),
                          const SizedBox(width: ZunoSpacing.s12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  item.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: ZunoTextStyles.headingMedium(
                                    colors.text,
                                  ).copyWith(fontSize: 14.5),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  item.lastMessagePreview,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: ZunoTextStyles.bodyMedium(
                                    colors.textSecondary,
                                  ).copyWith(fontSize: 12.5),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${formatTimestamp(item.updatedAt)} • ${item.messageCount} ${item.messageCount == 1 ? 'msg' : 'msgs'}',
                                  style: ZunoTextStyles.labelMono(
                                    colors.textSecondary,
                                  ).copyWith(fontSize: 10.5),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.delete_outline_rounded,
                              size: 19,
                              color: colors.textSecondary,
                            ),
                            tooltip: 'Delete chat',
                            onPressed: () => onDeleteThread(item),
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
