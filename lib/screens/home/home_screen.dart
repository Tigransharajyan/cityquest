import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/strings.dart';
import '../../models/place_category.dart';
import '../../state/catalog_controller.dart';
import '../../state/place_filter.dart';
import '../../widgets/common.dart';
import '../../widgets/place_card.dart';
import 'widgets/category_filter_bar.dart';
import 'widgets/home_header.dart';
import 'widgets/place_of_the_day_card.dart';
import 'widgets/search_field.dart';

/// First tab: greeting, search, category chips, place of the day and the
/// list of all places.
///
/// Search and category chips filter the list in place; they do not open a
/// new screen.
class HomeScreen extends StatefulWidget {
  /// Creates the home screen.
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  PlaceFilter _filter = const PlaceFilter();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Updates the list while the user types.
  ///
  /// @param query current text of the search field
  void _onQueryChanged(String query) {
    setState(() => _filter = _filter.withQuery(query));
  }

  /// Applies a category chip.
  ///
  /// @param category chosen category, or `null` for "all"
  void _onCategorySelected(PlaceCategory? category) {
    setState(() => _filter = _filter.withCategory(category));
  }

  /// Resets search text and category.
  void _clearFilters() {
    _searchController.clear();
    setState(() => _filter = const PlaceFilter());
  }

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogController>();
    final results = _filter.apply(catalog.places);
    final placeOfTheDay = _filter.isActive
        ? null
        : catalog.placeOfTheDay(DateTime.now());

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          const SliverToBoxAdapter(child: HomeHeader()),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: SearchField(
                controller: _searchController,
                onChanged: _onQueryChanged,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: CategoryFilterBar(
              selected: _filter.category,
              onSelected: _onCategorySelected,
            ),
          ),
          if (placeOfTheDay != null)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
                child: PlaceOfTheDayCard(place: placeOfTheDay),
              ),
            ),
          SliverToBoxAdapter(
            child: SectionHeader(
              title: _filter.isActive
                  ? AppStrings.searchResults
                  : AppStrings.allPlaces,
              trailing: AppStrings.placesCount(results.length),
            ),
          ),
          if (results.isEmpty)
            SliverToBoxAdapter(
              child: EmptyState(
                icon: Icons.search_off_rounded,
                title: AppStrings.nothingFound,
                message: AppStrings.nothingFoundHint,
                actionLabel: AppStrings.clearFilters,
                onAction: _clearFilters,
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              sliver: SliverList.separated(
                itemCount: results.length,
                itemBuilder: (context, index) =>
                    PlaceCard(place: results[index]),
                separatorBuilder: (_, _) => const Divider(
                  indent: PlaceCard.dividerIndent,
                  endIndent: 8,
                ),
              ),
            ),
          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.paddingOf(context).bottom + 24),
          ),
        ],
      ),
    );
  }
}
