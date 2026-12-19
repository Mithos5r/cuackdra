import 'package:material_ui/material_ui.dart';
import 'package:cuackdra_ecommerce/presentation/home/section/widgets/home_section/home_section_horizontal_scroll.dart';
import 'package:cuackdra_ecommerce/presentation/home/section/widgets/home_section/home_section_title.dart';

import '../../../domain/home_domain.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/product_card_wide.dart';

class MasVendidosSection extends StatelessWidget {
  final HomeContentDomain domain;

  const MasVendidosSection({super.key, required this.domain});

  @override
  Widget build(BuildContext context) {
    if (domain.masVendidos.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionTitle(title: AppLocalizations.of(context).navMasVendidos),
        HomeSectionHorizontalScroll(
          children: (constraints, standardWidth) {
            return domain.masVendidos
                .map(
                  (product) => Padding(
                    padding: const EdgeInsets.only(right: 12.0),
                    child: ProductCardWide(
                      product: product,
                      width: standardWidth.clamp(120, 220),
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
