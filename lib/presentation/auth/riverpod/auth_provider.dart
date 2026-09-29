import 'package:cuackdra_ecommerce/data/repositories/app_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AuthMode { login, register }

enum AuthPhase { idle, verifying }

class AuthState {
  final AuthMode mode;
  final AuthPhase phase;
  final String? loginError;
  final String? registerError;
  final bool loading;

  const AuthState({
    this.mode = AuthMode.login,
    this.phase = AuthPhase.idle,
    this.loginError,
    this.registerError,
    this.loading = false,
  });

  AuthState copyWith({
    AuthMode? mode,
    AuthPhase? phase,
    String? Function()? loginError,
    String? Function()? registerError,
    bool? loading,
  }) {
    return AuthState(
      mode: mode ?? this.mode,
      phase: phase ?? this.phase,
      loginError: loginError != null ? loginError() : this.loginError,
      registerError: registerError != null
          ? registerError()
          : this.registerError,
      loading: loading ?? this.loading,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AppRepository _repo;

  AuthNotifier(this._repo) : super(const AuthState());

  void setMode(AuthMode mode) => state = state.copyWith(
    mode: mode,
    loginError: () => null,
    registerError: () => null,
  );

  void clearErrors() =>
      state = state.copyWith(loginError: () => null, registerError: () => null);

  Future<bool> login(String email, String password) async {
    state = state.copyWith(loading: true, loginError: () => null);
    try {
      final ok = await _repo.login(email, password);
      if (!ok) {
        state = state.copyWith(loading: false, loginError: () => 'invalid');
        return false;
      }
      return true;
    } catch (_) {
      state = state.copyWith(loading: false, loginError: () => 'invalid');
      return false;
    }
  }

  /// Registro paso 1. Devuelve `registerToken` si fue exitoso.
  Future<String?> register({
    required String email,
    required String password,
    required String name,
  }) async {
    state = state.copyWith(loading: true, registerError: () => null);
    try {
      final token = await _repo.register(
        email: email,
        password: password,
        name: name,
      );
      state = state.copyWith(loading: false, phase: AuthPhase.verifying);
      return token;
    } catch (_) {
      state = state.copyWith(loading: false, registerError: () => 'error');
      return null;
    }
  }

  Future<void> signInAsGuest() async {
    state = state.copyWith(loading: true);
    try {
      await _repo.signInAsGuest();
    } finally {
      state = state.copyWith(loading: false);
    }
  }
}

final authProvider = StateNotifierProvider.autoDispose<AuthNotifier, AuthState>(
  (ref) {
    final repo = ref.watch(appRepositoryProvider);
    return AuthNotifier(repo);
  },
);
