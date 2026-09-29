import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../riverpod/search_provider.dart';
import 'widgets/search_result_card.dart';

class SearchResultsSection extends ConsumerWidget {
  const SearchResultsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(searchResultsProvider);
    final query = ref.watch(debouncedSearchQueryProvider);

    return results.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.cloud_off, color: AppColors.textMuted, size: 48),
              const SizedBox(height: 12),
              Text(
                AppLocalizations.of(context).errorLoadingContent,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => ref.invalidate(searchResultsProvider),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primaryContainer,
                  foregroundColor: AppColors.textPrimary,
                ),
                icon: const Icon(Icons.refresh),
                label: Text(AppLocalizations.of(context).retry),
              ),
            ],
          ),
        ),
      ),
      data: (content) {
        final l10n = AppLocalizations.of(context);
        final products = content.results;
        return CustomScrollView(
          key: const PageStorageKey('search-results'),
          slivers: [
            const SliverToBoxAdapter(child: SizedBox(height: 4)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  query.isEmpty
                      ? l10n.searchResults(products.length)
                      : l10n.searchResultsFor(products.length, query),
                  style: Theme.of(context).textTheme.bodyMedium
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
