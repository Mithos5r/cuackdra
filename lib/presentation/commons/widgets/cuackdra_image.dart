import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

/// Imagen de red con caché. Método mixto: usa cache en disco y permite
/// fallback a un placeholder local si la red no está disponible.
class CuackdraImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;

  const CuackdraImage(
    this.url, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.backgroundColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final memCacheWidth = width != null && width!.isFinite
        ? (width! * dpr).round()
        : null;
    final memCacheHeight = height != null && height!.isFinite
        ? (height! * dpr).round()
        : null;
    Widget image = CachedNetworkImage(
      imageUrl: url,
      width: width,
      height: height,
      fit: fit,
      memCacheWidth: memCacheWidth,
      memCacheHeight: memCacheHeight,
      placeholder: (context, url) => _placeholder(),
      errorWidget: (context, url, error) => _placeholder(),
    );

    if (borderRadius != null) {
      image = ClipRRect(borderRadius: borderRadius!, child: image);
    }

    return image;
  }

  Widget _placeholder() {
    return Container(
      width: width,
      height: height,
      color: backgroundColor ?? AppColors.surfaceContainer,
      alignment: Alignment.center,
      child: const Icon(
        Icons.emoji_nature_outlined,
        color: AppColors.periwinkle,
        size: 32,
      ),
    );
  }
}
