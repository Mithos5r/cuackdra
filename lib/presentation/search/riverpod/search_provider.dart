import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/app_repository.dart';
import '../../../data/mock_data.dart';
import '../../../domain/search_domain.dart';

final searchControllerProvider = Provider<TextEditingController>((ref) {
  final controller = TextEditingController();
  ref.onDispose(controller.dispose);
  return controller;
});

final searchQueryProvider = StateProvider<String>((ref) => '');

final debouncedSearchQueryProvider = StateProvider.autoDispose<String>((ref) {
  ref.watch(searchQueryProvider);
  Timer? timer;
  ref.listen(searchQueryProvider, (_, next) {
    timer?.cancel();
    timer = Timer(const Duration(milliseconds: 300), () {
      ref.controller.state = next;
    });
  });
  ref.onDispose(() => timer?.cancel());
  return ref.read(searchQueryProvider);
});

final activeFilterIdProvider = StateProvider<String>((ref) => 'todos');

/// Filtros de búsqueda (estáticos; los aplica el servidor por slug).
final searchFiltersProvider = Provider<List<SearchFilter>>((ref) {
  return MockData.searchFilters;
});

/// Resultados paginados de búsqueda, reactivos al query (debounced) y al
/// filtro de categoría seleccionado.
final searchResultsProvider = FutureProvider.autoDispose<SearchContentDomain>((
  ref,
) async {
  final query = ref.watch(debouncedSearchQueryProvider).trim();
  final filterId = ref.watch(activeFilterIdProvider);
  final repo = ref.watch(appRepositoryProvider);
  return repo.search(query: query, categoryId: filterId, pageSize: 50);
});
