import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../domain/profile_domain.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/widgets/cuackdra_image.dart';

class ProfileHeader extends StatelessWidget {
  final UserProfile user;

  const ProfileHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.warmBorder),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryContainer,
                ),
                child: user.avatarUrl != null
                    ? CuackdraImage(user.avatarUrl!, fit: BoxFit.cover)
                    : const Icon(
                        Icons.emoji_nature,
                        size: 40,
                        color: AppColors.textPrimary,
                      ),
              ),
              const Positioned(
                right: 0,
                bottom: 0,
                child: CircleAvatar(
                  radius: 12,
                  backgroundColor: AppColors.secondary,
                  child: Icon(Icons.verified, size: 14, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            l10n.vipLabel,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.tertiary,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.welcomeUser(user.name),
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.cuackYellow,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Text(
              '${user.level}: ${user.levelLabel}',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppColors.cuackYellowText,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _Stat(value: user.ducksInHome, label: l10n.ducksHome),
              _VerticalDivider(),
              _Stat(value: user.cuacksClub, label: l10n.cuacksClub),
              _VerticalDivider(),
              _Stat(value: user.ordersMade, label: l10n.ordersMade),
            ],
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final int value;
  final String label;

  const _Stat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            '$value',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall
                ?.copyWith(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 36, color: AppColors.warmBorder);
  }
}
