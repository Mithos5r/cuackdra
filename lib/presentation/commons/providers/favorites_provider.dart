import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';
import '../../profile/riverpod/profile_provider.dart';

/// Conjunto de ids favoritos del usuario activo. Se hidrata desde la capa de
/// datos al iniciar sesión y queda vacío al cerrarla; los widgets de corazón
/// lo observan para reflejar el estado real en tiempo real.
final favoriteProductIdsProvider =
    AsyncNotifierProvider<FavoriteIdsNotifier, Set<String>>(
      FavoriteIdsNotifier.new,
    );

class FavoriteIdsNotifier extends AsyncNotifier<Set<String>> {
  @override
  Future<Set<String>> build() async {
    ref.watch(isAuthenticatedProvider);
    final repository = ref.watch(appRepositoryProvider);
    if (!repository.isAuthenticated) return const <String>{};
    return repository.getFavoriteIds();
  }

  /// Alterna el favorito de [productId] y refleja el resultado en el estado
  /// local. Lanza si la operación falla en el servidor.
  Future<void> toggle(String productId) async {
    // Espera a que la lista inicial termine de cargar: alternar durante el
    // `AsyncLoading` pisaría el estado con `{}` y el corazón quedaría
    // desincronizado con el servidor.
    await future;
    final repository = ref.read(appRepositoryProvider);
    final favorites = state.requireValue;
    final isFav = favorites.contains(productId);
    if (isFav) {
      await repository.removeFavorite(productId);
    } else {
      await repository.addFavorite(productId);
    }
    final updated = {...favorites};
    isFav ? updated.remove(productId) : updated.add(productId);
    state = AsyncData(updated);
  }
}

/// Función de conveniencia usada por los widgets: alterna un favorito.
Future<void> toggleFavorite(WidgetRef ref, String productId) async {
  await ref.read(favoriteProductIdsProvider.notifier).toggle(productId);
}
