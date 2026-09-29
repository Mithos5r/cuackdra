import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format.dart';
import '../../domain/product.dart';
import '../../l10n/app_localizations.dart';
import '../cart/riverpod/cart_provider.dart';
import '../commons/widgets/error_state.dart';
import 'riverpod/pdp_provider.dart';
import 'section/product_info_section.dart';
import 'section/viewer_3d_section.dart';
import 'section/widgets/pdp_hero_sliver.dart';
import 'section/widgets/sticky_cta_bar.dart';

class PdpContent extends ConsumerWidget {
  final String productId;

  const PdpContent({super.key, required this.productId});

  void _openViewer(BuildContext context, Product product) {
    final model = product.model;
    // Sin modelo no se abre el visor. El hero tampoco es pulsable en ese caso,
    // así que esto solo salta si algún otro camino llega aquí; y no hay un
    // modelo de reserva porque un pato con el 3D de otro es peor que un pato
    // sin 3D.
    if (model == null) return;

    final l10n = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: const BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: const EdgeInsets.only(top: 12),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.warmBorder,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text(
                      l10n.view360Title,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Viewer3dSection(
                  model: model,
                  autoRotate: product.modelAutoRotate,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _onAddToCart(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await addToCartProduct(
        ref,
        productId,
        ref.read(pdpQuantityProvider(productId)),
      );
      messenger.showSnackBar(SnackBar(content: Text(l10n.addedToCart)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorLoadingContent)));
    }
  }

  Future<void> _onBuyNow(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await addToCartProduct(
        ref,
        productId,
        ref.read(pdpQuantityProvider(productId)),
      );
      messenger.showSnackBar(SnackBar(content: Text(l10n.addedToCart)));
      if (!context.mounted) return;
      context.push(AppRoutes.cart);
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorLoadingContent)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final asyncDomain = ref.watch(pdpProductProvider(productId));
    final quantity = ref.watch(pdpQuantityProvider(productId));

    final domain = asyncDomain.valueOrNull;
    final isLoading = asyncDomain.isLoading;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: asyncDomain.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => ErrorState(
          onRetry: () => ref.invalidate(pdpProductProvider(productId)),
        ),
        data: (value) => value == null
            ? Center(
                child: Text(
                  l10n.productUnavailable,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              )
            : CustomScrollView(
                slivers: [
                  SliverAppBar(
                    title: Text(value.product.series),
                    pinned: true,
                    backgroundColor: AppColors.background,
                    actions: [
                      IconButton(
                        icon: const Icon(Icons.share_outlined),
                        tooltip: l10n.share,
                        onPressed: () {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(l10n.share)));
                        },
                      ),
                    ],
                  ),
                  PdpHeroSliver(
                    domain: value,
                    onOpenViewer: () => _openViewer(context, value.product),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  SliverToBoxAdapter(child: ProductInfoSection(domain: value)),
                ],
              ),
      ),
      bottomNavigationBar: domain != null
          ? StickyCtaBar(
              total: formatPrice(domain.product.price * quantity),
              onAdd: () => _onAddToCart(context, ref),
              onBuy: () => _onBuyNow(context, ref),
            )
          : (isLoading ? null : const SizedBox.shrink()),
    );
  }
}
