import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/dot_matrix_painter.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/features/auth/auth_state.dart';

/// Displays Waiting for Approval, Rejected (with reason), or Suspended states.
final class AccountStatusScreen extends ConsumerWidget {
  const AccountStatusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = ZunoColors.of(context);
    final auth = ref.watch(authControllerProvider);

    final (badge, heading, body) = switch (auth.stage) {
      AuthStage.pendingApproval => (
        'STATUS: PENDING',
        'WAITING FOR APPROVAL',
        'Your email is verified. An admin must approve your account before data sync and logging unlock.',
      ),
      AuthStage.rejected => (
        'STATUS: REJECTED',
        'REGISTRATION NOT APPROVED',
        auth.rejectReason ?? 'Your registration was declined by the admin.',
      ),
      AuthStage.suspended => (
        'STATUS: SUSPENDED',
        'ACCOUNT SUSPENDED',
        'This account is suspended. Sync and login are disabled until an admin restores access.',
      ),
      _ => (
        'STATUS: CHECK',
        'ACCOUNT CHECK',
        'Sign in to check your account status.',
      ),
    };

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            const DotGridBackdrop(opacity: 0.05),
            Padding(
              padding: const EdgeInsets.all(ZunoSpacing.s24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const SizedBox(height: ZunoSpacing.s32),
                  Text(
                    badge,
                    style: ZunoTextStyles.labelMono(colors.accentText),
                  ),
                  const SizedBox(height: ZunoSpacing.s8),
                  Text(
                    heading,
                    style: ZunoTextStyles.headingLarge(colors.text),
                  ),
                  const SizedBox(height: ZunoSpacing.s16),
                  ZunoCard(
                    child: Text(
                      body,
                      style: ZunoTextStyles.bodyLarge(colors.text),
                    ),
                  ),
                  const Spacer(),
                  if (auth.stage == AuthStage.pendingApproval) ...<Widget>[
                    ZunoButton(
                      label: 'CHECK APPROVAL STATUS',
                      onPressed: () async {
                        final route = await ref
                            .read(authControllerProvider.notifier)
                            .refreshProfileStatus();
                        if (context.mounted) {
                          context.go(route);
                        }
                      },
                    ),
                    const SizedBox(height: ZunoSpacing.s12),
                  ],
                  ZunoButton(
                    label: 'SIGN OUT',
                    variant: ZunoButtonVariant.secondary,
                    onPressed: () async {
                      await ref.read(authControllerProvider.notifier).signOut();
                      if (context.mounted) {
                        context.go('/login');
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
