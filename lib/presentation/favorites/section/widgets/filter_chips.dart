import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/product.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../commons/widgets/selectable_pill.dart';
import '../../riverpod/favorites_provider.dart';

/// Chips de filtro de la galería de favoritos.
class FavoritesFilterChips extends ConsumerWidget {
  final List<Product> products;

  const FavoritesFilterChips({super.key, required this.products});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final selected = ref.watch(favoritesFilterProvider);

    final chips = [
      ('all', l10n.filterAll(products.length)),
      ('dev', l10n.filterSeriesDev),
      ('limited', l10n.filterLimitedEdition),
      ('sale', l10n.filterOnSale),
      ('glow', l10n.filterGlow),
    ];

    return Container(
      height: 44,
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: chips.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final (id, label) = chips[index];
          return SelectablePill(
            label: label,
            enabled: filterFavorites(products, id).isNotEmpty,
            selected: selected == id,
            onTap: () => ref.read(favoritesFilterProvider.notifier).state = id,
          );
        },
      ),
    );
  }
}
