import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';
import '../../../domain/product.dart';
import '../../commons/providers/favorites_provider.dart';
import '../../home/riverpod/home_provider.dart';

/// Filtro activo de la galería de favoritos.
final favoritesFilterProvider = StateProvider<String>((ref) => 'all');

/// Caché de productos completos de la lista de favoritos. Observa los ids
/// favoritos solo para resincronizar la caché en segundo plano; la pantalla
/// deriva su contenido de [visibleFavoriteProductsProvider], por lo que
/// alternar un corazón no recarga la página.
final favoriteProductsProvider = FutureProvider<List<Product>>((ref) async {
  ref.watch(favoriteProductIdsProvider);
  return ref.watch(appRepositoryProvider).getFavoriteProducts();
});

/// Productos favoritos visibles, derivado de forma síncrona de la caché y de
/// otros catálogos en memoria. Alternar un corazón actualiza [List] al instante
/// sin llamadas de red ni estados de carga.
final visibleFavoriteProductsProvider = Provider<List<Product>>((ref) {
  final ids =
      ref.watch(favoriteProductIdsProvider).valueOrNull ?? const <String>{};
  final cached =
      ref.watch(favoriteProductsProvider).valueOrNull ?? const <Product>[];
  final home = ref.watch(homeContentProvider).valueOrNull;
  // Las listas de la home sirven de caché para resolver ids que la respuesta
  // de favoritos no trae (pats guardados que no están en la primera página).
  final inHome = [
    ...?home?.masVendidos,
    ...?home?.novedades,
    ...?home?.favoritos,
  ];
  final byId = <String, Product>{
    for (final product in cached) product.id: product,
    for (final product in inHome) product.id: product,
  };
  return [
    for (final id in ids)
      if (byId[id] != null) byId[id]!,
  ];
});

/// Aplica los chips de filtro de la galería de favoritos.
List<Product> filterFavorites(List<Product> products, String filter) {
  switch (filter) {
    case 'dev':
      return products
          .where(
            (p) =>
                p.series.toLowerCase().contains('dev') ||
                p.name.toLowerCase().contains('debug'),
          )
          .toList();
    case 'limited':
      return products
          .where((p) => p.badges.any((b) => b.contains('Limitad')))
          .toList();
    case 'sale':
      return products.where((p) => p.originalPrice != null).toList();
    case 'glow':
      return products
          .where((p) => p.series.toLowerCase().contains('glow'))
          .toList();
    default:
      return products;
  }
}
