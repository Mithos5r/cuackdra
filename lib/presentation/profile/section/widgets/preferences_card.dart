import 'package:cuackdra_ecommerce/core/theme/app_colors.dart';
import 'package:cuackdra_ecommerce/core/theme/app_theme.dart';
import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_tokens.dart';

class PreferencesCard extends StatelessWidget {
  final bool notifOn;
  final bool emailOn;
  final VoidCallback onToggleComingSoon;

  const PreferencesCard({
    super.key,
    required this.notifOn,
    required this.emailOn,
    required this.onToggleComingSoon,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: AppColors.warmBorder),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        children: [
          Material(
            color: Colors.transparent,
            child: SwitchListTile(
              secondary: Icon(
                Icons.notifications_outlined,
                color: AppColors.mintText,
              ),
              title: Text(
                l.pdNotifications,
                style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                l.pdNotificationsSubtitle,
                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
              ),
              value: notifOn,
              onChanged: (_) => onToggleComingSoon(),
              contentPadding: EdgeInsets.zero,
            ),
          ),
          Divider(height: 1, indent: 52, color: AppColors.warmBorder),
          Material(
            color: Colors.transparent,
            child: SwitchListTile(
              secondary: Icon(Icons.mail_outline, color: AppColors.primary),
              title: Text(
                l.pdEmails,
                style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                l.pdEmailsSubtitle,
                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
              ),
              value: emailOn,
              onChanged: (_) => onToggleComingSoon(),
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }
}
