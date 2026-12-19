import 'package:material_ui/material_ui.dart';
import 'package:cuackdra_ecommerce/presentation/home/section/widgets/home_section/home_section_horizontal_scroll.dart';
import 'package:cuackdra_ecommerce/presentation/home/section/widgets/home_section/home_section_title.dart';

import '../../../domain/home_domain.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/news_card.dart';

class CuackticiasSection extends StatelessWidget {
  final HomeContentDomain domain;

  const CuackticiasSection({super.key, required this.domain});

  @override
  Widget build(BuildContext context) {
    if (domain.cuackticias.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionTitle(title: AppLocalizations.of(context).navCuackticias),
        HomeSectionHorizontalScroll(
          children: (constraints, standardWidth) {
            return domain.cuackticias
                .map(
                  (article) => Padding(
                    padding: const EdgeInsets.only(right: 12.0),
                    child: NewsCard(
                      article: article,
                      width: standardWidth.clamp(120, 240),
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
