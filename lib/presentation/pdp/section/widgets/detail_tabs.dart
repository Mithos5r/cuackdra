import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/motion.dart';
import '../../../../domain/pdp_domain.dart';
import '../../../../l10n/app_localizations.dart';

enum DetailTab { descripcion, especificaciones, cuidados }

class DetailTabs extends StatefulWidget {
  final PdpContentDomain domain;

  const DetailTabs({super.key, required this.domain});

  @override
  State<DetailTabs> createState() => _DetailTabsState();
}

class _DetailTabsState extends State<DetailTabs> {
  DetailTab _tab = DetailTab.descripcion;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _TabPill(
              label: l10n.descripcionTab,
              selected: _tab == DetailTab.descripcion,
              onTap: () => setState(() => _tab = DetailTab.descripcion),
            ),
            const SizedBox(width: 8),
            _TabPill(
              label: l10n.especificacionesTab,
              selected: _tab == DetailTab.especificaciones,
              onTap: () => setState(() => _tab = DetailTab.especificaciones),
            ),
            const SizedBox(width: 8),
            _TabPill(
              label: l10n.cuidadosTab,
              selected: _tab == DetailTab.cuidados,
              onTap: () => setState(() => _tab = DetailTab.cuidados),
            ),
          ],
        ),
        const SizedBox(height: 16),
        switch (_tab) {
          DetailTab.descripcion => _Descripcion(domain: widget.domain),
          DetailTab.especificaciones => _Especificaciones(
            domain: widget.domain,
          ),
          DetailTab.cuidados => _Cuidados(domain: widget.domain),
        },
      ],
    );
  }
}

class _TabPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: appMotionDuration(context, const Duration(milliseconds: 200)),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.textPrimary : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(
            color: selected ? AppColors.textPrimary : AppColors.warmBorder,
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: selected ? Colors.white : AppColors.textPrimary,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _Descripcion extends StatelessWidget {
  final PdpContentDomain domain;
  const _Descripcion({required this.domain});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Text(
      l10n.productDescription(
        domain.product.descriptionFull,
        domain.product.series,
      ),
      style: Theme.of(context).textTheme.bodyMedium,
    );
  }
}

class _Especificaciones extends StatelessWidget {
  final PdpContentDomain domain;
  const _Especificaciones({required this.domain});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final spec in domain.specs)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    spec.label,
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: AppColors.textMuted),
                  ),
                ),
                Text(
                  spec.value,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Cuidados extends StatelessWidget {
  final PdpContentDomain domain;
  const _Cuidados({required this.domain});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final tip in domain.careTips)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 3),
                  child: Icon(
                    Icons.check_circle,
                    size: 16,
                    color: AppColors.mintText,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    tip,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
