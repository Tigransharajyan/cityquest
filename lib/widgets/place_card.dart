import 'package:material_ui/material_ui.dart';

import '../core/app_navigator.dart';
import '../core/theme/app_colors.dart';
import '../models/place.dart';
import 'category_label.dart';
import 'favorite_button.dart';
import 'place_image.dart';

/// One row in a list of places: photo, category, name, short text, address.
///
/// Tapping the row opens the place details screen.
class PlaceCard extends StatelessWidget {
  /// Creates the card.
  ///
  /// @param place place to show
  const PlaceCard({super.key, required this.place});

  /// Size of the square thumbnail.
  static const _imageSize = 92.0;

  /// Space between the thumbnail and the text.
  static const _gap = 14.0;

  /// Left padding of the row.
  static const _leftPadding = 4.0;

  /// Indent for dividers between cards, so a divider starts under the text.
  static const dividerIndent = _leftPadding + _imageSize + _gap;

  final Place place;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return InkWell(
      onTap: () => AppNavigator.openPlace(context, place.id),
      borderRadius: BorderRadius.circular(22),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(_leftPadding, 10, 0, 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox.square(
              dimension: _imageSize,
              child: PlaceImage(
                place: place,
                cacheWidth: 320,
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            const SizedBox(width: _gap),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 2),
                  CategoryLabel(category: place.category),
                  const SizedBox(height: 6),
                  Text(
                    place.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleMedium?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    place.shortDescription,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  _AddressLine(address: place.address),
                ],
              ),
            ),
            FavoriteButton(placeId: place.id),
          ],
        ),
      ),
    );
  }
}

/// Pin icon followed by a one-line address.
class _AddressLine extends StatelessWidget {
  const _AddressLine({required this.address});

  final String address;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.place_outlined, size: 15, color: AppColors.inkFaint),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            address,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
  }
}
