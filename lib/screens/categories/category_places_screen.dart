import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/strings.dart';
import '../../core/theme/category_style.dart';
import '../../models/place_category.dart';
import '../../state/catalog_controller.dart';
import '../../widgets/place_card.dart';

/// List of the places of one category under a colored collapsing header.
class CategoryPlacesScreen extends StatelessWidget {
  /// Creates the screen.
  ///
  /// @param category category whose places are listed
  const CategoryPlacesScreen({super.key, required this.category});

  final PlaceCategory category;

  @override
  Widget build(BuildContext context) {
    final places = context.watch<CatalogController>().placesIn(category);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 210,
            backgroundColor: category.color,
            foregroundColor: Colors.white,
            systemOverlayStyle: SystemUiOverlayStyle.light,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsetsDirectional.only(
                start: 56,
                bottom: 16,
                end: 16,
              ),
              title: Text(
                category.label,
                style: textTheme.titleLarge?.copyWith(color: Colors.white),
              ),
              background: Stack(
                children: [
                  // Oversized faded icon as a decorative watermark.
                  Positioned(
                    right: -24,
                    bottom: -36,
                    child: Icon(
                      category.icon,
                      size: 210,
                      color: Colors.white.withValues(alpha: 0.13),
                    ),
                  ),
                  Positioned(
                    left: 56,
                    bottom: 52,
                    child: Text(
                      AppStrings.placesCount(places.length),
                      style: textTheme.labelLarge?.copyWith(
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              12,
              12,
              12,
              MediaQuery.paddingOf(context).bottom + 24,
            ),
            sliver: SliverList.separated(
              itemCount: places.length,
              itemBuilder: (context, index) => PlaceCard(place: places[index]),
              separatorBuilder: (_, _) =>
                  const Divider(indent: PlaceCard.dividerIndent, endIndent: 8),
            ),
          ),
        ],
      ),
    );
  }
}
