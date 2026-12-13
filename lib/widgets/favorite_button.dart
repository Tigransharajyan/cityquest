import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/strings.dart';
import '../core/theme/app_colors.dart';
import '../state/favorites_controller.dart';

/// Where the button is drawn, which decides its background.
enum FavoriteButtonStyle {
  /// Plain icon on a white surface (lists).
  plain,

  /// White circle so the icon stays visible on top of a photo.
  onPhoto,
}

/// Heart button that adds a place to favorites or removes it.
class FavoriteButton extends StatelessWidget {
  /// Creates the button.
  ///
  /// @param placeId id of the place the button controls
  /// @param style visual style, see [FavoriteButtonStyle]
  /// @param showFeedback whether to show a short message after tapping
  const FavoriteButton({
    super.key,
    required this.placeId,
    this.style = FavoriteButtonStyle.plain,
    this.showFeedback = false,
  });

  final String placeId;
  final FavoriteButtonStyle style;
  final bool showFeedback;

  @override
  Widget build(BuildContext context) {
    // `select` rebuilds this button only when *its* place changes state.
    final isFavorite = context.select<FavoritesController, bool>(
      (favorites) => favorites.isFavorite(placeId),
    );
    final idleColor = style == FavoriteButtonStyle.onPhoto
        ? AppColors.ink
        : AppColors.inkFaint;

    final button = IconButton(
      visualDensity: style == FavoriteButtonStyle.plain
          ? VisualDensity.compact
          : VisualDensity.standard,
      tooltip: isFavorite
          ? AppStrings.removeFromFavorites
          : AppStrings.addToFavorites,
      onPressed: () => _toggle(context),
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        transitionBuilder: (child, animation) =>
            ScaleTransition(scale: animation, child: child),
        child: Icon(
          isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          key: ValueKey(isFavorite),
          color: isFavorite ? AppColors.apricot : idleColor,
        ),
      ),
    );

    if (style == FavoriteButtonStyle.plain) return button;
    return Material(
      color: Colors.white.withValues(alpha: 0.94),
      shape: const CircleBorder(),
      child: button,
    );
  }

  /// Switches the favorite state and optionally shows a confirmation.
  ///
  /// @param context build context of the button
  Future<void> _toggle(BuildContext context) async {
    HapticFeedback.selectionClick();
    final messenger = ScaffoldMessenger.maybeOf(context);
    final isNowFavorite = await context.read<FavoritesController>().toggle(
      placeId,
    );
    if (!showFeedback || messenger == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Text(
            isNowFavorite
                ? AppStrings.addedToFavorites
                : AppStrings.removedFromFavorites,
          ),
        ),
      );
  }
}
