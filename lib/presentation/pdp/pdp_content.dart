import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../data/repositories/app_repository.dart';
import '../../domain/pdp_domain.dart';
import '../../l10n/app_localizations.dart';
import '../commons/widgets/color_tint.dart';
import '../commons/widgets/cuackdra_image.dart';
import 'riverpod/pdp_provider.dart';
import 'section/product_info_section.dart';
import 'section/viewer_3d_section.dart';

class PdpContent extends ConsumerWidget {
  final String productId;

  const PdpContent({super.key, required this.productId});

  void _openViewer(BuildContext context) {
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
              const Expanded(child: Viewer3dSection()),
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
      await ref
          .read(appRepositoryProvider)
          .addToCart(productId, ref.read(pdpQuantityProvider(productId)));
      messenger.showSnackBar(SnackBar(content: Text(l10n.addedToCart)));
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.errorLoadingContent)),
      );
    }
  }

  void _onBuyNow(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.goToCheckout)));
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
        error: (_, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.cloud_off,
                  color: AppColors.textMuted,
                  size: 48,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.errorLoadingContent,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () =>
                      ref.invalidate(pdpProductProvider(productId)),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primaryContainer,
                    foregroundColor: AppColors.textPrimary,
                  ),
                  icon: const Icon(Icons.refresh),
                  label: Text(l10n.retry),
                ),
              ],
            ),
          ),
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
                          ScaffoldMessenger.of(context)
                              .showSnackBar(SnackBar(content: Text(l10n.share)));
                        },
                      ),
                    ],
                  ),
                  _HeroSliver(
                    domain: value,
                    onOpenViewer: () => _openViewer(context),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  SliverToBoxAdapter(child: ProductInfoSection(domain: value)),
                ],
              ),
      ),
      bottomNavigationBar: domain != null
          ? _StickyCtaBar(
              total: (domain.product.price * quantity).toStringAsFixed(2),
              onAdd: () => _onAddToCart(context, ref),
              onBuy: () => _onBuyNow(context),
            )
          : (isLoading
              ? null
              : const _DisabledCtaBar()),
    );
  }
}

class _HeroSliver extends ConsumerWidget {
  final PdpContentDomain domain;
  final VoidCallback onOpenViewer;

  const _HeroSliver({required this.domain, required this.onOpenViewer});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final product = domain.product;

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: GestureDetector(
          onTap: onOpenViewer,
          child: Container(
            height: 320,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  ProductTint.parse(product.tintColorHex),
                  ProductTint.parse(product.tintColorHex)
                      .withValues(alpha: 0.6),
                ],
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: CuackdraImage(product.imageUrl, fit: BoxFit.contain),
                  ),
                ),
                Align(
                  alignment: .bottomCenter,
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.textPrimary,
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: AppTheme.elevatedShadow,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.threed_rotation,
                          color: Colors.white,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          l10n.viewer360Label,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.babyPink,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      l10n.editionLimited,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.tertiary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                if (product.serialNumber?.toString() case final serialNumber?
                    when serialNumber.isNotEmpty)
                  Align(
                    alignment: AlignmentGeometry.topRight,
                    child: Container(
                      margin: const EdgeInsets.all(16),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        l10n.serialBadge(
                          serialNumber.padLeft(3, '0'),
                          product.totalEdition ?? 0,
                        ),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DisabledCtaBar extends StatelessWidget {
  const _DisabledCtaBar();

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}

class _StickyCtaBar extends StatelessWidget {
  final String total;
  final VoidCallback onAdd;
  final VoidCallback onBuy;

  const _StickyCtaBar({
    required this.total,
    required this.onAdd,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        boxShadow: AppTheme.elevatedShadow,
        border: Border(top: BorderSide(color: AppColors.warmBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onAdd,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.warmBorder),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(l10n.add),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: FilledButton(
                  onPressed: onBuy,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primaryContainer,
                    foregroundColor: AppColors.textPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(l10n.buyNowWithPrice('\$$total')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}