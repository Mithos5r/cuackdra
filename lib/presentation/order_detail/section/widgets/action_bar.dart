import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../data/repositories/app_repository.dart';
import '../../../../domain/order_domain.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../cart/riverpod/cart_provider.dart';

/// Barra de acciones inferior del detalle de pedido: seguimiento para pedidos
/// activos y "añadir todo al carrito / recomprar" para entregados/cancelados.
class OrderActionBar extends ConsumerWidget {
  final String status;
  final List<OrderItemDomain> items;
  final VoidCallback onSupport;

  const OrderActionBar({
    super.key,
    required this.status,
    required this.items,
    required this.onSupport,
  });

  Future<void> _addAllToCart(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final repository = ref.read(appRepositoryProvider);
    try {
      for (final item in items) {
        await repository.addToCart(item.productId.toString(), item.quantity);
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
    // Pedidos activos: seguimiento. Entregados/cancelados: reordenar.
    final (label, icon, onPressed) = switch (status) {
      'preparing' || 'in_transit' => (
        l10n.trackLiveNow,
        Icons.near_me_outlined,
        () {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l10n.trackLiveNow)));
        },
      ),
      'delivered' ||
      _ => (l10n.orderRebuy, Icons.replay, () => _addAllToCart(context, ref)),
    };

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border(top: BorderSide(color: AppColors.warmBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onSupport,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.warmBorder),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  icon: const Icon(Icons.support_agent_outlined, size: 18),
                  label: Text(l10n.supportCuack),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: FilledButton.icon(
                  onPressed: onPressed,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primaryContainer,
                    foregroundColor: AppColors.textPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  icon: Icon(icon, size: 18),
                  label: Text(label),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
