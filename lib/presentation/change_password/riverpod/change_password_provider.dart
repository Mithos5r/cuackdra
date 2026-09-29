import 'package:cuackdra_ecommerce/data/repositories/app_repository.dart';
import 'package:cuackdra_ecommerce/domain/password_change_exception.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ChangePasswordPhase { editing, success }

class ChangePasswordState {
  final ChangePasswordPhase phase;
  final PasswordChangeError? error;
  final bool loading;

  const ChangePasswordState({
    this.phase = ChangePasswordPhase.editing,
    this.error,
    this.loading = false,
  });

  ChangePasswordState copyWith({
    ChangePasswordPhase? phase,
    PasswordChangeError? Function()? error,
    bool? loading,
  }) {
    return ChangePasswordState(
      phase: phase ?? this.phase,
      error: error != null ? error() : this.error,
      loading: loading ?? this.loading,
    );
  }
}

class ChangePasswordNotifier extends StateNotifier<ChangePasswordState> {
  final AppRepository _repo;

  ChangePasswordNotifier(this._repo) : super(const ChangePasswordState());

  Future<void> change({
    required String currentPassword,
    required String newPassword,
  }) async {
    state = state.copyWith(loading: true, error: () => null);
    try {
      await _repo.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
      state = state.copyWith(
        phase: ChangePasswordPhase.success,
        loading: false,
      );
    } on PasswordChangeException catch (e) {
      state = state.copyWith(loading: false, error: () => e.reason);
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: () => PasswordChangeError.unknown,
      );
    }
  }

  void clearError() => state = state.copyWith(error: () => null);
}

final changePasswordProvider =
    StateNotifierProvider.autoDispose<
      ChangePasswordNotifier,
      ChangePasswordState
    >((ref) {
      final repo = ref.watch(appRepositoryProvider);
      return ChangePasswordNotifier(repo);
    });
