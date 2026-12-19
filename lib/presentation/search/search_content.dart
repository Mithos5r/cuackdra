import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_tokens.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/search_domain.dart';
import '../../l10n/app_localizations.dart';
import 'riverpod/search_provider.dart';
import 'section/search_results_section.dart';
import 'section/widgets/category_chip.dart';
import 'section/widgets/search_header.dart';

class SearchContent extends ConsumerWidget {
  const SearchContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filters = ref.watch(searchFiltersProvider);
    final activeFilter = ref.watch(activeFilterIdProvider);
    final query = ref.watch(searchQueryProvider);
    final controller = ref.watch(searchControllerProvider);
    final isIdle = query.trim().isEmpty && activeFilter == 'todos';
    final resultsAsync = isIdle ? null : ref.watch(searchResultsProvider);
    final totalCount = resultsAsync?.isLoading == true
        ? null
        : resultsAsync?.valueOrNull?.totalCount;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            SearchHeader(
              controller: controller,
              query: query,
              onQueryChanged: (v) =>
                  ref.read(searchQueryProvider.notifier).state = v,
              onClear: () {
                ref.read(searchQueryProvider.notifier).state = '';
                controller.clear();
              },
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Row(
                children: [
                  ...filters.map(
                    (f) => Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: CategoryChip(
                        label: _filterLabel(l10n, f, activeFilter, totalCount),
                        selected: activeFilter == f.id,
                        onTap: () =>
                            ref.read(activeFilterIdProvider.notifier).state =
                                f.id,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Expanded(child: SearchResultsSection()),
          ],
        ),
      ),
    );
  }

  String _filterLabel(
    AppLocalizations l10n,
    SearchFilter filter,
    String activeFilterId,
    int? totalCount,
  ) {
    if (filter.id == 'todos') {
      return l10n.filterAllPlain;
    }
    final label = switch (filter.id) {
      'clasicos' => l10n.filterClasicos,
      'profesiones' => l10n.filterProfesiones,
      'fantasia' => l10n.filterFantasia,
      'cine' => l10n.filterCine,
      'oro' => l10n.filterOro,
      _ => filter.label,
    };
    if (filter.id == activeFilterId && totalCount != null) {
      return '$label ($totalCount)';
    }
    return label;
  }
}
