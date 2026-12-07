import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/features/auth/auth_state.dart';
import 'package:zuno/features/auth/auth_storage.dart';

/// Two-step password recovery: email request -> OTP + new password.
final class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

final class _ForgotPasswordScreenState
    extends ConsumerState<ForgotPasswordScreen> {
  final _emailCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _codeSent = false;
  String? _localError;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _otpCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendCode() async {
    final email = _emailCtrl.text.trim();
    if (!email.contains('@')) {
      setState(() => _localError = 'Enter a valid email address.');
      return;
    }
    setState(() => _localError = null);
    await ref.read(authControllerProvider.notifier).requestPasswordReset(email);
    if (mounted) {
      setState(() => _codeSent = true);
    }
  }

  Future<void> _resetPassword() async {
    final pwdErr = ZunoPasswordPolicy.validate(_passwordCtrl.text);
    if (pwdErr != null) {
      setState(() => _localError = pwdErr);
      return;
    }
    setState(() => _localError = null);
    final ok = await ref
        .read(authControllerProvider.notifier)
        .completePasswordReset(
          email: _emailCtrl.text.trim(),
          token: _otpCtrl.text.trim(),
          newPassword: _passwordCtrl.text,
        );
    if (ok && mounted) {
      context.go('/login');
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
          'RESET PASSWORD',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(ZunoSpacing.s24),
        children: <Widget>[
          if (!_codeSent) ...<Widget>[
            Text(
              'Enter the email on your account. We will send a 6-digit recovery code.',
              style: ZunoTextStyles.bodyMedium(colors.textSecondary),
            ),
            const SizedBox(height: ZunoSpacing.s16),
            TextField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'EMAIL'),
            ),
            const SizedBox(height: ZunoSpacing.s24),
            if (auth.isBusy)
              const Center(child: DotScanner())
            else
              ZunoButton(label: 'SEND CODE', onPressed: _sendCode),
          ] else ...<Widget>[
            ZunoCard(
              child: Text(
                'If that account exists, we sent a code.',
                style: ZunoTextStyles.bodyMedium(colors.text),
              ),
            ),
            const SizedBox(height: ZunoSpacing.s16),
            TextField(
              controller: _otpCtrl,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: '6-DIGIT CODE',
                counterText: '',
              ),
            ),
            const SizedBox(height: ZunoSpacing.s12),
            TextField(
              controller: _passwordCtrl,
              obscureText: true,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(labelText: 'NEW PASSWORD'),
            ),
            const SizedBox(height: ZunoSpacing.s8),
            Row(
              children: <Widget>[
                DotProgressRow(progress: score / 4, dotCount: 8),
                const SizedBox(width: ZunoSpacing.s12),
                Text(
                  ZunoPasswordPolicy.strengthLabel(score),
                  style: ZunoTextStyles.labelMono(colors.textSecondary),
                ),
              ],
            ),
            const SizedBox(height: ZunoSpacing.s24),
            if (auth.isBusy)
              const Center(child: DotScanner())
            else
              ZunoButton(label: 'UPDATE PASSWORD', onPressed: _resetPassword),
          ],
          if (_localError != null || auth.errorMessage != null) ...<Widget>[
            const SizedBox(height: ZunoSpacing.s12),
            ZunoCard(
              child: Text(
                _localError ?? auth.errorMessage!,
                style: ZunoTextStyles.bodyMedium(colors.accentText),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
