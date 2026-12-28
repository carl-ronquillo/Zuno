import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/uno_tv_mascot.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/coach_repository.dart';
import 'package:zuno/features/auth/auth_state.dart';

/// Holds the active Uno conversation thread for the current foreground app
/// session. Starts as `null` (brand-new empty chat) on app launch, every time
/// a user logs in, and whenever the user leaves the app so previous chats
/// move cleanly into Uno's Chat History with context-based titles.
final coachActiveThreadProvider =
    NotifierProvider<CoachActiveThreadController, String?>(
      CoachActiveThreadController.new,
    );

final class CoachActiveThreadController extends Notifier<String?> {
  @override
  String? build() {
    // Rebuilds to `null` (fresh empty chat) whenever the signed-in user changes.
    ref.watch(authControllerProvider.select((s) => s.userId));
    return null;
  }

  void selectThread(String? threadId) {
    state = threadId;
  }

  void startNewChat() {
    state = null;
  }

  void resetForNewSession() {
    if (state != null) {
      state = null;
    }
  }
}

/// Shared interactive Uno chat panel used inside both the global
/// slide-over side drawer and the standalone `/coach` screen.
final class CoachChatPanel extends ConsumerStatefulWidget {
  const CoachChatPanel({
    super.key,
    this.currentRoute = '/today',
    this.onClose,
  });

  final String currentRoute;
  final VoidCallback? onClose;

  @override
  ConsumerState<CoachChatPanel> createState() => _CoachChatPanelState();
}

final class _CoachChatPanelState extends ConsumerState<CoachChatPanel> {
  TextEditingController _inputCtrl = TextEditingController();
  FocusNode _inputFocusNode = FocusNode();
  final _scrollCtrl = ScrollController();
  int _inputGen = 0;
  bool _hasInputText = false;
  String _prevInputText = '';
  bool _restartingInput = false;
  String? _loadedThreadId;
  List<ChatMessagesTableData> _messages = const <ChatMessagesTableData>[];
  List<CoachThreadSummary> _historyThreads = const <CoachThreadSummary>[];
  bool _showHistory = false;
  bool _sending = false;
  bool _justReplied = false;
  static const Uuid _uuid = Uuid();

  List<String> get _quickPrompts {
    if (widget.currentRoute.startsWith('/workout')) {
      return const <String>[
        'Good swap if this machine is busy?',
        'How long should I rest between sets?',
        'Should I add weight on my next set?',
        'How do I keep good form when tired?',
      ];
    }
    if (widget.currentRoute.startsWith('/food')) {
      return const <String>[
        'Easy high-protein Filipino meals?',
        'How much protein should I eat daily?',
        'Quick post-workout snack ideas?',
        'How do I hit calories without feeling stuffed?',
      ];
    }
    return const <String>[
      'Why am I stuck on a lift?',
      'How much protein should I eat?',
      'Help me pick a weekly workout split',
      'Do I need a light recovery week?',
    ];
  }

  @override
  void initState() {
    super.initState();
    _attachInputListeners(_inputCtrl);
    _inputFocusNode.addListener(_onInputFocusChanged);
    _load();
  }

  @override
  void dispose() {
    _inputFocusNode.removeListener(_onInputFocusChanged);
    _inputFocusNode.dispose();
    _inputCtrl.removeListener(_onInputChanged);
    _inputCtrl.dispose();
    _scrollCtrl.dispose();
    // Flush Android IME client state when closing the chat drawer/screen.
    unawaited(SystemChannels.textInput.invokeMethod<void>('TextInput.clearClient'));
    super.dispose();
  }

  void _attachInputListeners(TextEditingController ctrl) {
    ctrl.addListener(_onInputChanged);
  }

  void _onInputFocusChanged() {
    if (_restartingInput) return;
    // When tapping back into an empty chatbox on Android, force-clear any
    // lingering IME composing buffer so previously deleted words like "hi"
    // can NEVER get prepended onto the next message.
    if (_inputFocusNode.hasFocus && _inputCtrl.text.isEmpty) {
      _inputCtrl.value = const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
        composing: TextRange.empty,
      );
    }
  }

  void _onInputChanged() {
    if (_restartingInput) return;
    final text = _inputCtrl.text;
    final wasNonEmpty = _prevInputText.isNotEmpty;
    _prevInputText = text;

    // Android keyboards (Samsung Keyboard / Gboard) keep deleted text like "hi"
    // in their native InputConnection cache even after Backspacing to empty.
    // Automatically restarting the TextField + FocusNode the instant the field
    // hits empty triggers InputMethodManager.restartInput() cleanly (identical
    // to tapping the clear button) so deleted words NEVER repeat on refocus!
    if (wasNonEmpty && text.isEmpty) {
      final keepFocus = _inputFocusNode.hasFocus;
      _restartInputConnection(keepFocus: keepFocus);
      return;
    }

    if (text.isEmpty && _inputCtrl.value.composing != TextRange.empty) {
      _inputCtrl.value = const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
        composing: TextRange.empty,
      );
    }
    final nextHasText = text.trim().isNotEmpty;
    if (nextHasText != _hasInputText && mounted) {
      setState(() => _hasInputText = nextHasText);
    }
  }

  void _restartInputConnection({required bool keepFocus}) {
    if (!mounted) return;
    _restartingInput = true;
    final oldCtrl = _inputCtrl;
    final oldNode = _inputFocusNode;
    oldCtrl.removeListener(_onInputChanged);
    oldNode.removeListener(_onInputFocusChanged);

    final nextCtrl = TextEditingController();
    final nextNode = FocusNode();
    nextCtrl.addListener(_onInputChanged);
    nextNode.addListener(_onInputFocusChanged);

    setState(() {
      _inputCtrl = nextCtrl;
      _inputFocusNode = nextNode;
      _hasInputText = false;
      _prevInputText = '';
      _inputGen++;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      oldCtrl.dispose();
      oldNode.dispose();
      _restartingInput = false;
      if (mounted && keepFocus) {
        _inputFocusNode.requestFocus();
      }
    });
  }

  Future<void> _load({String? explicitThreadId}) async {
    final repo = ref.read(coachRepositoryProvider);
    final activeId = explicitThreadId ?? ref.read(coachActiveThreadProvider);
    final history = await repo.listThreadsWithSummaries();
    final msgs = activeId != null
        ? await repo.getMessages(activeId)
        : const <ChatMessagesTableData>[];
    if (mounted) {
      setState(() {
        _loadedThreadId = activeId;
        _messages = msgs;
        _historyThreads = history;
      });
      if (msgs.isNotEmpty) {
        _scrollToBottom();
      }
    }
  }

  void _startNewChat() {
    unawaited(HapticFeedback.selectionClick());
    ref.read(coachActiveThreadProvider.notifier).startNewChat();
    setState(() {
      _showHistory = false;
      _loadedThreadId = null;
      _messages = const <ChatMessagesTableData>[];
      _justReplied = false;
    });
  }

  Future<void> _openHistoryThread(String threadId) async {
    unawaited(HapticFeedback.selectionClick());
    ref.read(coachActiveThreadProvider.notifier).selectThread(threadId);
    setState(() {
      _showHistory = false;
      _justReplied = false;
    });
    await _load(explicitThreadId: threadId);
  }

  Future<void> _deleteHistoryThread(CoachThreadSummary item) async {
    unawaited(HapticFeedback.lightImpact());
    await ref.read(coachRepositoryProvider).deleteThread(item.id);
    if (ref.read(coachActiveThreadProvider) == item.id) {
      ref.read(coachActiveThreadProvider.notifier).startNewChat();
    }
    await _load();
  }

  String _formatHistoryDate(DateTime dt) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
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

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent + 120,
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  void _clearDraft() {
    unawaited(HapticFeedback.selectionClick());
    _restartInputConnection(keepFocus: true);
  }

  Future<void> _send(String rawText) async {
    final text = rawText.trim();
    if (text.isEmpty || _sending) return;
    _inputFocusNode.unfocus();
    unawaited(
      SystemChannels.textInput.invokeMethod<void>('TextInput.clearClient'),
    );
    _restartInputConnection(keepFocus: false);

    // Lazily allocate a new thread ID on the first message of an empty chat so
    // untouched empty chats never clutter History.
    var threadId = ref.read(coachActiveThreadProvider);
    if (threadId == null) {
      threadId = _uuid.v4();
      ref.read(coachActiveThreadProvider.notifier).selectThread(threadId);
    }

    setState(() {
      _showHistory = false;
      _sending = true;
      _justReplied = false;
    });
    try {
      await ref
          .read(coachRepositoryProvider)
          .sendCoachMessage(threadId: threadId, message: text);
      await _load(explicitThreadId: threadId);
      if (mounted) {
        setState(() => _justReplied = true);
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeThreadId = ref.watch(coachActiveThreadProvider);
    if (activeThreadId != _loadedThreadId && !_sending) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_load(explicitThreadId: activeThreadId));
      });
    }

    final colors = ZunoColors.of(context);
    final unoPose = _sending
        ? UnoPose.thinking
        : (_justReplied ? UnoPose.happy : UnoPose.idle);

    return Column(
      children: <Widget>[
        // Top Uno header with History & New Chat buttons
        Container(
          padding: const EdgeInsets.fromLTRB(
            ZunoSpacing.s16,
            ZunoSpacing.s12,
            ZunoSpacing.s8,
            ZunoSpacing.s12,
          ),
          decoration: BoxDecoration(
            color: colors.surface1,
            border: Border(bottom: BorderSide(color: colors.line)),
          ),
          child: Row(
            children: <Widget>[
              UnoTvMascot(pose: unoPose, size: 54),
              const SizedBox(width: ZunoSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      _showHistory ? 'Chat History' : 'Uno',
                      style: ZunoTextStyles.headingLarge(colors.text),
                    ),
                    Text(
                      _showHistory
                          ? '${_historyThreads.length} saved ${_historyThreads.length == 1 ? 'chat' : 'chats'}'
                          : (_sending
                                ? 'Thinking up your answer...'
                                : 'Ask about workouts, form, or meals'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ZunoTextStyles.bodyMedium(
                        _sending ? colors.accentText : colors.textSecondary,
                      ).copyWith(fontSize: 12.5),
                    ),
                  ],
                ),
              ),
              if (!_showHistory && _messages.isNotEmpty)
                IconButton(
                  icon: Icon(
                    Icons.add_comment_outlined,
                    color: colors.text,
                    size: 21,
                  ),
                  tooltip: 'New chat',
                  onPressed: _startNewChat,
                ),
              Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  IconButton(
                    icon: Icon(
                      _showHistory
                          ? Icons.chat_bubble_outline_rounded
                          : Icons.history_rounded,
                      color: _showHistory ? colors.accent : colors.text,
                      size: 22,
                    ),
                    tooltip: _showHistory ? 'Back to chat' : 'Chat history',
                    onPressed: () {
                      unawaited(HapticFeedback.selectionClick());
                      setState(() => _showHistory = !_showHistory);
                      if (_showHistory) unawaited(_load());
                    },
                  ),
                  if (!_showHistory && _historyThreads.isNotEmpty)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: colors.accent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '${_historyThreads.length}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              if (widget.onClose != null)
                IconButton(
                  icon: Icon(Icons.close_rounded, color: colors.text),
                  tooltip: 'Close Uno',
                  onPressed: widget.onClose,
                ),
            ],
          ),
        ),

        // Inline Chat History view
        if (_showHistory)
          Expanded(
            child: Column(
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
                    onPressed: _startNewChat,
                  ),
                ),
                Expanded(
                  child: _historyThreads.isEmpty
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
                                  style: ZunoTextStyles.headingMedium(
                                    colors.text,
                                  ),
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
                          itemCount: _historyThreads.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: ZunoSpacing.s8),
                          itemBuilder: (_, i) {
                            final item = _historyThreads[i];
                            final isCurrent = item.id == activeThreadId;
                            return ZunoCard(
                              padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
                              onTap: () => _openHistoryThread(item.id),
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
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
                                          '${_formatHistoryDate(item.updatedAt)} • ${item.messageCount} ${item.messageCount == 1 ? 'msg' : 'msgs'}',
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
                                    onPressed: () => _deleteHistoryThread(item),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          )
        else ...<Widget>[
          // Empty-chat quick prompt view + 1-tap History shortcut when past chats exist
          if (_messages.isEmpty)
            Padding(
              padding: const EdgeInsets.all(ZunoSpacing.s16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  if (_historyThreads.isNotEmpty) ...<Widget>[
                    ZunoCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      onTap: () {
                        unawaited(HapticFeedback.selectionClick());
                        setState(() => _showHistory = true);
                      },
                      child: Row(
                        children: <Widget>[
                          Icon(
                            Icons.history_rounded,
                            size: 18,
                            color: colors.accent,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'View ${_historyThreads.length} past ${_historyThreads.length == 1 ? 'chat' : 'chats'} (${_historyThreads.first.title})',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: ZunoTextStyles.bodyMedium(colors.text)
                                  .copyWith(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 18,
                            color: colors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: ZunoSpacing.s12),
                  ],
                  Text(
                    'Quick questions',
                    style: ZunoTextStyles.bodyMedium(
                      colors.textSecondary,
                    ).copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: ZunoSpacing.s8),
                  Wrap(
                    spacing: ZunoSpacing.s8,
                    runSpacing: ZunoSpacing.s8,
                    children: <Widget>[
                      for (final q in _quickPrompts)
                        ZunoPillChip(
                          label: q,
                          selected: false,
                          onTap: () => _send(q),
                        ),
                    ],
                  ),
                ],
              ),
            )
          else
            SizedBox(
              height: 46,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: ZunoSpacing.s12,
                  vertical: ZunoSpacing.s4,
                ),
                itemCount: _quickPrompts.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: ZunoSpacing.s8),
                itemBuilder: (_, i) => ZunoPillChip(
                  label: _quickPrompts[i],
                  selected: false,
                  onTap: () => _send(_quickPrompts[i]),
                ),
              ),
            ),
          // Chat messages
          Expanded(
            child: ListView.separated(
              controller: _scrollCtrl,
              padding: const EdgeInsets.all(ZunoSpacing.s16),
              itemCount: _messages.length + (_sending ? 1 : 0),
              separatorBuilder: (_, _) =>
                  const SizedBox(height: ZunoSpacing.s12),
              itemBuilder: (ctx, i) {
                if (_sending && i == _messages.length) {
                  return Row(
                    children: <Widget>[
                      const UnoTvMascot(pose: UnoPose.thinking, size: 42),
                      const SizedBox(width: ZunoSpacing.s8),
                      ZunoCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        child: Text(
                          'Uno is thinking...',
                          style: ZunoTextStyles.bodyMedium(
                            colors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  );
                }
                final m = _messages[i];
                final isUser = m.role == 'user';
                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.sizeOf(ctx).width * 0.78,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(ZunoSpacing.s12),
                      decoration: BoxDecoration(
                        color: isUser
                            ? colors.accent.withValues(alpha: 0.14)
                            : colors.surface1,
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(16),
                          topRight: const Radius.circular(16),
                          bottomLeft: Radius.circular(isUser ? 16 : 4),
                          bottomRight: Radius.circular(isUser ? 4 : 16),
                        ),
                        border: Border.all(
                          color: isUser
                              ? colors.accent.withValues(alpha: 0.35)
                              : colors.line,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            isUser ? 'You' : 'Uno',
                            style: ZunoTextStyles.bodyMedium(
                              isUser ? colors.accentText : colors.positive,
                            ).copyWith(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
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
          // Input bar (Gboard composing-replay safe)
          Container(
            padding: const EdgeInsets.fromLTRB(
              ZunoSpacing.s12,
              ZunoSpacing.s8,
              ZunoSpacing.s12,
              ZunoSpacing.s12,
            ),
            decoration: BoxDecoration(
              color: colors.surface1,
              border: Border(top: BorderSide(color: colors.line)),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Expanded(
                    child: TextField(
                      key: ValueKey<int>(_inputGen),
                      controller: _inputCtrl,
                      focusNode: _inputFocusNode,
                      maxLength: 4000,
                      minLines: 1,
                      maxLines: 4,
                      autocorrect: false,
                      enableSuggestions: false,
                      enableIMEPersonalizedLearning: false,
                      smartDashesType: SmartDashesType.disabled,
                      smartQuotesType: SmartQuotesType.disabled,
                      spellCheckConfiguration:
                          const SpellCheckConfiguration.disabled(),
                      textCapitalization: TextCapitalization.sentences,
                      textInputAction: TextInputAction.send,
                      onSubmitted: _send,
                      decoration: InputDecoration(
                        hintText: 'Message Uno...',
                        counterText: '',
                        suffixIcon: _hasInputText
                            ? IconButton(
                                tooltip: 'Clear text',
                                icon: Icon(
                                  Icons.close_rounded,
                                  size: 18,
                                  color: colors.textSecondary,
                                ),
                                onPressed: _clearDraft,
                              )
                            : null,
                      ),
                    ),
                  ),
                  const SizedBox(width: ZunoSpacing.s8),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _sending ? null : () => _send(_inputCtrl.text),
                    child: AnimatedScale(
                      duration: const Duration(milliseconds: 140),
                      scale: _hasInputText && !_sending ? 1.0 : 0.94,
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: (_sending || !_hasInputText)
                              ? colors.accent.withValues(alpha: 0.45)
                              : colors.accent,
                          borderRadius: ZunoRadius.smBorder,
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.send_rounded,
                          color: colors.onAccent,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

enum UnoDockEdge { right, left, top, bottom }

/// Global overlay that shows interactive 2D TV-head Uno anywhere across the app:
/// - Drag freely anywhere on screen -> Uno rides along with "Wooo!" reactions.
/// - Shake or toss Uno hard -> Uno gets dizzy with spinning spiral eyes!
/// - Snap to Left, Right, Top, or Bottom edge -> unique edge-aware poses!
/// - Long-press Uno -> playful giggle reaction.
/// - Tap Uno or the speech bubble -> opens the Uno side chat drawer.
final class UnoSideCoachOverlay extends StatefulWidget {
  const UnoSideCoachOverlay({
    super.key,
    required this.child,
    required this.currentRoute,
  });

  final Widget child;
  final String currentRoute;

  static bool shouldShowForRoute(String route) {
    if (route.isEmpty || route == '/') return false;
    const hiddenPrefixes = <String>[
      '/login',
      '/register',
      '/otp',
      '/forgot-password',
      '/waiting-approval',
      '/account-status',
      '/onboarding',
      '/legal',
      '/admin',
      '/coach',
    ];
    for (final prefix in hiddenPrefixes) {
      if (route == prefix || route.startsWith('$prefix/')) {
        return false;
      }
    }
    return true;
  }

  /// Resolves which screen edge is closest to [center] inside [screen].
  static UnoDockEdge nearestEdge({
    required Offset center,
    required Size screen,
    double topInset = 72,
    double bottomInset = 92,
  }) {
    final distLeft = center.dx;
    final distRight = screen.width - center.dx;
    final distTop = (center.dy - topInset).abs();
    final distBottom = (screen.height - bottomInset - center.dy).abs();

    // Favor side edges slightly unless clearly dragged near top or bottom bar.
    if (distTop < 110 && distTop <= distLeft && distTop <= distRight) {
      return UnoDockEdge.top;
    }
    if (distBottom < 120 && distBottom <= distLeft && distBottom <= distRight) {
      return UnoDockEdge.bottom;
    }
    return distLeft < distRight ? UnoDockEdge.left : UnoDockEdge.right;
  }

  /// Returns true when drag travel, direction reversals (shaking), or fling speed
  /// crosses the playful dizzy threshold.
  static bool shouldTriggerDizzy({
    required double totalDragDistance,
    required int shakeReversals,
    required double flingSpeed,
  }) {
    return shakeReversals >= 4 ||
        totalDragDistance >= 540 ||
        flingSpeed >= 1350;
  }

  @override
  State<UnoSideCoachOverlay> createState() => _UnoSideCoachOverlayState();
}

final class _UnoSideCoachOverlayState extends State<UnoSideCoachOverlay>
    with SingleTickerProviderStateMixin {
  static const double _mascotSize = 84;

  late final AnimationController _snapCtrl;
  Animation<Offset>? _snapAnim;

  bool _drawerOpen = false;
  bool _initializedPos = false;
  UnoDockEdge _dockEdge = UnoDockEdge.right;
  Offset _position = Offset.zero; // top-left of mascot body

  bool _isDragging = false;
  Offset _dragTilt = Offset.zero;
  double _dragDistance = 0;
  int _shakeReversals = 0;
  double _lastDeltaX = 0;
  double _lastDeltaY = 0;

  bool _isDizzy = false;
  bool _isGiggling = false;
  bool _isSleepy = false;
  Timer? _moodTimer;
  Timer? _sleepTimer;

  @override
  void initState() {
    super.initState();
    _snapCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 340),
    )..addListener(() {
        final anim = _snapAnim;
        if (anim != null && mounted) {
          setState(() => _position = anim.value);
        }
      });
    _resetSleepTimer();
  }

  @override
  void dispose() {
    _moodTimer?.cancel();
    _sleepTimer?.cancel();
    _snapCtrl.dispose();
    super.dispose();
  }

  void _resetSleepTimer() {
    _sleepTimer?.cancel();
    if (_isSleepy && mounted) {
      setState(() => _isSleepy = false);
    }
    _sleepTimer = Timer(const Duration(seconds: 30), () {
      if (mounted && !_isDragging && !_drawerOpen && !_isDizzy && !_isGiggling) {
        setState(() => _isSleepy = true);
      }
    });
  }

  UnoPose get _activePose {
    if (_isDragging) return UnoPose.dragging;
    if (_isDizzy) return UnoPose.dizzy;
    if (_isGiggling) return UnoPose.giggle;
    if (_isSleepy) return UnoPose.sleepy;
    return switch (_dockEdge) {
      UnoDockEdge.right => UnoPose.peek,
      UnoDockEdge.left => UnoPose.dockedLeft,
      UnoDockEdge.top => UnoPose.dockedTop,
      UnoDockEdge.bottom => UnoPose.dockedBottom,
    };
  }

  String get _bubbleText {
    if (_isDragging) {
      if (_shakeReversals >= 3 || _dragDistance > 360) return 'Whoa slow down!';
      if (_dragTilt.distance > 0.72) return 'Wheeee!!';
      return 'Wooo!';
    }
    if (_isDizzy) return 'Whoa... dizzy!';
    if (_isGiggling) return 'Hehe! Stop!';
    if (_isSleepy) return 'zZz...';
    if (_dockEdge == UnoDockEdge.top) return 'Hanging out!';
    if (_dockEdge == UnoDockEdge.bottom) return 'Ready to lift?';
    if (widget.currentRoute.startsWith('/workout')) return 'Need help?';
    if (widget.currentRoute.startsWith('/food')) return 'Meal ideas?';
    return 'Ask Uno!';
  }

  Offset _clampedDockedPosition(UnoDockEdge edge, Offset current, Size screen) {
    final safeTop = MediaQuery.paddingOf(context).top + 54;
    final safeBottom =
        (screen.height - MediaQuery.paddingOf(context).bottom - 90 - _mascotSize)
            .clamp(safeTop + 40, screen.height - _mascotSize);
    final maxX = (screen.width - _mascotSize).clamp(0.0, screen.width);

    return switch (edge) {
      UnoDockEdge.right => Offset(
        screen.width - _mascotSize + 14,
        current.dy.clamp(safeTop + 26, safeBottom - 16),
      ),
      UnoDockEdge.left => Offset(
        -14,
        current.dy.clamp(safeTop + 26, safeBottom - 16),
      ),
      UnoDockEdge.top => Offset(
        current.dx.clamp(24.0, (maxX - 24.0).clamp(24.0, maxX)),
        safeTop - 16,
      ),
      UnoDockEdge.bottom => Offset(
        current.dx.clamp(24.0, (maxX - 24.0).clamp(24.0, maxX)),
        safeBottom + 6,
      ),
    };
  }

  void _onPanStart(DragStartDetails details) {
    _snapCtrl.stop();
    _moodTimer?.cancel();
    _resetSleepTimer();
    unawaited(HapticFeedback.lightImpact());
    setState(() {
      _isDragging = true;
      _isDizzy = false;
      _isGiggling = false;
      _dragDistance = 0;
      _shakeReversals = 0;
      _lastDeltaX = 0;
      _lastDeltaY = 0;
      _dragTilt = Offset.zero;
    });
  }

  void _onPanUpdate(DragUpdateDetails details, Size screen) {
    final dx = details.delta.dx;
    final dy = details.delta.dy;
    final stepDist = details.delta.distance;

    if ((dx.abs() > 4 && _lastDeltaX.abs() > 4 && dx.sign != _lastDeltaX.sign) ||
        (dy.abs() > 4 && _lastDeltaY.abs() > 4 && dy.sign != _lastDeltaY.sign)) {
      _shakeReversals++;
    }
    if (dx.abs() > 3) _lastDeltaX = dx;
    if (dy.abs() > 3) _lastDeltaY = dy;
    _dragDistance += stepDist;

    final nextX = (_position.dx + dx).clamp(-18.0, screen.width - _mascotSize + 18);
    final nextY = (_position.dy + dy).clamp(24.0, screen.height - _mascotSize - 24);

    setState(() {
      _position = Offset(nextX, nextY);
      _dragTilt = Offset(
        (dx / 18.0).clamp(-1.0, 1.0),
        (dy / 18.0).clamp(-1.0, 1.0),
      );
    });
  }

  void _onPanEnd(DragEndDetails details, Size screen) {
    final vel = details.velocity.pixelsPerSecond;
    final flingSpeed = vel.distance;
    final projectedCenter = Offset(
      (_position.dx + _mascotSize * 0.5 + vel.dx * 0.12).clamp(0.0, screen.width),
      (_position.dy + _mascotSize * 0.5 + vel.dy * 0.12).clamp(0.0, screen.height),
    );
    final edge = UnoSideCoachOverlay.nearestEdge(
      center: projectedCenter,
      screen: screen,
    );
    final target = _clampedDockedPosition(
      edge,
      Offset(
        projectedCenter.dx - _mascotSize * 0.5,
        projectedCenter.dy - _mascotSize * 0.5,
      ),
      screen,
    );

    final triggerDizzy = UnoSideCoachOverlay.shouldTriggerDizzy(
      totalDragDistance: _dragDistance,
      shakeReversals: _shakeReversals,
      flingSpeed: flingSpeed,
    );

    setState(() {
      _isDragging = false;
      _dragTilt = Offset.zero;
      _dockEdge = edge;
      _isDizzy = triggerDizzy;
    });

    if (triggerDizzy) {
      unawaited(HapticFeedback.heavyImpact());
      _moodTimer?.cancel();
      _moodTimer = Timer(const Duration(milliseconds: 3600), () {
        if (mounted) setState(() => _isDizzy = false);
      });
    } else {
      unawaited(HapticFeedback.selectionClick());
    }

    _snapAnim = Tween<Offset>(begin: _position, end: target).animate(
      CurvedAnimation(parent: _snapCtrl, curve: Curves.easeOutBack),
    );
    _snapCtrl
      ..reset()
      ..forward();
    _resetSleepTimer();
  }

  void _onLongPress() {
    if (_isDragging) return;
    _resetSleepTimer();
    unawaited(HapticFeedback.mediumImpact());
    _moodTimer?.cancel();
    setState(() {
      _isDizzy = false;
      _isGiggling = true;
    });
    _moodTimer = Timer(const Duration(milliseconds: 2200), () {
      if (mounted) setState(() => _isGiggling = false);
    });
  }

  void _openDrawer() {
    _resetSleepTimer();
    unawaited(HapticFeedback.lightImpact());
    setState(() {
      _drawerOpen = true;
      _isSleepy = false;
    });
  }

  void _closeDrawer() {
    setState(() => _drawerOpen = false);
    _resetSleepTimer();
  }

  @override
  Widget build(BuildContext context) {
    final visible = UnoSideCoachOverlay.shouldShowForRoute(widget.currentRoute);
    if (!visible) {
      return widget.child;
    }

    final colors = ZunoColors.of(context);
    final screen = MediaQuery.sizeOf(context);
    final drawerWidth = (screen.width * 0.90).clamp(280.0, 420.0);

    if (!_initializedPos && screen.width > 0 && screen.height > 0) {
      _initializedPos = true;
      _position = _clampedDockedPosition(
        UnoDockEdge.right,
        Offset(screen.width, screen.height * 0.62),
        screen,
      );
    }

    // Adaptive speech bubble positioning around Uno's head so it never clips!
    final bubbleBelow = !_isDragging && _dockEdge == UnoDockEdge.top;
    final bubbleTail = _isDragging
        ? UnoBubbleTail.bottomCenter
        : switch (_dockEdge) {
            UnoDockEdge.right => UnoBubbleTail.bottomRight,
            UnoDockEdge.left => UnoBubbleTail.bottomLeft,
            UnoDockEdge.top => UnoBubbleTail.topCenter,
            UnoDockEdge.bottom => UnoBubbleTail.bottomCenter,
          };

    final bubbleWidget = UnoSpeechBubble(
      text: _bubbleText,
      tailDirection: bubbleTail,
      onTap: _openDrawer,
    );

    final mascotWidget = UnoTvMascot(
      key: const Key('uno_side_peek_button'),
      pose: _activePose,
      dragTilt: _dragTilt,
      size: _mascotSize,
      semanticLabel: 'Open Uno chat',
      onTap: _openDrawer,
    );

    // Position the bubble relative to Uno's current screen coordinates
    final double bubbleTop = bubbleBelow
        ? _position.dy + _mascotSize + 2
        : math.max(MediaQuery.paddingOf(context).top + 8, _position.dy - 32);
    final double? bubbleLeft = (!_isDragging && _dockEdge == UnoDockEdge.right)
        ? null
        : (!_isDragging && _dockEdge == UnoDockEdge.left)
        ? 18
        : (_position.dx - 16).clamp(12.0, (screen.width - 148).clamp(12.0, screen.width));
    final double? bubbleRight = (!_isDragging && _dockEdge == UnoDockEdge.right)
        ? 18
        : null;

    return Stack(
      children: <Widget>[
        widget.child,
        // Floating adaptive speech bubble around Uno's head
        if (!_drawerOpen)
          Positioned(
            top: bubbleTop,
            left: bubbleLeft,
            right: bubbleRight,
            child: IgnorePointer(
              ignoring: _isDragging,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 160),
                child: KeyedSubtree(
                  key: ValueKey<String>(_bubbleText),
                  child: bubbleWidget,
                ),
              ),
            ),
          ),
        // Free-roaming draggable 2D TV-head Uno
        if (!_drawerOpen)
          Positioned(
            left: _position.dx,
            top: _position.dy,
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onPanStart: _onPanStart,
              onPanUpdate: (d) => _onPanUpdate(d, screen),
              onPanEnd: (d) => _onPanEnd(d, screen),
              onLongPress: _onLongPress,
              child: mascotWidget,
            ),
          ),
        // Dimmed backdrop scrim when side chat drawer is open
        if (_drawerOpen)
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _closeDrawer,
              child: ColoredBox(
                color: Colors.black.withValues(alpha: 0.55),
              ),
            ),
          ),
        // Slide-over Uno drawer
        if (_drawerOpen)
          Positioned(
            top: 0,
            bottom: 0,
            right: _dockEdge == UnoDockEdge.left ? null : 0,
            left: _dockEdge == UnoDockEdge.left ? 0 : null,
            width: drawerWidth,
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 1.0, end: 0.0),
              duration: ZunoMotion.reduceMotionOf(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              builder: (context, offset, child) {
                final dir = _dockEdge == UnoDockEdge.left ? -1.0 : 1.0;
                return Transform.translate(
                  offset: Offset(dir * offset * drawerWidth, 0),
                  child: child,
                );
              },
              child: Material(
                color: colors.background,
                borderRadius: BorderRadius.horizontal(
                  left: _dockEdge == UnoDockEdge.left
                      ? Radius.zero
                      : const Radius.circular(22),
                  right: _dockEdge == UnoDockEdge.left
                      ? const Radius.circular(22)
                      : Radius.zero,
                ),
                clipBehavior: Clip.antiAlias,
                elevation: 16,
                child: Scaffold(
                  backgroundColor: colors.background,
                  resizeToAvoidBottomInset: true,
                  body: SafeArea(
                    left: _dockEdge == UnoDockEdge.left,
                    right: _dockEdge != UnoDockEdge.left,
                    bottom: false,
                    child: CoachChatPanel(
                      currentRoute: widget.currentRoute,
                      onClose: _closeDrawer,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
