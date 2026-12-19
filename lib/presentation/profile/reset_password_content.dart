import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_tokens.dart';
import '../../core/errors/app_error.dart';
import '../../l10n/app_localizations.dart';
import '../commons/widgets/cuackdra/screen_app_bar.dart';
import 'riverpod/reset_password_provider.dart';
import 'section/widgets/reset_password_done_view.dart';
import 'section/widgets/reset_password_request_form.dart';
import 'section/widgets/reset_password_verify_form.dart';

class ResetPasswordContent extends ConsumerStatefulWidget {
  const ResetPasswordContent({super.key});

  @override
  ConsumerState<ResetPasswordContent> createState() =>
      _ResetPasswordContentState();
}

class _ResetPasswordContentState extends ConsumerState<ResetPasswordContent> {
  final _emailController = TextEditingController();
  final _codeController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _codeController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(resetPasswordProvider);
    final notifier = ref.read(resetPasswordProvider.notifier);

    ref.listen<ResetPasswordState>(resetPasswordProvider, (prev, next) {
      if (!mounted) return;
      if (next.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(appErrorUserMessage(l10n, next.error))),
        );
        notifier.clearError();
      }
      if (prev?.step != ResetStep.done && next.step == ResetStep.done) {
        // Contraseña ya cambiada: se cierra el grupo de Autofill con guardado
        // para que el sistema ofrezca actualizar la credencial.
        TextInput.finishAutofillContext();
      }
    });

    return Scaffold(
      appBar: CuackdraAppBar(title: l10n.forgotPassword),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        children: [
          const SizedBox(height: 16),
          if (state.step == ResetStep.request)
            ResetPasswordRequestForm(
              emailController: _emailController,
              loading: state.loading,
              onRequest: () =>
                  notifier.requestReset(_emailController.text.trim()),
            )
          else if (state.step == ResetStep.verify)
            ResetPasswordVerifyForm(
              codeController: _codeController,
              passwordController: _passwordController,
              confirmController: _confirmController,
              loading: state.loading,
              onVerify: () => notifier.verifyAndReset(
                code: _codeController.text.trim(),
                newPassword: _passwordController.text,
              ),
            )
          else if (state.step == ResetStep.done)
            ResetPasswordDoneView(onBack: () => context.pop()),
        ],
      ),
    );
  }
}
