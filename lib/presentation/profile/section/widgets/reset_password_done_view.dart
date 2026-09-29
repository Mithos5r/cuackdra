import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ResetPasswordDoneView extends StatelessWidget {
  final VoidCallback onBack;

  const ResetPasswordDoneView({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 48),
        const Icon(Icons.check_circle_outline, size: 64, color: Colors.green),
        const SizedBox(height: 16),
        Center(
          child: Text(
            l10n.passwordResetSuccess,
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: onBack,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: Text(l10n.backToProfile),
          ),
        ),
      ],
    );
  }
}
