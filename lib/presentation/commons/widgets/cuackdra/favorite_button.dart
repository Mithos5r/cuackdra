import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_error.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../providers/favorites_provider.dart';

class FavoriteButton extends ConsumerStatefulWidget {
  final String productId;

  const FavoriteButton({super.key, required this.productId});

  @override
  ConsumerState<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends ConsumerState<FavoriteButton> {
  bool _busy = false;

  Future<void> _toggle(AppLocalizations l10n) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await toggleFavorite(ref, widget.productId);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(appErrorUserMessage(l10n, e))),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final favorites = ref.watch(favoriteProductIdsProvider).valueOrNull;
    final isFav = favorites?.contains(widget.productId) ?? false;
    final tooltip = isFav ? l10n.favoriteRemove : l10n.favoriteAdd;

    return Tooltip(
      message: tooltip,
      child: Semantics(
        label: tooltip,
        button: true,
        toggled: isFav,
        child: Material(
          color: Colors.white,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: _busy ? null : () => _toggle(l10n),
            customBorder: const CircleBorder(),
            child: SizedBox.square(
              dimension: 44,
              child: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                size: 18,
                color: isFav ? AppColors.babyPink : AppColors.textMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
