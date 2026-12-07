import 'package:flutter/foundation.dart';

enum AuthStage {
  unauthenticated,
  pendingApproval,
  rejected,
  suspended,
  authenticatedUser,
  authenticatedAdmin,
  offlineDemo,
}

@immutable
final class AuthState {
  const AuthState({
    required this.stage,
    this.userId,
    this.username,
    this.email,
    this.rejectReason,
    this.onboardingCompleted = false,
    this.isBusy = false,
    this.errorMessage,
  });

  const AuthState.initial() : this(stage: AuthStage.unauthenticated);

  final AuthStage stage;
  final String? userId;
  final String? username;
  final String? email;
  final String? rejectReason;
  final bool onboardingCompleted;
  final bool isBusy;
  final String? errorMessage;

  bool get isAdmin => stage == AuthStage.authenticatedAdmin;
  bool get canUseUserApp =>
      stage == AuthStage.authenticatedUser || stage == AuthStage.offlineDemo;

  AuthState copyWith({
    AuthStage? stage,
    String? userId,
    String? username,
    String? email,
    String? rejectReason,
    bool? onboardingCompleted,
    bool? isBusy,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AuthState(
      stage: stage ?? this.stage,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      email: email ?? this.email,
      rejectReason: rejectReason ?? this.rejectReason,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      isBusy: isBusy ?? this.isBusy,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
