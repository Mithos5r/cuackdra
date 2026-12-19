import 'package:cuackdra_ecommerce/core/theme/app_colors.dart';
import 'package:cuackdra_ecommerce/domain/profile_domain.dart';
import 'package:cuackdra_ecommerce/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_tokens.dart';

class ProfileAvatarSection extends StatelessWidget {
  final UserProfile user;

  const ProfileAvatarSection({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Center(
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [cs.primaryContainer, cs.secondaryFixed],
              ),
            ),
            child: Center(
              child: Text(
                user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                style: tt.headlineLarge?.copyWith(color: cs.onPrimaryContainer),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            user.name,
            style: tt.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.verified, color: AppColors.emerald, size: 16),
              const SizedBox(width: 4),
              Text(
                l.pdVerificado,
                style: tt.bodySmall?.copyWith(color: AppColors.emerald),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 4),
            decoration: BoxDecoration(
              color: cs.tertiaryFixed,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.workspace_premium_outlined,
                  size: 14,
                  color: cs.onTertiaryFixed,
                ),
                const SizedBox(width: 4),
                Text(
                  user.levelLabel,
                  style: tt.labelSmall?.copyWith(
                    color: cs.onTertiaryFixed,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
