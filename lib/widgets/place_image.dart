import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/category_style.dart';
import '../models/place.dart';

/// Cover photo of a place with a graceful fallback.
///
/// If the place has no photo, or the image file cannot be decoded, a soft
/// colored box with the category icon is shown instead of an error.
class PlaceImage extends StatelessWidget {
  /// Creates the image.
  ///
  /// @param place place whose cover photo is shown
  /// @param borderRadius rounding of the corners
  /// @param cacheWidth decode width in pixels; smaller values save memory
  ///   for thumbnails
  const PlaceImage({
    super.key,
    required this.place,
    this.borderRadius = BorderRadius.zero,
    this.cacheWidth,
  });

  final Place place;
  final BorderRadius borderRadius;
  final int? cacheWidth;

  @override
  Widget build(BuildContext context) {
    final photo = place.coverPhoto;
    final fallback = _ImageFallback(place: place);
    return ClipRRect(
      borderRadius: borderRadius,
      child: photo == null
          ? fallback
          : Image.asset(
              photo.asset,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              cacheWidth: cacheWidth,
              semanticLabel: place.name,
              frameBuilder: _fadeIn,
              errorBuilder: (_, _, _) => fallback,
            ),
    );
  }
}

/// Shows a soft tinted box while the photo decodes, then fades it in.
///
/// @param context build context
/// @param child the decoded image
/// @param frame index of the decoded frame, `null` while still loading
/// @param wasSynchronouslyLoaded `true` when the image was already cached
/// @return the image wrapped in a fade animation
Widget _fadeIn(
  BuildContext context,
  Widget child,
  int? frame,
  bool wasSynchronouslyLoaded,
) {
  if (wasSynchronouslyLoaded) return child;
  return ColoredBox(
    color: AppColors.mist,
    child: AnimatedOpacity(
      opacity: frame == null ? 0 : 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      child: child,
    ),
  );
}

/// Placeholder shown when a photo is missing.
class _ImageFallback extends StatelessWidget {
  const _ImageFallback({required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    final color = place.category.color;
    return ColoredBox(
      color: color.withValues(alpha: 0.14),
      child: Center(child: Icon(place.category.icon, color: color, size: 36)),
    );
  }
}
