import 'package:cuackdra_ecommerce/core/errors/app_error.dart';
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

String authErrorCode(AppErrorKind kind, {required bool registering}) {
  switch (kind) {
    case AppErrorKind.network:
      return 'network';
    case AppErrorKind.tooManyAttempts:
      return 'tooManyAttempts';
    case AppErrorKind.invalidCredentials:
      return 'invalid';
    case AppErrorKind.emailInUse:
      return 'emailInUse';
    case AppErrorKind.policyViolation:
      return 'policyViolation';
    case AppErrorKind.invalidCode:
      return 'invalidCode';
    case AppErrorKind.unauthorized:
      return 'unauthorized';
    case AppErrorKind.server:
    case AppErrorKind.unknown:
    case AppErrorKind.validation:
    case AppErrorKind.notFound:
    case AppErrorKind.emptyCart:
      return registering ? 'error' : 'server';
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
    if (state.loading) return false;
    state = state.copyWith(loading: true, loginError: () => null);
    try {
      final ok = await _repo.login(email, password);
      if (!ok) {
        state = state.copyWith(loading: false, loginError: () => 'invalid');
        return false;
      }
      state = state.copyWith(loading: false, loginError: () => null);
      return true;
    } catch (error) {
      final code = authErrorCode(classifyAppError(error), registering: false);
      state = state.copyWith(loading: false, loginError: () => code);
      return false;
    }
  }

  /// Registro paso 1. Devuelve `registerToken` si fue exitoso.
  Future<String?> register({
    required String email,
    required String password,
    required String name,
  }) async {
    if (state.loading) return null;
    state = state.copyWith(loading: true, registerError: () => null);
    try {
      final token = await _repo.register(
        email: email,
        password: password,
        name: name,
      );
      state = state.copyWith(
        loading: false,
        phase: AuthPhase.verifying,
        registerError: () => null,
      );
      return token;
    } catch (error) {
      final code = authErrorCode(classifyAppError(error), registering: true);
      state = state.copyWith(loading: false, registerError: () => code);
      return null;
    }
  }

  Future<bool> signInAsGuest() async {
    if (state.loading) return false;
    state = state.copyWith(loading: true, loginError: () => null);
    try {
      await _repo.signInAsGuest();
      state = state.copyWith(loading: false);
      return true;
    } catch (error) {
      final code = authErrorCode(classifyAppError(error), registering: false);
      state = state.copyWith(loading: false, loginError: () => code);
      return false;
    }
  }

  Future<bool> signInWithGoogle() async {
    if (state.loading) return false;
    state = state.copyWith(loading: true, loginError: () => null);
    try {
      await _repo.signInWithGoogle();
      state = state.copyWith(loading: false);
      return true;
    } catch (error) {
      final code = authErrorCode(classifyAppError(error), registering: false);
      state = state.copyWith(loading: false, loginError: () => code);
      return false;
    }
  }
}

final authProvider = StateNotifierProvider.autoDispose<AuthNotifier, AuthState>(
  (ref) {
    final repo = ref.watch(appRepositoryProvider);
    return AuthNotifier(repo);
  },
);
