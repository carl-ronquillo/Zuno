import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/utils/app_bootstrap.dart';
import 'package:zuno/core/widgets/dot_matrix_painter.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/features/auth/auth_state.dart';

final class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

final class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _rememberMe = true;
  bool _obscure = true;

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final route = await ref
        .read(authControllerProvider.notifier)
        .signIn(
          username: _usernameCtrl.text,
          password: _passwordCtrl.text,
          rememberMe: _rememberMe,
        );
    if (route != null && mounted) {
      context.go(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final auth = ref.watch(authControllerProvider);
    final env = ref.watch(appEnvProvider);

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            const DotGridBackdrop(opacity: 0.05),
            ListView(
              padding: const EdgeInsets.all(ZunoSpacing.s24),
              children: <Widget>[
                const SizedBox(height: ZunoSpacing.s24),
                Row(
                  children: <Widget>[
                    const ZunoLogoMark(
                      pitch: 6,
                      dotDiameter: 3.4,
                      heroTag: ZunoLogoMark.defaultHeroTag,
                    ),
                    const SizedBox(width: ZunoSpacing.s16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'ZUNO',
                          style: ZunoTextStyles.displayLarge(colors.text),
                        ),
                        Text(
                          'ONE MORE REP',
                          style: ZunoTextStyles.labelMono(colors.textSecondary),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: ZunoSpacing.s32),
                Text(
                  'SIGN IN',
                  style: ZunoTextStyles.headingLarge(colors.text),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                Text(
                  'Use your username and password.',
                  style: ZunoTextStyles.bodyMedium(colors.textSecondary),
                ),
                const SizedBox(height: ZunoSpacing.s24),
                TextField(
                  controller: _usernameCtrl,
                  textInputAction: TextInputAction.next,
                  autocorrect: false,
                  decoration: const InputDecoration(
                    labelText: 'USERNAME',
                    hintText: 'lifter_handle',
                  ),
                ),
                const SizedBox(height: ZunoSpacing.s16),
                TextField(
                  controller: _passwordCtrl,
                  obscureText: _obscure,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(),
                  decoration: InputDecoration(
                    labelText: 'PASSWORD',
                    suffixIcon: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => setState(() => _obscure = !_obscure),
                      child: SizedBox(
                        width: 56,
                        child: Center(
                          child: Text(
                            _obscure ? 'SHOW' : 'HIDE',
                            style: ZunoTextStyles.labelMono(
                              colors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: ZunoSpacing.s16),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => setState(() => _rememberMe = !_rememberMe),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minHeight: ZunoSpacing.minTapTarget,
                    ),
                    child: Row(
                      children: <Widget>[
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: _rememberMe
                                ? colors.accent
                                : colors.surface1,
                            borderRadius: ZunoRadius.smBorder,
                            border: Border.all(
                              color: _rememberMe ? colors.accent : colors.line,
                            ),
                          ),
                          child: _rememberMe
                              ? Center(
                                  child: Container(
                                    width: 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: colors.onAccent,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                )
                              : null,
                        ),
                        const SizedBox(width: ZunoSpacing.s12),
                        Expanded(
                          child: Text(
                            'Remember me on this device',
                            style: ZunoTextStyles.bodyMedium(colors.text),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (auth.errorMessage != null) ...<Widget>[
                  const SizedBox(height: ZunoSpacing.s12),
                  ZunoCard(
                    child: Text(
                      auth.errorMessage!,
                      style: ZunoTextStyles.bodyMedium(colors.accentText),
                    ),
                  ),
                ],
                const SizedBox(height: ZunoSpacing.s24),
                if (auth.isBusy)
                  const Center(child: DotScanner())
                else
                  ZunoButton(label: 'SIGN IN', onPressed: _submit),
                const SizedBox(height: ZunoSpacing.s12),
                ZunoButton(
                  label: 'CREATE ACCOUNT',
                  variant: ZunoButtonVariant.secondary,
                  onPressed: () => context.push('/register'),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                ZunoButton(
                  label: 'FORGOT PASSWORD',
                  variant: ZunoButtonVariant.text,
                  onPressed: () => context.push('/forgot-password'),
                ),
                if (!env.isConfigured) ...<Widget>[
                  const SizedBox(height: ZunoSpacing.s16),
                  ZunoButton(
                    label: 'CONTINUE OFFLINE LOCAL MODE',
                    variant: ZunoButtonVariant.secondary,
                    onPressed: () {
                      ref
                          .read(authControllerProvider.notifier)
                          .enterOfflineDemo();
                      context.go('/today');
                    },
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
