import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/errors/app_error.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../data/repositories/app_repository.dart';
import '../../../../domain/order_domain.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../cart/riverpod/cart_provider.dart';

/// Barra de acciones inferior del detalle de pedido: seguimiento para pedidos
/// activos y "añadir todo al carrito / recomprar" para entregados/cancelados.
class OrderActionBar extends ConsumerStatefulWidget {
  final String status;
  final List<OrderItemDomain> items;
  final VoidCallback onSupport;

  const OrderActionBar({
    super.key,
    required this.status,
    required this.items,
    required this.onSupport,
  });

  @override
  ConsumerState<OrderActionBar> createState() => _OrderActionBarState();
}

class _OrderActionBarState extends ConsumerState<OrderActionBar> {
  bool _busy = false;

  Future<void> _addAllToCart() async {
    if (_busy) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final container = ProviderScope.containerOf(context, listen: false);
    final repository = ref.read(appRepositoryProvider);
    setState(() => _busy = true);
    try {
      for (final item in widget.items) {
        await repository.addToCart(item.productId.toString(), item.quantity);
      }
      container.invalidate(cartViewProvider);
      messenger.showSnackBar(SnackBar(content: Text(l10n.addedToCart)));
    } catch (e) {
      // Refresca el carrito para reflejar lo que sí se llegó a añadir.
      container.invalidate(cartViewProvider);
      messenger.showSnackBar(
        SnackBar(content: Text(appErrorUserMessage(l10n, e))),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Pedidos activos: seguimiento. Entregados/cancelados: reordenar.
    final isTracking = widget.status == 'preparing' || widget.status == 'in_transit';
    final label = isTracking ? l10n.trackLiveNow : l10n.orderRebuy;
    final icon = isTracking ? Icons.near_me_outlined : Icons.replay;
    final onPressed = isTracking
        ? () {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(l10n.trackLiveNow)));
          }
        : (_busy ? null : _addAllToCart);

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
                  onPressed: widget.onSupport,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.warmBorder),
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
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
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  ),
                  icon: _busy
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Icon(icon, size: 18),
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
