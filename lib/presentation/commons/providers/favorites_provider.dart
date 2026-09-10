import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';

/// Set local de ids favoritos (el widget de corazón lo lee/actualiza).
final favoriteProductIdsProvider = StateProvider<Set<String>>(
  (ref) => <String>{},
);

/// Alterna un favorito a través de la capa de datos y refleja el resultado en
/// el estado local. Lanza si la operación falla en el servidor.
Future<void> toggleFavorite(WidgetRef ref, String productId) async {
  final repository = ref.read(appRepositoryProvider);
  final favorites = ref.read(favoriteProductIdsProvider);
  final isFav = favorites.contains(productId);

  if (isFav) {
    await repository.removeFavorite(productId);
  } else {
    await repository.addFavorite(productId);
  }

  final updated = {...favorites};
  isFav ? updated.remove(productId) : updated.add(productId);
  ref.read(favoriteProductIdsProvider.notifier).state = updated;
}