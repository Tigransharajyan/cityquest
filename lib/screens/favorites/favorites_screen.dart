import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../models/place.dart';
import '../../state/catalog_controller.dart';
import '../../state/favorites_controller.dart';
import '../../widgets/common.dart';
import '../../widgets/place_card.dart';

/// Fourth tab: places the user saved. Swipe a row left to remove it; the
/// message that appears has an "undo" button.
class FavoritesScreen extends StatelessWidget {
  /// Creates the favorites screen.
  ///
  /// @param onExplore called by the empty-state button to open the first tab
  const FavoritesScreen({super.key, required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final allPlaces = context.watch<CatalogController>().places;
    final places = context.watch<FavoritesController>().favoritePlaces(
      allPlaces,
    );
    final textTheme = Theme.of(context).textTheme;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.favoritesTitle,
                    style: textTheme.displaySmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppStrings.placesCount(places.length),
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          if (places.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: EdgeInsets.only(bottom: bottomInset),
                child: EmptyState(
                  icon: Icons.favorite_border_rounded,
                  title: AppStrings.favoritesEmptyTitle,
                  message: AppStrings.favoritesEmptyText,
                  actionLabel: AppStrings.explorePlaces,
                  onAction: onExplore,
                ),
              ),
            )
          else ...[
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              sliver: SliverList.separated(
                itemCount: places.length,
                itemBuilder: (context, index) =>
                    _DismissibleFavorite(place: places[index], index: index),
                separatorBuilder: (_, _) => const Divider(
                  indent: PlaceCard.dividerIndent,
                  endIndent: 8,
                ),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: bottomInset + 24)),
          ],
        ],
      ),
    );
  }
}

/// A favorite row that can be swiped away.
class _DismissibleFavorite extends StatelessWidget {
  const _DismissibleFavorite({required this.place, required this.index});

  final Place place;

  /// Position in the list, used to restore the place on "undo".
  final int index;

  /// Removes the place and offers to undo.
  ///
  /// @param context build context of the row
  void _remove(BuildContext context) {
    final favorites = context.read<FavoritesController>();
    final messenger = ScaffoldMessenger.of(context);
    favorites.remove(place.id);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text(AppStrings.removedFromFavorites),
          action: SnackBarAction(
            label: AppStrings.undo,
            onPressed: () => favorites.add(place.id, index: index),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey('favorite-${place.id}'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => _remove(context),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        decoration: BoxDecoration(
          color: AppColors.dangerSoft,
          borderRadius: BorderRadius.circular(22),
        ),
        child: const Icon(
          Icons.delete_outline_rounded,
          color: AppColors.danger,
        ),
      ),
      child: PlaceCard(place: place),
    );
  }
}
