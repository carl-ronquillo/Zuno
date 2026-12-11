import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/motion/zuno_motion.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/uno_3d_companion.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/data/database/zuno_database.dart';
import 'package:zuno/data/repositories/coach_repository.dart';

/// Shared interactive Coach Uno chat panel used inside both the global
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
  final _inputCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  String? _threadId;
  List<ChatMessagesTableData> _messages = const <ChatMessagesTableData>[];
  bool _sending = false;
  bool _justReplied = false;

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
      _scrollToBottom();
    }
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

  Future<void> _send(String rawText) async {
    final text = rawText.trim();
    if (text.isEmpty || _sending || _threadId == null) return;
    _inputCtrl.clear();
    setState(() {
      _sending = true;
      _justReplied = false;
    });
    try {
      await ref
          .read(coachRepositoryProvider)
          .sendCoachMessage(threadId: _threadId!, message: text);
      await _load();
      if (mounted) {
        setState(() => _justReplied = true);
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final unoPose = _sending
        ? Uno3dPose.thinking
        : (_justReplied ? Uno3dPose.happy : Uno3dPose.idle);

    return Column(
      children: <Widget>[
        // Top Coach Uno header
        Container(
          padding: const EdgeInsets.fromLTRB(
            ZunoSpacing.s16,
            ZunoSpacing.s12,
            ZunoSpacing.s12,
            ZunoSpacing.s12,
          ),
          decoration: BoxDecoration(
            color: colors.surface1,
            border: Border(bottom: BorderSide(color: colors.line)),
          ),
          child: Row(
            children: <Widget>[
              Uno3dCompanion(pose: unoPose, size: 58),
              const SizedBox(width: ZunoSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Coach Uno',
                      style: ZunoTextStyles.headingLarge(colors.text),
                    ),
                    Text(
                      _sending
                          ? 'Thinking up your answer...'
                          : 'Ask about workouts, form, or meals',
                      style: ZunoTextStyles.bodyMedium(
                        _sending ? colors.accentText : colors.textSecondary,
                      ).copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
              if (widget.onClose != null)
                IconButton(
                  icon: Icon(Icons.close_rounded, color: colors.text),
                  tooltip: 'Close Coach Uno',
                  onPressed: widget.onClose,
                ),
            ],
          ),
        ),
        // Quick question chips (shown when empty or quick-accessible)
        if (_messages.isEmpty)
          Padding(
            padding: const EdgeInsets.all(ZunoSpacing.s16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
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
              separatorBuilder: (_, _) => const SizedBox(width: ZunoSpacing.s8),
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
            separatorBuilder: (_, _) => const SizedBox(height: ZunoSpacing.s12),
            itemBuilder: (ctx, i) {
              if (_sending && i == _messages.length) {
                return Row(
                  children: <Widget>[
                    const Uno3dCompanion(pose: Uno3dPose.thinking, size: 36),
                    const SizedBox(width: ZunoSpacing.s8),
                    ZunoCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      child: Text(
                        'Uno is thinking...',
                        style: ZunoTextStyles.bodyMedium(colors.textSecondary),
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
                          isUser ? 'You' : 'Coach Uno',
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
        // Input bar
        Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Container(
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
                children: <Widget>[
                  Expanded(
                    child: TextField(
                      controller: _inputCtrl,
                      maxLength: 4000,
                      textInputAction: TextInputAction.send,
                      onSubmitted: _send,
                      decoration: const InputDecoration(
                        hintText: 'Ask Uno anything...',
                        counterText: '',
                      ),
                    ),
                  ),
                  const SizedBox(width: ZunoSpacing.s8),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _sending ? null : () => _send(_inputCtrl.text),
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: _sending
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
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Global overlay that shows cute animated 3D Uno peeking from the right
/// screen edge across all user screens (including mid-workout!).
///
/// - Tap Uno -> slides open the Coach Uno side drawer without losing progress.
/// - Drag vertically -> move Uno out of the way of any button.
/// - Swipe right -> tuck Uno into a tiny edge pull-tab; tap tab to bring back.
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

  @override
  State<UnoSideCoachOverlay> createState() => _UnoSideCoachOverlayState();
}

final class _UnoSideCoachOverlayState extends State<UnoSideCoachOverlay> {
  bool _drawerOpen = false;
  bool _tucked = false;
  double _verticalFraction = 0.64;

  void _openDrawer() {
    HapticFeedback.lightImpact();
    setState(() {
      _drawerOpen = true;
      _tucked = false;
    });
  }

  void _closeDrawer() {
    setState(() => _drawerOpen = false);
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
    final topPos = (screen.height * _verticalFraction).clamp(
      110.0,
      (screen.height - 190.0).clamp(110.0, 800.0),
    );

    return Stack(
      children: <Widget>[
        widget.child,
        // Peeking 3D Coach Uno anchored on the right screen edge
        if (!_drawerOpen)
          Positioned(
            right: _tucked ? 0 : -4,
            top: topPos,
            child: GestureDetector(
              onVerticalDragUpdate: (details) {
                setState(() {
                  _verticalFraction =
                      ((topPos + details.delta.dy) / screen.height).clamp(
                        0.16,
                        0.76,
                      );
                });
              },
              onHorizontalDragEnd: (details) {
                final vx = details.primaryVelocity ?? 0;
                if (vx > 180) {
                  setState(() => _tucked = true);
                } else if (vx < -180) {
                  setState(() => _tucked = false);
                }
              },
              child: _tucked
                  ? GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => setState(() => _tucked = false),
                      child: Container(
                        width: 24,
                        height: 60,
                        decoration: BoxDecoration(
                          color: colors.surface2,
                          borderRadius: const BorderRadius.horizontal(
                            left: Radius.circular(14),
                          ),
                          border: Border.all(color: colors.line),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: colors.accent,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Icon(
                              Icons.chevron_left_rounded,
                              size: 16,
                              color: colors.textSecondary,
                            ),
                          ],
                        ),
                      ),
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        Uno3dCompanion(
                          key: const Key('uno_side_peek_button'),
                          pose: Uno3dPose.peek,
                          size: 82,
                          semanticLabel: 'Open Coach Uno chat',
                          onTap: _openDrawer,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: GestureDetector(
                            onTap: _openDrawer,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: colors.surface2.withValues(alpha: 0.94),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: colors.accent.withValues(alpha: 0.65),
                                ),
                              ),
                              child: Text(
                                'Ask Uno',
                                style: ZunoTextStyles.bodyMedium(
                                  colors.text,
                                ).copyWith(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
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
        // Slide-over Coach Uno drawer from the right side
        if (_drawerOpen)
          Positioned(
            top: 0,
            bottom: 0,
            right: 0,
            width: drawerWidth,
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 1.0, end: 0.0),
              duration: ZunoMotion.reduceMotionOf(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              builder: (context, offset, child) => Transform.translate(
                offset: Offset(offset * drawerWidth, 0),
                child: child,
              ),
              child: Material(
                color: colors.background,
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(22),
                ),
                clipBehavior: Clip.antiAlias,
                elevation: 16,
                child: SafeArea(
                  left: false,
                  bottom: false,
                  child: CoachChatPanel(
                    currentRoute: widget.currentRoute,
                    onClose: _closeDrawer,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
