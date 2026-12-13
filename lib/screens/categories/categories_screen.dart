import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/app_navigator.dart';
import '../../core/strings.dart';
import '../../core/theme/category_style.dart';
import '../../models/place.dart';
import '../../models/place_category.dart';
import '../../state/catalog_controller.dart';
import '../../widgets/place_image.dart';

/// Second tab: one large colored tile per category.
class CategoriesScreen extends StatelessWidget {
  /// Creates the categories screen.
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogController>();
    final textTheme = Theme.of(context).textTheme;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: EdgeInsets.fromLTRB(20, 16, 20, bottomInset + 24),
        children: [
          Text(AppStrings.categoriesTitle, style: textTheme.displaySmall),
          const SizedBox(height: 8),
          Text(AppStrings.categoriesSubtitle, style: textTheme.bodyMedium),
          const SizedBox(height: 24),
          for (final category in PlaceCategory.values)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _CategoryTile(
                category: category,
                places: catalog.placesIn(category),
              ),
            ),
        ],
      ),
    );
  }
}

/// Colored tile: name, description, small round photos and a big count.
class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category, required this.places});

  final PlaceCategory category;
  final List<Place> places;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: category.color,
      borderRadius: BorderRadius.circular(28),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => AppNavigator.openCategory(context, category),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.label,
                      style: textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontSize: 22,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      category.description,
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.82),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _ThumbnailStack(places: places, ringColor: category.color),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${places.length}',
                style: textTheme.displaySmall?.copyWith(
                  color: Colors.white,
                  fontSize: 64,
                  height: 0.9,
                  letterSpacing: -2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Up to four overlapping round photos, like a stack of avatars.
class _ThumbnailStack extends StatelessWidget {
  const _ThumbnailStack({required this.places, required this.ringColor});

  static const _size = 40.0;
  static const _overlapStep = 28.0;
  static const _maxThumbnails = 4;

  final List<Place> places;
  final Color ringColor;

  @override
  Widget build(BuildContext context) {
    final shown = places.take(_maxThumbnails).toList();
    if (shown.isEmpty) return const SizedBox(height: _size);
    return SizedBox(
      height: _size,
      width: _size + (shown.length - 1) * _overlapStep,
      child: Stack(
        children: [
          for (var i = 0; i < shown.length; i++)
            Positioned(
              left: i * _overlapStep,
              child: Container(
                width: _size,
                height: _size,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: ringColor,
                  shape: BoxShape.circle,
                ),
                child: PlaceImage(
                  place: shown[i],
                  cacheWidth: 120,
                  borderRadius: BorderRadius.circular(_size),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
