import 'package:material_ui/material_ui.dart';

import '../../../core/app_navigator.dart';
import '../../../core/strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/place.dart';
import '../../../widgets/category_label.dart';
import '../../../widgets/favorite_button.dart';
import '../../../widgets/place_image.dart';

/// Big photo card that highlights one place every day.
class PlaceOfTheDayCard extends StatelessWidget {
  /// Creates the card.
  ///
  /// @param place today's place
  const PlaceOfTheDayCard({super.key, required this.place});

  /// Height of the card in logical pixels.
  static const _height = 380.0;

  final Place place;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SizedBox(
      height: _height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
            Positioned.fill(child: PlaceImage(place: place, cacheWidth: 1000)),
            // Dark gradient at the bottom keeps white text readable.
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0, 0.4, 1],
                    colors: [
                      Color(0x00000000),
                      Color(0x0F000000),
                      Color(0xD9000000),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 20,
              right: 20,
              bottom: 22,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CategoryLabel(category: place.category, onDark: true),
                  const SizedBox(height: 8),
                  Text(
                    place.name,
                    style: textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    place.shortDescription,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.88),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Text(
                        AppStrings.details,
                        style: textTheme.labelLarge?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Transparent ink layer on top of the photo for the tap ripple.
            Positioned.fill(
              child: Material(
                type: MaterialType.transparency,
                child: InkWell(
                  onTap: () => AppNavigator.openPlace(context, place.id),
                ),
              ),
            ),
            const Positioned(top: 16, left: 16, child: _DayBadge()),
            Positioned(
              top: 10,
              right: 10,
              child: FavoriteButton(
                placeId: place.id,
                style: FavoriteButtonStyle.onPhoto,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Apricot label "Օրվա վայրը" in the top-left corner of the card.
class _DayBadge extends StatelessWidget {
  const _DayBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 6, 12, 6),
      decoration: BoxDecoration(
        color: AppColors.apricot,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.wb_sunny_rounded, color: Colors.white, size: 16),
          const SizedBox(width: 6),
          Text(
            AppStrings.placeOfTheDay,
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
