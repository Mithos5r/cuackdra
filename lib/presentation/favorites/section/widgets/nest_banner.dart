import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/format.dart';
import '../../../../data/repositories/app_repository.dart';
import '../../../../domain/product.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../cart/riverpod/cart_provider.dart';

/// Banner "Nido platónico": añade toda la colección de favoritos al carrito.
class NestBanner extends ConsumerWidget {
  final List<Product> products;

  const NestBanner({super.key, required this.products});

  Future<void> _addAllToBag(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final repository = ref.read(appRepositoryProvider);
    try {
      for (final product in products) {
        await repository.addToCart(product.id, 1);
      }
      ref.invalidate(cartViewProvider);
      messenger.showSnackBar(SnackBar(content: Text(l10n.addedToCart)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorLoadingContent)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final count = products.length;
    final totalCents = products.fold<int>(
      0,
      (sum, p) => sum + (p.price * 100).round(),
    );
    final cuacks = products.fold<int>(0, (sum, p) => sum + p.cuackPoints);
    final total = formatCents(totalCents);

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryContainer, AppColors.primaryFixed],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.water_drop_outlined,
                      size: 14,
                      color: AppColors.onPrimaryContainer,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      l10n.nestPlatonic,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.onPrimaryContainer,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.itemsSaved(count),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.totalEstimatedLabel,
                    style: Theme.of(context).textTheme.labelSmall
                        ?.copyWith(color: AppColors.onPrimaryContainer),
                  ),
                  Text(
                    total,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.onPrimaryContainer,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.stars_outlined,
                      size: 16,
                      color: AppColors.cuackYellowText,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      l10n.cuacksPlus(cuacks),
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppColors.cuackYellowText,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => _addAllToBag(context, ref),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.onPrimaryContainer,
                foregroundColor: AppColors.primaryContainer,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: const Icon(Icons.shopping_bag_outlined),
              label: Text(l10n.addAllToBag(total)),
            ),
          ),
        ],
      ),
    );
  }
}
