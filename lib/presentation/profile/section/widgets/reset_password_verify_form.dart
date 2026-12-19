import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_tokens.dart';

class ResetPasswordVerifyForm extends StatelessWidget {
  final TextEditingController codeController;
  final TextEditingController passwordController;
  final TextEditingController confirmController;
  final bool loading;
  final VoidCallback onVerify;

  const ResetPasswordVerifyForm({
    super.key,
    required this.codeController,
    required this.passwordController,
    required this.confirmController,
    required this.loading,
    required this.onVerify,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    void submit() {
      if (passwordController.text != confirmController.text) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.passwordsMismatch)));
        return;
      }
      onVerify();
    }

    return AutofillGroup(
      onDisposeAction: AutofillContextAction.cancel,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.verificationCodeSent,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          TextField(
            controller: codeController,
            keyboardType: TextInputType.number,
            autofillHints: const [AutofillHints.oneTimeCode],
            decoration: InputDecoration(
              labelText: l10n.verificationCode,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: passwordController,
            obscureText: true,
            autofillHints: const [AutofillHints.newPassword],
            decoration: InputDecoration(
              labelText: l10n.newPassword,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: confirmController,
            obscureText: true,
            // Fuera del grupo de Autofill: el gestor no debe rellenar aquí.
            autofillHints: const [],
            textInputAction: TextInputAction.done,
            onSubmitted: loading ? null : (_) => submit(),
            decoration: InputDecoration(
              labelText: l10n.confirmPassword,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: loading ? null : submit,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
              ),
              child: loading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.resetPasswordButton),
            ),
          ),
        ],
      ),
    );
  }
}
