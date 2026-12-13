import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../models/place.dart';
import '../../state/catalog_controller.dart';
import '../../widgets/category_label.dart';
import '../../widgets/common.dart';
import '../../widgets/favorite_button.dart';
import '../../widgets/place_image.dart';
import 'widgets/place_info_widgets.dart';

/// Full information about one place: photo, key facts, address with a map
/// button, history, interesting facts, related quests and photo credits.
class PlaceDetailsScreen extends StatelessWidget {
  /// Creates the screen.
  ///
  /// @param placeId id of the place to show
  const PlaceDetailsScreen({super.key, required this.placeId});

  final String placeId;

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogController>();
    final place = catalog.placeById(placeId);
    if (place == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyState(
          icon: Icons.location_off_outlined,
          title: AppStrings.placeNotFound,
        ),
      );
    }

    final relatedQuests = catalog.questsForPlace(place.id);
    final textTheme = Theme.of(context).textTheme;
    final photo = place.coverPhoto;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _PhotoAppBar(place: place),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              20,
              0,
              20,
              MediaQuery.paddingOf(context).bottom + 32,
            ),
            sliver: SliverList.list(
              children: [
                CategoryLabel(category: place.category),
                const SizedBox(height: 10),
                Text(place.name, style: textTheme.headlineMedium),
                const SizedBox(height: 10),
                Text(
                  place.shortDescription,
                  style: textTheme.bodyLarge?.copyWith(
                    color: AppColors.inkSoft,
                  ),
                ),
                const SizedBox(height: 24),
                InfoStrip(place: place),
                const SizedBox(height: 14),
                AddressCard(place: place),
                DetailsSection(
                  title: AppStrings.aboutPlace,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final paragraph in place.paragraphs)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Text(paragraph, style: textTheme.bodyLarge),
                        ),
                    ],
                  ),
                ),
                DetailsSection(
                  title: AppStrings.facts,
                  child: FactsList(facts: place.facts),
                ),
                if (relatedQuests.isNotEmpty)
                  DetailsSection(
                    title: AppStrings.relatedQuests,
                    child: Column(
                      children: [
                        for (final quest in relatedQuests)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: RelatedQuestTile(quest: quest),
                          ),
                      ],
                    ),
                  ),
                if (photo != null) ...[
                  const SizedBox(height: 20),
                  PhotoCredit(photo: photo),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Collapsing header with the photo, round "back" and "favorite" buttons and
/// a white rounded edge that overlaps the photo like a sheet.
class _PhotoAppBar extends StatelessWidget {
  const _PhotoAppBar({required this.place});

  static const _sheetRadius = 28.0;

  final Place place;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      stretch: true,
      expandedHeight: 360,
      backgroundColor: AppColors.paper,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      leading: Padding(
        padding: const EdgeInsets.all(6),
        child: Material(
          color: Colors.white.withValues(alpha: 0.94),
          shape: const CircleBorder(),
          child: IconButton(
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            icon: const Icon(Icons.arrow_back_rounded, color: AppColors.ink),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 10),
          child: FavoriteButton(
            placeId: place.id,
            style: FavoriteButtonStyle.onPhoto,
            showFeedback: true,
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        background: PlaceImage(place: place, cacheWidth: 1280),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(_sheetRadius),
        child: Container(
          height: _sheetRadius,
          decoration: const BoxDecoration(
            color: AppColors.paper,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(_sheetRadius),
            ),
          ),
        ),
      ),
    );
  }
}
