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
  bool _disposed = false;

  @override
  Future<Set<String>> build() async {
    _disposed = false;
    ref.onDispose(() => _disposed = true);
    ref.watch(isAuthenticatedProvider);
    final repository = ref.watch(appRepositoryProvider);
    if (!repository.isAuthenticated) return const <String>{};
    return repository.getFavoriteIds();
  }

  /// Alterna el favorito de [productId] y refleja el resultado en el estado
  /// local. Lanza si la operación falla en el servidor.
  Future<void> toggle(String productId) async {
    if (_disposed) return;
    // Espera a que la lista inicial termine de cargar para no pisar el estado
    // con `{}` si aún estaba en `AsyncLoading`. Si la carga inicial falló se
    // intenta igualmente y el resultado fija el estado.
    try {
      await future;
    } catch (_) {
      // Se continúa con el estado vacío: el servidor es idempotente.
    }
    if (_disposed) return;
    final repository = ref.read(appRepositoryProvider);
    final favorites = state.valueOrNull ?? const <String>{};
    final isFav = favorites.contains(productId);
    if (isFav) {
      await repository.removeFavorite(productId);
    } else {
      await repository.addFavorite(productId);
    }
    if (_disposed) return;
    // Relee el estado más reciente para no perder cambios concurrentes.
    final updated = {...(state.valueOrNull ?? favorites)};
    if (isFav) {
      updated.remove(productId);
    } else {
      updated.add(productId);
    }
    state = AsyncData(updated);
  }
}

/// Función de conveniencia usada por los widgets: alterna un favorito.
Future<void> toggleFavorite(WidgetRef ref, String productId) async {
  await ref.read(favoriteProductIdsProvider.notifier).toggle(productId);
}
