import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_tokens.dart';
import '../../core/errors/app_error.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format.dart';
import '../../domain/product.dart';
import '../../l10n/app_localizations.dart';
import '../cart/riverpod/cart_provider.dart';
import '../commons/widgets/error_state.dart';
import '../commons/widgets/skeleton.dart';
import 'riverpod/pdp_provider.dart';
import 'section/product_info_section.dart';
import 'section/viewer_3d_section.dart';
import 'section/widgets/pdp_hero_sliver.dart';
import 'section/widgets/sticky_cta_bar.dart';

class PdpContent extends ConsumerStatefulWidget {
  final String productId;

  const PdpContent({super.key, required this.productId});

  @override
  ConsumerState<PdpContent> createState() => _PdpContentState();
}

class _PdpContentState extends ConsumerState<PdpContent> {
  bool _busy = false;

  String get productId => widget.productId;

  void _openViewer(Product product) {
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
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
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

  Future<bool> _addToCart() async {
    if (_busy) return false;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final quantity = ref.read(pdpQuantityProvider(productId));
    setState(() => _busy = true);
    try {
      await addToCartProduct(ref, productId, quantity);
      messenger.showSnackBar(SnackBar(content: Text(l10n.addedToCart)));
      return true;
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(appErrorUserMessage(l10n, e))),
      );
      return false;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _onAddToCart() async {
    await _addToCart();
  }

  Future<void> _onBuyNow() async {
    final ok = await _addToCart();
    if (!ok || !mounted) return;
    context.push(AppRoutes.cart);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final asyncDomain = ref.watch(pdpProductProvider(productId));
    final quantity = ref.watch(pdpQuantityProvider(productId));

    final domain = asyncDomain.valueOrNull;
    final isLoading = asyncDomain.isLoading;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: asyncDomain.when(
        loading: () => const SkeletonPdp(),
        error: (_, error) => ErrorState(
          onRetry: () => ref.invalidate(pdpProductProvider(productId)),
          message: errorMessageFor(l10n, error),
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
                    onOpenViewer: () => _openViewer(value.product),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  SliverToBoxAdapter(child: ProductInfoSection(domain: value)),
                ],
              ),
      ),
      bottomNavigationBar: domain != null
          ? StickyCtaBar(
              total: formatPrice(domain.product.price * quantity),
              onAdd: _busy ? null : _onAddToCart,
              onBuy: _busy ? null : _onBuyNow,
            )
          : (isLoading ? null : const SizedBox.shrink()),
    );
  }
}
