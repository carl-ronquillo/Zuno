import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/uno_mascot.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/coach_repository.dart';

/// AI Coach chat screen: Mascot Uno avatar, FAQ chips, permanent Drift text
/// history, 4000-character input cap, and plain-text safe output (no HTML).
final class CoachChatScreen extends ConsumerStatefulWidget {
  const CoachChatScreen({super.key});

  @override
  ConsumerState<CoachChatScreen> createState() => _CoachChatScreenState();
}

final class _CoachChatScreenState extends ConsumerState<CoachChatScreen> {
  static const List<String> _faqChips = <String>[
    'Why did my bench stall?',
    'How much protein should I eat?',
    'Fix my weekly split',
    'Do I need a deload?',
  ];

  final _inputCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  String? _threadId;
  List<ChatMessagesTableData> _messages = const <ChatMessagesTableData>[];
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _inputCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final repo = ref.read(coachRepositoryProvider);
    final tid = await repo.getOrCreateDefaultThread();
    final msgs = await repo.getMessages(tid);
    if (mounted) {
      setState(() {
        _threadId = tid;
        _messages = msgs;
      });
    }
  }

  Future<void> _send(String rawText) async {
    final text = rawText.trim();
    if (text.isEmpty || _sending || _threadId == null) return;
    _inputCtrl.clear();
    setState(() => _sending = true);
    try {
      await ref
          .read(coachRepositoryProvider)
          .sendCoachMessage(threadId: _threadId!, message: text);
      await _load();
      if (_scrollCtrl.hasClients) {
        await _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent + 120,
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
        );
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(ZunoSpacing.s16),
          child: Row(
            children: <Widget>[
              UnoMascot(
                expression: _sending
                    ? UnoExpression.thinking
                    : UnoExpression.idle,
                size: 48,
              ),
              const SizedBox(width: ZunoSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'COACH UNO',
                      style: ZunoTextStyles.headingLarge(colors.text),
                    ),
                    Text(
                      'Training and nutrition only. 30 messages/day cap. Estimates, not medical advice.',
                      style: ZunoTextStyles.labelMono(colors.textSecondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (_messages.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: ZunoSpacing.s16),
            child: Wrap(
              spacing: ZunoSpacing.s8,
              runSpacing: ZunoSpacing.s8,
              children: <Widget>[
                for (final q in _faqChips)
                  ZunoButton(
                    label: q,
                    fullWidth: false,
                    variant: ZunoButtonVariant.secondary,
                    onPressed: () => _send(q),
                  ),
              ],
            ),
          ),
        Expanded(
          child: ListView.separated(
            controller: _scrollCtrl,
            padding: const EdgeInsets.all(ZunoSpacing.s16),
            itemCount: _messages.length,
            separatorBuilder: (_, _) => const SizedBox(height: ZunoSpacing.s8),
            itemBuilder: (ctx, i) {
              final m = _messages[i];
              final isUser = m.role == 'user';
              return Align(
                alignment: isUser
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.sizeOf(ctx).width * 0.84,
                  ),
                  child: ZunoCard(
                    elevatedTone: isUser,
                    padding: const EdgeInsets.all(ZunoSpacing.s12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          isUser ? 'YOU' : 'UNO',
                          style: ZunoTextStyles.labelMono(
                            isUser ? colors.accentText : colors.positive,
                          ),
                        ),
                        const SizedBox(height: ZunoSpacing.s4),
                        // Render strictly via Text widget (no HTML/WebView).
                        Text(
                          m.content,
                          style: ZunoTextStyles.bodyMedium(colors.text),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.all(ZunoSpacing.s12),
          decoration: BoxDecoration(
            color: colors.surface1,
            border: Border(top: BorderSide(color: colors.line)),
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: TextField(
                  controller: _inputCtrl,
                  maxLength: 4000,
                  textInputAction: TextInputAction.send,
                  onSubmitted: _send,
                  decoration: const InputDecoration(
                    hintText: 'Ask about lifts, splits, or macros...',
                    counterText: '',
                  ),
                ),
              ),
              const SizedBox(width: ZunoSpacing.s8),
              ZunoButton(
                label: _sending ? '...' : 'SEND',
                fullWidth: false,
                onPressed: _sending ? null : () => _send(_inputCtrl.text),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
