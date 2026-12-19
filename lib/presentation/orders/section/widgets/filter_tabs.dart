import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../domain/order_domain.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/widgets/selectable_pill.dart';
import '../../riverpod/orders_provider.dart';

/// Tabs de filtro del historial de pedidos por estado.
class OrdersFilterTabs extends StatelessWidget {
  final List<OrderListItemDomain> all;

  const OrdersFilterTabs({super.key, required this.all});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    int countOf(String status) => all.where((o) => o.status == status).length;

    final tabs = [
      (null, l10n.filterAll(all.length)),
      ('in_transit', l10n.statusInTransit(countOf('in_transit'))),
      ('preparing', l10n.statusPreparing(countOf('preparing'))),
      ('delivered', l10n.statusDelivered(countOf('delivered'))),
      ('cancelled', l10n.statusCancelled(countOf('cancelled'))),
    ];

    return Consumer(
      builder: (context, ref, _) {
        final selected = ref.watch(ordersFilterProvider);
        return Container(
          height: 44,
          margin: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: tabs.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final (status, label) = tabs[index];
              return SelectablePill(
                label: label,
                selected: selected == status,
                onTap: () =>
                    ref.read(ordersFilterProvider.notifier).state = status,
              );
            },
          ),
        );
      },
    );
  }
}
