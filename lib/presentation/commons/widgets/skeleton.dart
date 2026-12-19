import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/app_localizations.dart';

/// Bloque gris estático que representa contenido en carga. No usa animación
/// infinita para no penalizar el rendimiento ni romper `pumpAndSettle`.
class SkeletonBox extends StatelessWidget {
  final double? width;
  final double? height;
  final double radius;

  const SkeletonBox({
    super.key,
    this.width,
    this.height,
    this.radius = AppRadius.sm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

/// Silueta de una tarjeta de producto compacta (home / recomendaciones).
class SkeletonProductCard extends StatelessWidget {
  final double width;
  final double height;

  const SkeletonProductCard({
    super.key,
    this.width = 160,
    this.height = 244,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(color: AppColors.warmBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: width,
                decoration: const BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(AppRadius.xl),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  SkeletonBox(width: 72, height: 12),
                  SizedBox(height: AppSpacing.sm),
                  SkeletonBox(width: 120, height: 14),
                  SizedBox(height: AppSpacing.sm),
                  SkeletonBox(width: 64, height: 14),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Lista vertical de siluetas con semántica de carga para TalkBack.
class SkeletonList extends StatelessWidget {
  final int itemCount;
  final double itemHeight;
  final EdgeInsetsGeometry padding;

  const SkeletonList({
    super.key,
    this.itemCount = 5,
    this.itemHeight = 112,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: l10n.loadingContent,
      liveRegion: true,
      child: ExcludeSemantics(
        child: ListView.separated(
          padding: padding,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: itemCount,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
          itemBuilder: (_, _) => SkeletonBox(height: itemHeight, radius: 24),
        ),
      ),
    );
  }
}

/// Silueta de la pantalla de inicio: banner + dos filas horizontales.
class SkeletonHome extends StatelessWidget {
  const SkeletonHome({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: l10n.loadingContent,
      liveRegion: true,
      child: ExcludeSemantics(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 120),
          physics: const NeverScrollableScrollPhysics(),
          children: [
            const SkeletonBox(height: 180, radius: 28),
            const SizedBox(height: AppSpacing.xl),
            const SkeletonBox(width: 140, height: 18),
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              height: 244,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 3,
                separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
                itemBuilder: (_, _) => const SkeletonProductCard(),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SkeletonBox(width: 160, height: 18),
            const SizedBox(height: AppSpacing.md),
            const SkeletonBox(height: 148, radius: 24),
            const SizedBox(height: AppSpacing.md),
            const SkeletonBox(height: 148, radius: 24),
          ],
        ),
      ),
    );
  }
}

/// Silueta de la ficha de producto: imagen, título, precio y filas de info.
class SkeletonPdp extends StatelessWidget {
  const SkeletonPdp({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: l10n.loadingContent,
      liveRegion: true,
      child: ExcludeSemantics(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            SkeletonBox(height: 320, radius: 28),
            SizedBox(height: AppSpacing.lg),
            SkeletonBox(width: 96, height: 14),
            SizedBox(height: AppSpacing.sm),
            SkeletonBox(width: 220, height: 26),
            SizedBox(height: AppSpacing.md),
            SkeletonBox(width: 120, height: 22),
            SizedBox(height: AppSpacing.xl),
            SkeletonBox(height: 18),
            SizedBox(height: AppSpacing.sm),
            SkeletonBox(height: 18),
            SizedBox(height: AppSpacing.sm),
            SkeletonBox(width: 200, height: 18),
          ],
        ),
      ),
    );
  }
}

/// Silueta de una cuadrícula de dos columnas (favoritos, catálogo).
class SkeletonGrid extends StatelessWidget {
  final int itemCount;

  const SkeletonGrid({super.key, this.itemCount = 6});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: l10n.loadingContent,
      liveRegion: true,
      child: ExcludeSemantics(
        child: GridView.builder(
          padding: const EdgeInsets.all(AppSpacing.lg),
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: AppSpacing.md,
            crossAxisSpacing: AppSpacing.md,
            childAspectRatio: 0.72,
          ),
          itemCount: itemCount,
          itemBuilder: (_, _) => const SkeletonBox(radius: 20),
        ),
      ),
    );
  }
}

/// Spinner con rótulo accesible y región viva para anunciar la carga.
class LoadingIndicator extends StatelessWidget {
  final String? label;
  final double? size;
  final Color? color;
  final double strokeWidth;

  const LoadingIndicator({
    super.key,
    this.label,
    this.size,
    this.color,
    this.strokeWidth = 4,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final indicator = SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        color: color,
      ),
    );
    return Semantics(
      label: label ?? l10n.loadingContent,
      liveRegion: true,
      child: ExcludeSemantics(child: indicator),
    );
  }
}
