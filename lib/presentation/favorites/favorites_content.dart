import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';
import '../commons/providers/favorites_provider.dart';
import 'riverpod/favorites_provider.dart';
import 'section/widgets/favorites_body.dart';

class FavoritesContent extends ConsumerWidget {
  const FavoritesContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final idsAsync = ref.watch(favoriteProductIdsProvider);
    final productsAsync = ref.watch(favoriteProductsProvider);
    final products = ref.watch(visibleFavoriteProductsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text(l10n.favoriteDucks),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Badge.count(
              count: idsAsync.valueOrNull?.length ?? 0,
              backgroundColor: AppColors.primaryContainer,
              textColor: AppColors.onPrimaryContainer,
              child: const Icon(
                Icons.favorite_outline,
                color: AppColors.tertiary,
              ),
            ),
          ),
        ],
      ),
      body: FavoritesBody(productsAsync: productsAsync, products: products),
    );
  }
}
