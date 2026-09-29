import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format.dart';
import '../../data/repositories/app_repository.dart';
import '../../l10n/app_localizations.dart';
import '../cart/riverpod/cart_provider.dart';
import '../commons/widgets/cuackdra/screen_app_bar.dart';
import '../order_detail/riverpod/order_detail_provider.dart';
import '../orders/riverpod/orders_provider.dart';
import '../profile/riverpod/profile_provider.dart';
import 'section/widgets/billing_address_form.dart';
import 'section/widgets/checkout_bottom_bar.dart';
import 'section/widgets/checkout_gamification_banner.dart';
import 'section/widgets/checkout_order_summary.dart';
import 'section/widgets/payment_method_selector.dart';
import 'section/widgets/shipping_address_form.dart';

/// Pantalla de tramitación del pedido (paso 2 de 2): dirección de entrega,
/// facturación, método de pago y resumen. Al pagar crea el pedido y navega a
/// la confirmación.
class CheckoutContent extends ConsumerStatefulWidget {
  const CheckoutContent({super.key});

  @override
  ConsumerState<CheckoutContent> createState() => _CheckoutContentState();
}

class _CheckoutContentState extends ConsumerState<CheckoutContent> {
  final GlobalKey<ShippingAddressFormState> _shippingKey =
      GlobalKey<ShippingAddressFormState>();
  final GlobalKey<BillingAddressFormState> _billingKey =
      GlobalKey<BillingAddressFormState>();
  final GlobalKey<PaymentMethodSelectorState> _paymentKey =
      GlobalKey<PaymentMethodSelectorState>();

  String _receiverName = '';
  bool _loading = false;
  bool _prefilled = false;

  void _onReceiverNameChanged(String value) {
    if (value == _receiverName) return;
    setState(() => _receiverName = value);
  }

  Future<void> _placeOrder(AppLocalizations l10n) async {
    final shipping = _shippingKey.currentState?.validate(l10n);
    if (shipping == null) {
      _scrollToTop();
      return;
    }
    final billing = _billingKey.currentState;
    final billingValid = billing?.validate() ?? true;
    if (!billingValid) {
      showSnackLocal(l10n.coBillingNameLabel);
      return;
    }
    final payment = _paymentKey.currentState;
    if (payment == null || !payment.validate(l10n)) {
      showSnackLocal(l10n.coPayCard);
      return;
    }

    setState(() => _loading = true);
    try {
      final billingData = billing?.billingData;
      final detail = await ref
          .read(appRepositoryProvider)
          .placeOrder(
            receiverName: shipping.receiverName,
            address: shipping.address,
            postalCode: shipping.postalCode,
            city: shipping.city,
            phone: shipping.phone,
            paymentMethod: payment.selectedMethod == PaymentMethod.transfer
                ? 'transfer'
                : 'card',
            billingSameAsShipping: billing?.sameAsShipping ?? true,
            billingName: billingData?.name,
            billingTaxId: billingData?.taxId,
            billingPostalCode: billingData?.postal,
            billingAddress: billingData?.address,
          );
      if (!mounted) return;
      // Pedido confirmado: se cierra el grupo de Autofill con guardado para que
      // el sistema ofrezca recordar la dirección y la tarjeta.
      TextInput.finishAutofillContext();
      _invalidateAfterOrder();
      context.pushReplacement(AppRoutes.checkoutConfirmation, extra: detail);
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
      showSnackLocal(l10n.coSubmitEmptyCart);
    }
  }

  void _invalidateAfterOrder() {
    ref.invalidate(cartViewProvider);
    ref.invalidate(ordersAllProvider);
    ref.invalidate(ordersTabProvider);
    ref.invalidate(profileContentProvider);
  }

  /// Rellena los formularios con los datos del último pedido (una sola vez).
  void _maybePrefillFromLastOrder() {
    if (_prefilled) return;
    final orders = ref.watch(ordersAllProvider).valueOrNull;
    if (orders == null || orders.isEmpty) return;
    final shipping = ref
        .watch(orderDetailProvider(orders.first.id))
        .valueOrNull
        ?.shippingInfo;
    if (shipping == null) return;
    _prefilled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _shippingKey.currentState?.prefill(
        ShippingFormData(
          receiverName: shipping.receiverName,
          address: shipping.address,
          postalCode: shipping.postalCode,
          city: shipping.city,
          phone: shipping.phone,
        ),
      );
      _billingKey.currentState?.prefill(
        name: shipping.billingName ?? '',
        taxId: shipping.billingTaxId ?? '',
        postalCode: shipping.billingPostalCode ?? '',
        address: shipping.billingAddress ?? '',
        separate: !shipping.billingSameAsShipping,
      );
    });
  }

  void _scrollToTop() {
    // El validador pinta los errores en el primer campo; centra la vista si no
    // hay scroll offsets de los forms (basta con el scaffold).
  }

  void showSnackLocal(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cartAsync = ref.watch(cartViewProvider);
    final cart = cartAsync.valueOrNull;

    _maybePrefillFromLastOrder();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CuackdraAppBar(
        title: l10n.coAppBarTitle,
        subtitle: l10n.coAppBarSubtitle,
        actions: [
          if (cart != null && cart.items.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryFixed.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.shopping_bag_outlined,
                        size: 15,
                        color: AppColors.onPrimaryContainer,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        l10n.coItemsBadge(cart.itemCount),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: AppColors.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      body: cartAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(
          child: TextButton(
            onPressed: () => ref.invalidate(cartViewProvider),
            child: Text(l10n.retry),
          ),
        ),
        data: (cart) {
          if (cart.items.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.coSubmitEmptyCart,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: AppColors.textMuted),
                ),
              ),
            );
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            child: AutofillGroup(
              onDisposeAction: AutofillContextAction.commit,
              child: Column(
                children: [
                  CheckoutGamificationBanner(
                    cuackPoints: cart.totalCuackPoints,
                  ),
                  const SizedBox(height: 14),
                  ShippingAddressForm(
                    key: _shippingKey,
                    onReceiverNameChanged: _onReceiverNameChanged,
                  ),
                  const SizedBox(height: 14),
                  BillingAddressForm(
                    key: _billingKey,
                    receiverName: _receiverName,
                  ),
                  const SizedBox(height: 14),
                  PaymentMethodSelector(
                    key: _paymentKey,
                    receiverName: _receiverName,
                    onMethodChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 14),
                  CheckoutOrderSummaryWidget(cart: cart),
                  const SizedBox(height: 16),
                  Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.verified_user_outlined,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            l10n.coGuarantee,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppColors.onSurfaceVariant),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: cart != null && cart.items.isNotEmpty
          ? CheckoutBottomBar(
              total: formatCents(cart.totalCents),
              isTransfer:
                  _paymentKey.currentState?.selectedMethod ==
                  PaymentMethod.transfer,
              loading: _loading,
              onPay: () => _placeOrder(l10n),
            )
          : null,
    );
  }
}
