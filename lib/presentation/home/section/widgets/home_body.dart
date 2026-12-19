import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../domain/home_domain.dart';
import '../cuackticias_section.dart';
import '../mas_vendidos_section.dart';
import '../novedades_section.dart';
import 'club_cuackdra_cta.dart';
import 'hero_banner.dart';

class HomeBody extends StatelessWidget {
  final HomeContentDomain domain;

  const HomeBody({super.key, required this.domain});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          const SliverSafeArea(
            minimum: EdgeInsets.only(top: 20, bottom: 28),
            sliver: SliverToBoxAdapter(child: HeroBanner()),
          ),
          SliverToBoxAdapter(child: NovedadesSection(domain: domain)),
          const SliverToBoxAdapter(child: SizedBox(height: 28)),
          SliverToBoxAdapter(child: MasVendidosSection(domain: domain)),
          const SliverToBoxAdapter(child: SizedBox(height: 28)),
          SliverToBoxAdapter(child: CuackticiasSection(domain: domain)),
          const SliverToBoxAdapter(child: SizedBox(height: 28)),
          const SliverToBoxAdapter(child: ClubCuackdraCta()),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}
