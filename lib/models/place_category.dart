/// Thematic group a place belongs to.
///
/// The enum only describes data. Colors, icons and Armenian labels for each
/// category are defined in the UI layer (`core/theme/category_style.dart`).
enum PlaceCategory {
  monuments,
  museums,
  parks,
  sacred,
  culture;

  /// Finds a category by the id used in `places.json` (for example `"parks"`).
  ///
  /// @param id category identifier from the data file
  /// @return the matching [PlaceCategory]
  /// @throws FormatException when [id] is not a known category
  static PlaceCategory fromId(String id) {
    for (final category in PlaceCategory.values) {
      if (category.name == id) return category;
    }
    throw FormatException('Unknown place category: "$id"');
  }
}
