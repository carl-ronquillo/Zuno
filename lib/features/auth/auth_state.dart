import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;
import 'package:zuno/core/env/app_env.dart';
import 'package:zuno/core/utils/app_bootstrap.dart';
import 'package:zuno/features/auth/auth_models.dart';
import 'package:zuno/features/auth/auth_storage.dart';

export 'package:zuno/features/auth/auth_models.dart';

final authStorageProvider = Provider<ZunoAuthStorage>((ref) {
  return ZunoAuthStorage();
});

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

final class AuthController extends Notifier<AuthState> {
  static const String currentTermsVersion = '1.0.0';
  static const String currentPrivacyVersion = '1.0.0';

  @override
  AuthState build() => const AuthState.initial();

  AppEnv get _env => ref.read(appEnvProvider);
  ZunoAuthStorage get _storage => ref.read(authStorageProvider);

  SupabaseClient? get _clientOrNull {
    if (!_env.isConfigured) return null;
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  Future<String> restoreSessionRoute() async {
    final client = _clientOrNull;
    if (client == null) {
      state = const AuthState(
        stage: AuthStage.offlineDemo,
        userId: 'local-offline-user',
        username: 'lifter',
        onboardingCompleted: true,
      );
      return '/today';
    }
    if (client.auth.currentSession == null) {
      state = const AuthState.initial();
      return '/login';
    }
    return refreshProfileStatus();
  }

  Future<String> refreshProfileStatus() async {
    final client = _clientOrNull;
    if (client == null) return state.canUseUserApp ? '/today' : '/login';
    final user = client.auth.currentUser;
    if (user == null) {
      state = const AuthState.initial();
      return '/login';
    }

    final row = await client
        .from('profiles')
        .select('id, username, email, role, status, reject_reason')
        .eq('id', user.id)
        .maybeSingle();

    if (row == null) {
      state = const AuthState.initial();
      return '/login';
    }

    final role = row['role'] as String? ?? 'user';
    final status = row['status'] as String? ?? 'pending';
    final username = row['username'] as String? ?? '';
    final email = row['email'] as String? ?? user.email ?? '';
    final rejectReason = row['reject_reason'] as String?;

    if (status == 'pending') {
      state = AuthState(
        stage: AuthStage.pendingApproval,
        userId: user.id,
        username: username,
        email: email,
      );
      return '/waiting-approval';
    }
    if (status == 'rejected' || status == 'suspended') {
      state = AuthState(
        stage: status == 'rejected' ? AuthStage.rejected : AuthStage.suspended,
        userId: user.id,
        username: username,
        email: email,
        rejectReason: rejectReason,
      );
      return '/account-status';
    }
    if (role == 'admin') {
      state = AuthState(
        stage: AuthStage.authenticatedAdmin,
        userId: user.id,
        username: username,
        email: email,
        onboardingCompleted: true,
      );
      return '/admin/dashboard';
    }

    final settingsRow = await client
        .from('user_settings')
        .select('onboarding_completed')
        .eq('user_id', user.id)
        .maybeSingle();
    final onboarded = (settingsRow?['onboarding_completed'] as bool?) ?? false;

    state = AuthState(
      stage: AuthStage.authenticatedUser,
      userId: user.id,
      username: username,
      email: email,
      onboardingCompleted: onboarded,
    );
    return onboarded ? '/today' : '/onboarding';
  }

  Future<String?> signIn({
    required String username,
    required String password,
    required bool rememberMe,
  }) async {
    state = state.copyWith(isBusy: true, clearError: true);
    await _storage.setRememberMe(rememberMe);

    final client = _clientOrNull;
    if (client == null) {
      state = state.copyWith(
        isBusy: false,
        errorMessage: 'Supabase env is not configured. Use offline mode or supply env/prod.json.',
      );
      return null;
    }

    try {
      final base = _env.supabaseUrl.replaceAll(RegExp(r'/+$'), '');
      final response = await http
          .post(
            Uri.parse('$base/functions/v1/login'),
            headers: <String, String>{
              'Content-Type': 'application/json',
              'apikey': _env.supabaseAnonKey,
            },
            body: jsonEncode(<String, String>{
              'username': username.trim(),
              'password': password,
            }),
          )
          .timeout(const Duration(seconds: 15));

      final decoded = jsonDecode(response.body) as Map<String, Object?>;
      final statusStr = decoded['status'] as String?;

      if (response.statusCode == 403 &&
          (statusStr == 'rejected' || statusStr == 'suspended')) {
        state = AuthState(
          stage: statusStr == 'rejected'
              ? AuthStage.rejected
              : AuthStage.suspended,
          username: username.trim(),
          rejectReason: decoded['reject_reason'] as String?,
        );
        return '/account-status';
      }
      if (response.statusCode != 200) {
        final err = decoded['error'] as Map<String, Object?>?;
        state = state.copyWith(
          isBusy: false,
          errorMessage:
              (err?['message'] as String?) ?? 'Invalid username or password.',
        );
        return null;
      }

      final sessionMap = decoded['session'] as Map<String, Object?>?;
      final refreshToken = sessionMap?['refresh_token'] as String?;
      if (refreshToken == null) {
        state = state.copyWith(
          isBusy: false,
          errorMessage: 'Unable to establish session.',
        );
        return null;
      }
      await client.auth.setSession(refreshToken);
      return await refreshProfileStatus();
    } catch (_) {
      state = state.copyWith(
        isBusy: false,
        errorMessage: 'Sign in needs an internet connection. Check your connection and retry.',
      );
      return null;
    }
  }

  Future<bool> register({
    required String name,
    required String username,
    required String email,
    required String address,
    required String password,
  }) async {
    state = state.copyWith(isBusy: true, clearError: true);
    final client = _clientOrNull;
    if (client == null) {
      state = state.copyWith(
        isBusy: false,
        errorMessage: 'Registration requires internet and Supabase config.',
      );
      return false;
    }
    try {
      await client.auth.signUp(
        email: email.trim(),
        password: password,
        data: <String, Object>{
          'name': name.trim(),
          'username': username.trim(),
          'address': address.trim(),
        },
      );
      state = state.copyWith(
        isBusy: false,
        email: email.trim(),
        username: username.trim(),
      );
      return true;
    } on AuthException catch (e) {
      state = state.copyWith(isBusy: false, errorMessage: e.message);
      return false;
    } catch (_) {
      state = state.copyWith(
        isBusy: false,
        errorMessage: 'Registration failed. Check your connection.',
      );
      return false;
    }
  }

  Future<bool> verifySignupOtp({
    required String email,
    required String token,
  }) async {
    state = state.copyWith(isBusy: true, clearError: true);
    final client = _clientOrNull;
    if (client == null) {
      state = state.copyWith(
        isBusy: false,
        errorMessage: 'No internet connection.',
      );
      return false;
    }
    try {
      await client.auth.verifyOTP(
        email: email.trim(),
        token: token.trim(),
        type: OtpType.signup,
      );
      await client.rpc<void>(
        'record_terms_acceptance',
        params: <String, Object>{
          'p_terms_version': currentTermsVersion,
          'p_privacy_version': currentPrivacyVersion,
        },
      );
      state = AuthState(
        stage: AuthStage.pendingApproval,
        userId: client.auth.currentUser?.id,
        email: email.trim(),
      );
      return true;
    } on AuthException catch (e) {
      state = state.copyWith(isBusy: false, errorMessage: e.message);
      return false;
    } catch (_) {
      state = state.copyWith(
        isBusy: false,
        errorMessage: 'Invalid or expired code.',
      );
      return false;
    }
  }

  Future<void> requestPasswordReset(String email) async {
    state = state.copyWith(isBusy: true, clearError: true);
    final client = _clientOrNull;
    if (client != null) {
      try {
        await client.auth.resetPasswordForEmail(email.trim());
      } catch (_) {}
    }
    state = state.copyWith(isBusy: false, email: email.trim());
  }

  Future<bool> completePasswordReset({
    required String email,
    required String token,
    required String newPassword,
  }) async {
    state = state.copyWith(isBusy: true, clearError: true);
    final client = _clientOrNull;
    if (client == null) {
      state = state.copyWith(
        isBusy: false,
        errorMessage: 'No internet connection.',
      );
      return false;
    }
    try {
      await client.auth.verifyOTP(
        email: email.trim(),
        token: token.trim(),
        type: OtpType.recovery,
      );
      await client.auth.updateUser(UserAttributes(password: newPassword));
      await client.auth.signOut(scope: SignOutScope.others);
      await client.auth.signOut();
      state = const AuthState.initial();
      return true;
    } on AuthException catch (e) {
      state = state.copyWith(isBusy: false, errorMessage: e.message);
      return false;
    } catch (_) {
      state = state.copyWith(
        isBusy: false,
        errorMessage: 'Reset failed. Check code and try again.',
      );
      return false;
    }
  }

  void enterOfflineDemo() {
    state = const AuthState(
      stage: AuthStage.offlineDemo,
      userId: 'local-offline-user',
      username: 'lifter',
      onboardingCompleted: true,
    );
  }

  void markOnboardingCompleted() =>
      state = state.copyWith(onboardingCompleted: true);

  Future<void> signOut() async {
    final client = _clientOrNull;
    if (client != null) {
      try {
        await client.auth.signOut();
      } catch (_) {}
    }
    await _storage.removePersistedSession();
    state = const AuthState.initial();
  }
}
