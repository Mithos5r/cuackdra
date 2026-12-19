import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

enum StepState { done, current, pending }

/// Barras de progreso del envío según el estado del pedido.
class OrderProgressSteps extends StatelessWidget {
  final String status;

  const OrderProgressSteps({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final current = switch (status) {
      'preparing' => 0,
      'in_transit' => 1,
      'delivered' => 3,
      _ => -1,
    };
    final steps = [
      (l10n.orderReady, Icons.check_outlined),
      (l10n.orderInDelivery, Icons.local_shipping_outlined),
      (l10n.orderAtNest, Icons.home_outlined),
    ];

    return Row(
      children: [
        for (var i = 0; i < steps.length; i++) ...[
          StepDot(
            label: steps[i].$1,
            icon: steps[i].$2,
            state: current >= i + 1
                ? StepState.done
                : current == i
                ? StepState.current
                : StepState.pending,
            cancelled: status == 'cancelled',
          ),
          if (i < steps.length - 1)
            Expanded(
              child: Container(
                height: 2,
                margin: const EdgeInsets.only(bottom: 22),
                color: current > i ? AppColors.primary : AppColors.warmBorder,
              ),
            ),
        ],
      ],
    );
  }
}

class StepDot extends StatelessWidget {
  final String label;
  final IconData icon;
  final StepState state;
  final bool cancelled;

  const StepDot({
    super.key,
    required this.label,
    required this.icon,
    required this.state,
    required this.cancelled,
  });

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color fg;
    switch (state) {
      case StepState.done:
        bg = AppColors.primaryContainer;
        fg = AppColors.onPrimaryContainer;
      case StepState.current:
        bg = AppColors.secondaryContainer;
        fg = AppColors.onSecondaryContainer;
      case StepState.pending:
        bg = AppColors.surfaceContainerHighest;
        fg = AppColors.textMuted;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: cancelled ? AppColors.errorContainer : bg,
            border: state == StepState.current && !cancelled
                ? Border.all(color: AppColors.onSecondaryContainer, width: 2)
                : null,
          ),
          child: Icon(
            icon,
            size: 20,
            color: cancelled ? AppColors.onErrorContainer : fg,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: state == StepState.pending
                ? AppColors.textMuted
                : AppColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
