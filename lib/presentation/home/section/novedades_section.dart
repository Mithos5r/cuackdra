import 'package:material_ui/material_ui.dart';

import 'package:cuackdra_ecommerce/presentation/home/section/widgets/home_section/home_section_horizontal_scroll.dart';
import 'package:cuackdra_ecommerce/presentation/home/section/widgets/home_section/home_section_title.dart';

import '../../../domain/home_domain.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/product_card_compact.dart';

class NovedadesSection extends StatelessWidget {
  final HomeContentDomain domain;

  const NovedadesSection({super.key, required this.domain});

  @override
  Widget build(BuildContext context) {
    if (domain.novedades.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        HomeSectionTitle(title: AppLocalizations.of(context).navNovedades),
        HomeSectionHorizontalScroll(
          children: (constraints, standardWidth) {
            return domain.novedades
                .map(
                  (product) => Padding(
                    padding: const EdgeInsets.only(right: 12.0),
                    child: ProductCardCompact(
                      product: product,
                      width: standardWidth.clamp(120, 160),
                    ),
                  ),
                )
                .toList();
          },
        ),
      ],
    );
  }
}
