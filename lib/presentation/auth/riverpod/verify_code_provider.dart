import 'package:flutter_riverpod/flutter_riverpod.dart';

// ── pending registration (credenciales del paso 1) ─────────────────────────

class PendingRegistration {
  final String email;
  final String password;
  final String name;
  final String registerToken;

  const PendingRegistration({
    required this.email,
    required this.password,
    required this.name,
    required this.registerToken,
  });
}

final pendingRegistrationProvider = StateProvider<PendingRegistration?>(
  (ref) => null,
);

// ── verify code state ──────────────────────────────────────────────────────

enum VerifyCodePhase { pending, success }

class VerifyCodeState {
  final VerifyCodePhase phase;
  final String? error;
  final bool loading;

  const VerifyCodeState({
    this.phase = VerifyCodePhase.pending,
    this.error,
    this.loading = false,
  });

  VerifyCodeState copyWith({
    VerifyCodePhase? phase,
    String? Function()? error,
    bool? loading,
  }) {
    return VerifyCodeState(
      phase: phase ?? this.phase,
      error: error != null ? error() : this.error,
      loading: loading ?? this.loading,
    );
  }
}

class VerifyCodeNotifier extends StateNotifier<VerifyCodeState> {
  VerifyCodeNotifier() : super(const VerifyCodeState());

  void clearError() => state = state.copyWith(error: () => null);
  void setError() => state = state.copyWith(error: () => 'invalid');
  void setLoading(bool value) => state = state.copyWith(loading: value);
  void markSuccess() =>
      state = state.copyWith(phase: VerifyCodePhase.success, loading: false);
}

final verifyCodeProvider =
    StateNotifierProvider.autoDispose<VerifyCodeNotifier, VerifyCodeState>(
      (ref) => VerifyCodeNotifier(),
    );
