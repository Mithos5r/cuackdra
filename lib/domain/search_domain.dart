import 'product.dart';

class SearchFilter {
  final String id;
  final String label;

  const SearchFilter({required this.id, required this.label});
}

class SearchContentDomain {
  final List<SearchFilter> filters;
  final List<Product> results;
  final int totalCount;

  const SearchContentDomain({
    required this.filters,
    required this.results,
    this.totalCount = 0,
  });
}
