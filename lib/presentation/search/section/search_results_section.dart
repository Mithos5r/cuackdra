import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../commons/widgets/empty_state.dart';
import '../../commons/widgets/error_state.dart';
import '../../commons/widgets/skeleton.dart';
import '../riverpod/search_provider.dart';
import 'widgets/search_result_card.dart';

class SearchResultsSection extends ConsumerWidget {
  const SearchResultsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final query = ref.watch(searchQueryProvider).trim();
    final filter = ref.watch(activeFilterIdProvider);
    final isIdle = query.isEmpty && filter == 'todos';

    if (isIdle) {
      return EmptyState(
        icon: Icons.search,
        title: l10n.searchIdleTitle,
        subtitle: l10n.searchIdleSubtitle,
      );
    }

    final results = ref.watch(searchResultsProvider);

    return results.when(
      loading: () => const SkeletonList(itemCount: 6, itemHeight: 152),
      error: (_, error) => ErrorState(
        onRetry: () => ref.invalidate(searchResultsProvider),
        message: errorMessageFor(l10n, error),
      ),
      data: (content) {
        final products = content.results;
        if (products.isEmpty) {
          return EmptyState(
            icon: Icons.search_off,
            title: l10n.searchNoResultsTitle,
            subtitle: l10n.searchNoResultsSubtitle,
            action: FilledButton.icon(
              onPressed: () {
                ref.read(searchQueryProvider.notifier).state = '';
                ref.read(activeFilterIdProvider.notifier).state = 'todos';
                ref.read(searchControllerProvider).clear();
              },
              icon: const Icon(Icons.clear),
              label: Text(l10n.searchClearFilters),
            ),
          );
        }
        final debounced = ref.watch(debouncedSearchQueryProvider).trim();
        return CustomScrollView(
          key: const PageStorageKey('search-results'),
          slivers: [
            const SliverToBoxAdapter(child: SizedBox(height: 4)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Text(
                  debounced.isEmpty
                      ? l10n.searchResults(products.length)
                      : l10n.searchResultsFor(products.length, debounced),
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.textMuted),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(
                top: 8,
                left: 16,
                right: 16,
                bottom: 120,
              ),
              sliver: SliverList.separated(
                itemCount: products.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return SearchResultCard(product: products[index]);
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
