import 'package:flutter/foundation.dart';

import '../models/place.dart';
import '../models/place_category.dart';

/// Search text plus an optional category, used on the home screen.
///
/// The filter is immutable: [withQuery] and [withCategory] return new
/// filters instead of changing this one.
@immutable
class PlaceFilter {
  /// Creates a filter. The default filter shows every place.
  ///
  /// @param query text typed by the user
  /// @param category selected category, or `null` for "all"
  const PlaceFilter({this.query = '', this.category});

  final String query;
  final PlaceCategory? category;

  /// `true` when the user typed something or picked a category.
  bool get isActive => query.trim().isNotEmpty || category != null;

  /// Copies the filter with a different search text.
  ///
  /// @param newQuery new search text
  /// @return a new filter
  PlaceFilter withQuery(String newQuery) =>
      PlaceFilter(query: newQuery, category: category);

  /// Copies the filter with a different category.
  ///
  /// @param newCategory new category, or `null` for all categories
  /// @return a new filter
  PlaceFilter withCategory(PlaceCategory? newCategory) =>
      PlaceFilter(query: query, category: newCategory);

  /// Returns the places that match both the category and the search text.
  ///
  /// The text is searched in the name, the short description and the
  /// address, ignoring letter case.
  ///
  /// @param places all places to filter
  /// @return matching places in their original order
  List<Place> apply(List<Place> places) {
    final needle = normalize(query);
    return places
        .where((place) => category == null || place.category == category)
        .where((place) => needle.isEmpty || _matches(place, needle))
        .toList(growable: false);
  }

  /// Prepares text for comparison: trims it, lowers the case and spells
  /// the Armenian ligature "և" as "եվ", so both spellings match each other.
  ///
  /// @param text any text
  /// @return normalized text
  static String normalize(String text) =>
      text.trim().toLowerCase().replaceAll('և', 'եվ');

  /// Checks whether a place contains the (already normalized) search text.
  ///
  /// @param place place to check
  /// @param needle normalized search text
  /// @return `true` if any searchable field contains [needle]
  static bool _matches(Place place, String needle) => [
    place.name,
    place.shortDescription,
    place.address,
  ].any((field) => normalize(field).contains(needle));
}
