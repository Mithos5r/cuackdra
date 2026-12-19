import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

/// Metadatos de presentación por estado de pedido.
class OrderStatusMeta {
  final String status;
  final String label;
  final IconData icon;
  final Color color;
  final Color container;
  final Color textColor;

  const OrderStatusMeta({
    required this.status,
    required this.label,
    required this.icon,
    required this.color,
    required this.container,
    required this.textColor,
  });
}

OrderStatusMeta orderStatusMeta(
  String status,
  String labelInTransit,
  String labelPreparing,
  String labelDelivered,
  String labelCancelled,
) {
  switch (status) {
    case 'preparing':
      return OrderStatusMeta(
        status: status,
        label: labelPreparing,
        icon: Icons.inventory_2_outlined,
        color: AppColors.primaryContainer,
        container: AppColors.primaryFixed,
        textColor: AppColors.onPrimaryContainer,
      );
    case 'in_transit':
      return OrderStatusMeta(
        status: status,
        label: labelInTransit,
        icon: Icons.local_shipping_outlined,
        color: AppColors.skyBlue,
        container: AppColors.secondaryContainer,
        textColor: AppColors.onSecondaryContainer,
      );
    case 'delivered':
      return OrderStatusMeta(
        status: status,
        label: labelDelivered,
        icon: Icons.check_circle_outline,
        color: AppColors.mintContainer,
        container: AppColors.mintContainer,
        textColor: AppColors.mintText,
      );
    default:
      return OrderStatusMeta(
        status: status,
        label: labelCancelled,
        icon: Icons.cancel_outlined,
        color: AppColors.errorContainer,
        container: AppColors.errorContainer,
        textColor: AppColors.onErrorContainer,
      );
  }
}
