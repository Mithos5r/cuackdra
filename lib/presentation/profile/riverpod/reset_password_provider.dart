import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';

enum ResetStep { request, verify, done }

class ResetPasswordState {
  final ResetStep step;
  final String? resetTokenId;
  final String? error;
  final bool loading;

  const ResetPasswordState({
    this.step = ResetStep.request,
    this.resetTokenId,
    this.error,
    this.loading = false,
  });

  ResetPasswordState copyWith({
    ResetStep? step,
    String? resetTokenId,
    String? error,
    bool? loading,
  }) {
    return ResetPasswordState(
      step: step ?? this.step,
      resetTokenId: resetTokenId ?? this.resetTokenId,
      error: error,
      loading: loading ?? this.loading,
    );
  }
}

class ResetPasswordNotifier extends StateNotifier<ResetPasswordState> {
  final AppRepository _repo;

  ResetPasswordNotifier(this._repo) : super(const ResetPasswordState());

  Future<void> requestReset(String email) async {
    state = state.copyWith(loading: true, error: null);
    try {
      final tokenId = await _repo.requestPasswordReset(email);
      state = state.copyWith(
        step: ResetStep.verify,
        resetTokenId: tokenId,
        loading: false,
      );
    } catch (e) {
      state = state.copyWith(
        loading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> verifyAndReset({
    required String code,
    required String newPassword,
  }) async {
    final tokenId = state.resetTokenId;
    if (tokenId == null) return;

    state = state.copyWith(loading: true, error: null);
    try {
      final finishToken = await _repo.verifyResetCode(
        resetTokenId: tokenId,
        code: code,
      );
      await _repo.resetPassword(
        token: finishToken,
        newPassword: newPassword,
      );
      state = state.copyWith(step: ResetStep.done, loading: false);
    } catch (e) {
      state = state.copyWith(
        loading: false,
        error: e.toString(),
      );
    }
  }

  void clearError() => state = state.copyWith(error: null);
}

final resetPasswordProvider =
    StateNotifierProvider.autoDispose<ResetPasswordNotifier, ResetPasswordState>(
  (ref) => ResetPasswordNotifier(ref.read(appRepositoryProvider)),
);
