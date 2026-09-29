import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../providers/favorites_provider.dart';

class FavoriteButton extends ConsumerWidget {
  final String productId;

  const FavoriteButton({super.key, required this.productId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final favorites = ref.watch(favoriteProductIdsProvider).valueOrNull;
    final isFav = favorites?.contains(productId) ?? false;
    final tooltip = isFav ? l10n.favoriteRemove : l10n.favoriteAdd;

    return Tooltip(
      message: tooltip,
      child: Semantics(
        label: tooltip,
        button: true,
        toggled: isFav,
        child: Material(
          color: Colors.white,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: () async {
              try {
                await toggleFavorite(ref, productId);
              } catch (_) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.errorLoadingContent)),
                );
              }
            },
            customBorder: const CircleBorder(),
            child: SizedBox.square(
              dimension: 36,
              child: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                size: 18,
                color: isFav ? AppColors.babyPink : AppColors.textMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
