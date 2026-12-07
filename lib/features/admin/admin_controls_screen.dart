import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/features/admin/admin_repository.dart';

final class AdminControlsScreen extends ConsumerStatefulWidget {
  const AdminControlsScreen({super.key});

  @override
  ConsumerState<AdminControlsScreen> createState() =>
      _AdminControlsScreenState();
}

final class _AdminControlsScreenState
    extends ConsumerState<AdminControlsScreen> {
  AdminAiControlConfig? _config;
  List<AdminAuditEntry> _audit = const <AdminAuditEntry>[];
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final repo = ref.read(adminRepositoryProvider);
    final cfg = await repo.fetchOrUpdateAiControls();
    final logs = await repo.fetchAuditLog();
    if (mounted) {
      setState(() {
        _config = cfg;
        _audit = logs;
        _loading = false;
      });
    }
  }

  Future<void> _save({
    int? photoCap,
    int? chatCap,
    List<String>? order,
    bool? enabled,
  }) async {
    setState(() => _saving = true);
    try {
      final updated = await ref
          .read(adminRepositoryProvider)
          .fetchOrUpdateAiControls(
            photoDailyCap: photoCap,
            chatDailyCap: chatCap,
            providerOrder: order,
            aiEnabled: enabled,
          );
      final logs = await ref.read(adminRepositoryProvider).fetchAuditLog();
      if (mounted) {
        setState(() {
          _config = updated;
          _audit = logs;
        });
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _cycleProviderOrder() {
    final cur =
        _config?.providerOrder ??
        const <String>['openrouter', 'groq', 'cloudflare'];
    if (cur.length < 2) return;
    final rotated = <String>[...cur.sublist(1), cur.first];
    _save(order: rotated);
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    if (_loading || _config == null) {
      return const Center(child: DotScanner());
    }
    final cfg = _config!;

    return ListView(
      padding: const EdgeInsets.all(ZunoSpacing.s16),
      children: <Widget>[
        Text('AI CONTROLS', style: ZunoTextStyles.headingLarge(colors.text)),
        const SizedBox(height: ZunoSpacing.s12),
        ZunoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    'AI KILL SWITCH',
                    style: ZunoTextStyles.labelMono(colors.text),
                  ),
                  ZunoButton(
                    label: cfg.aiEnabled ? 'ENABLED' : 'DISABLED',
                    fullWidth: false,
                    variant: cfg.aiEnabled
                        ? ZunoButtonVariant.primary
                        : ZunoButtonVariant.secondary,
                    onPressed: _saving
                        ? null
                        : () => _save(enabled: !cfg.aiEnabled),
                  ),
                ],
              ),
              const SizedBox(height: ZunoSpacing.s16),
              _CapRow(
                label: 'DAILY PHOTO CAP',
                value: cfg.photoDailyCap,
                onMinus: _saving || cfg.photoDailyCap <= 0
                    ? null
                    : () => _save(photoCap: cfg.photoDailyCap - 1),
                onPlus: _saving
                    ? null
                    : () => _save(photoCap: cfg.photoDailyCap + 1),
              ),
              const SizedBox(height: ZunoSpacing.s12),
              _CapRow(
                label: 'DAILY CHAT CAP',
                value: cfg.chatDailyCap,
                onMinus: _saving || cfg.chatDailyCap <= 0
                    ? null
                    : () => _save(chatCap: cfg.chatDailyCap - 5),
                onPlus: _saving
                    ? null
                    : () => _save(chatCap: cfg.chatDailyCap + 5),
              ),
              const SizedBox(height: ZunoSpacing.s16),
              Text(
                'PROVIDER ORDER',
                style: ZunoTextStyles.labelMono(colors.textSecondary),
              ),
              const SizedBox(height: ZunoSpacing.s4),
              Text(
                cfg.providerOrder.join(' -> ').toUpperCase(),
                style: ZunoTextStyles.bodyLarge(colors.text),
              ),
              const SizedBox(height: ZunoSpacing.s8),
              ZunoButton(
                label: 'ROTATE FALLBACK PRIORITY',
                variant: ZunoButtonVariant.secondary,
                onPressed: _saving ? null : _cycleProviderOrder,
              ),
            ],
          ),
        ),
        const SizedBox(height: ZunoSpacing.s24),
        Text('AUDIT LOG', style: ZunoTextStyles.headingLarge(colors.text)),
        const SizedBox(height: ZunoSpacing.s12),
        if (_audit.isEmpty)
          ZunoCard(
            child: Text(
              'No admin actions logged yet.',
              style: ZunoTextStyles.bodyMedium(colors.textSecondary),
            ),
          )
        else
          for (final log in _audit.take(25))
            Padding(
              padding: const EdgeInsets.only(bottom: ZunoSpacing.s8),
              child: ZunoCard(
                padding: const EdgeInsets.all(ZunoSpacing.s12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      log.action.toUpperCase(),
                      style: ZunoTextStyles.labelMono(colors.text),
                    ),
                    const SizedBox(height: ZunoSpacing.s4),
                    Text(
                      '${log.targetType} ${log.targetId}',
                      style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}

final class _CapRow extends StatelessWidget {
  const _CapRow({
    required this.label,
    required this.value,
    required this.onMinus,
    required this.onPlus,
  });

  final String label;
  final int value;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(label, style: ZunoTextStyles.labelMono(colors.text)),
        ),
        ZunoButton(
          label: '-',
          fullWidth: false,
          variant: ZunoButtonVariant.secondary,
          onPressed: onMinus,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: ZunoSpacing.s12),
          child: Text(
            '$value',
            style: ZunoTextStyles.displayMedium(colors.text),
          ),
        ),
        ZunoButton(
          label: '+',
          fullWidth: false,
          variant: ZunoButtonVariant.secondary,
          onPressed: onPlus,
        ),
      ],
    );
  }
}
