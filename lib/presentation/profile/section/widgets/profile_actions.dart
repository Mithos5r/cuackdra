import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_tokens.dart';

class ProfileActions extends StatelessWidget {
  final VoidCallback onSave;
  final VoidCallback onLogout;
  final VoidCallback onDelete;

  const ProfileActions({
    super.key,
    required this.onSave,
    required this.onLogout,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Column(
      children: [
        SizedBox(
          height: 48,
          child: FilledButton(
            onPressed: onSave,
            style: FilledButton.styleFrom(
              backgroundColor: cs.primaryContainer,
              foregroundColor: cs.onPrimaryContainer,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
            ),
            child: Text(l.pdSaveChanges),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 48,
          child: OutlinedButton(
            onPressed: onLogout,
            style: OutlinedButton.styleFrom(
              backgroundColor: cs.surfaceContainerLow,
              foregroundColor: cs.error,
              side: BorderSide.none,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
            ),
            child: Text(l.pdLogoutPond),
          ),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: onDelete,
          child: Text(
            l.pdDeleteAccount,
            style: tt.bodySmall?.copyWith(color: cs.error),
          ),
        ),
      ],
    );
  }
}
