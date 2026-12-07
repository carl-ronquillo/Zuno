import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_components.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';
import 'package:zuno/features/auth/auth_state.dart';

final class OtpVerificationScreen extends ConsumerStatefulWidget {
  const OtpVerificationScreen({super.key, required this.email});

  final String email;

  @override
  ConsumerState<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

final class _OtpVerificationScreenState
    extends ConsumerState<OtpVerificationScreen> {
  final _codeCtrl = TextEditingController();

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    final ok = await ref
        .read(authControllerProvider.notifier)
        .verifySignupOtp(email: widget.email, token: _codeCtrl.text);
    if (ok && mounted) {
      context.go('/waiting-approval');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final auth = ref.watch(authControllerProvider);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'VERIFY EMAIL',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(ZunoSpacing.s24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              'Enter the 6-digit code sent to ${widget.email}. Code expires in 10 minutes.',
              style: ZunoTextStyles.bodyMedium(colors.textSecondary),
            ),
            const SizedBox(height: ZunoSpacing.s24),
            TextField(
              controller: _codeCtrl,
              keyboardType: TextInputType.number,
              maxLength: 6,
              textAlign: TextAlign.center,
              style: ZunoTextStyles.displayLarge(colors.text),
              decoration: const InputDecoration(
                labelText: '6-DIGIT CODE',
                counterText: '',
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
            const Spacer(),
            if (auth.isBusy)
              const Center(child: DotScanner())
            else
              ZunoButton(label: 'VERIFY CODE', onPressed: _verify),
          ],
        ),
      ),
    );
  }
}
