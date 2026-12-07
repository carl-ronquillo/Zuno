import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/features/auth/auth_state.dart';
import 'package:zuno/features/auth/auth_storage.dart';

final class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

final class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _usernameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _acceptedLegal = false;
  String? _localError;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _usernameCtrl.dispose();
    _emailCtrl.dispose();
    _addressCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _nameCtrl.text.trim();
    final username = _usernameCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final password = _passwordCtrl.text;

    if (name.isEmpty) {
      setState(() => _localError = 'Enter your name.');
      return;
    }
    if (!RegExp(r'^[a-zA-Z0-9_]{3,30}$').hasMatch(username)) {
      setState(
        () => _localError =
            'Username must be 3 to 30 letters, numbers, or underscores.',
      );
      return;
    }
    if (!email.contains('@') || !email.contains('.')) {
      setState(() => _localError = 'Enter a valid email address.');
      return;
    }
    final pwdErr = ZunoPasswordPolicy.validate(password);
    if (pwdErr != null) {
      setState(() => _localError = pwdErr);
      return;
    }
    if (!_acceptedLegal) {
      setState(
        () =>
            _localError = 'Accept Terms and Privacy Policy before registering.',
      );
      return;
    }

    setState(() => _localError = null);
    final ok = await ref
        .read(authControllerProvider.notifier)
        .register(
          name: name,
          username: username,
          email: email,
          address: _addressCtrl.text.trim(),
          password: password,
        );
    if (ok && mounted) {
      await context.push('/otp', extra: email);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final auth = ref.watch(authControllerProvider);
    final score = ZunoPasswordPolicy.strengthScore(_passwordCtrl.text);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'REGISTER',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(ZunoSpacing.s16),
        children: <Widget>[
          TextField(
            controller: _nameCtrl,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(labelText: 'FULL NAME'),
          ),
          const SizedBox(height: ZunoSpacing.s12),
          TextField(
            controller: _usernameCtrl,
            textInputAction: TextInputAction.next,
            autocorrect: false,
            decoration: const InputDecoration(labelText: 'USERNAME'),
          ),
          const SizedBox(height: ZunoSpacing.s12),
          TextField(
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(labelText: 'EMAIL'),
          ),
          const SizedBox(height: ZunoSpacing.s12),
          TextField(
            controller: _addressCtrl,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(labelText: 'ADDRESS'),
          ),
          const SizedBox(height: ZunoSpacing.s12),
          TextField(
            controller: _passwordCtrl,
            obscureText: true,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              labelText: 'PASSWORD (MIN 8, 10+ RECOMMENDED)',
            ),
          ),
          const SizedBox(height: ZunoSpacing.s8),
          Row(
            children: <Widget>[
              DotProgressRow(progress: score / 4, dotCount: 8),
              const SizedBox(width: ZunoSpacing.s12),
              Text(
                ZunoPasswordPolicy.strengthLabel(score),
                style: ZunoTextStyles.labelMono(
                  score >= 3 ? colors.positive : colors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: ZunoSpacing.s16),
          ZunoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => setState(() => _acceptedLegal = !_acceptedLegal),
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
                            color: _acceptedLegal
                                ? colors.accent
                                : colors.surface2,
                            borderRadius: ZunoRadius.smBorder,
                            border: Border.all(
                              color: _acceptedLegal
                                  ? colors.accent
                                  : colors.line,
                            ),
                          ),
                        ),
                        const SizedBox(width: ZunoSpacing.s12),
                        Expanded(
                          child: Text(
                            'I accept Terms v${AuthController.currentTermsVersion} and Privacy Policy v${AuthController.currentPrivacyVersion}.',
                            style: ZunoTextStyles.bodyMedium(colors.text),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: ZunoSpacing.s8),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: ZunoButton(
                        label: 'READ TERMS',
                        variant: ZunoButtonVariant.secondary,
                        onPressed: () => context.push('/legal/terms'),
                      ),
                    ),
                    const SizedBox(width: ZunoSpacing.s8),
                    Expanded(
                      child: ZunoButton(
                        label: 'READ PRIVACY',
                        variant: ZunoButtonVariant.secondary,
                        onPressed: () => context.push('/legal/privacy'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (_localError != null || auth.errorMessage != null) ...<Widget>[
            const SizedBox(height: ZunoSpacing.s12),
            ZunoCard(
              child: Text(
                _localError ?? auth.errorMessage!,
                style: ZunoTextStyles.bodyMedium(colors.accentText),
              ),
            ),
          ],
          const SizedBox(height: ZunoSpacing.s24),
          if (auth.isBusy)
            const Center(child: DotScanner())
          else
            ZunoButton(label: 'CREATE ACCOUNT', onPressed: _submit),
        ],
      ),
    );
  }
}
