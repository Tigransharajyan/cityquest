import 'package:material_ui/material_ui.dart';

import '../models/place_category.dart';
import '../screens/about/about_screen.dart';
import '../screens/categories/category_places_screen.dart';
import '../screens/place_details/place_details_screen.dart';
import '../screens/quests/quest_details_screen.dart';

/// All screen-to-screen transitions of the app in one place.
///
/// Widgets call these methods instead of building routes themselves, so the
/// navigation map of the app can be read in a single file.
abstract final class AppNavigator {
  /// Opens the details screen of a place.
  ///
  /// @param context build context of the caller
  /// @param placeId id of the place to show
  /// @return a future that completes when the user goes back
  static Future<void> openPlace(BuildContext context, String placeId) =>
      _push(context, PlaceDetailsScreen(placeId: placeId));

  /// Opens the list of places of one category.
  ///
  /// @param context build context of the caller
  /// @param category category to show
  /// @return a future that completes when the user goes back
  static Future<void> openCategory(
    BuildContext context,
    PlaceCategory category,
  ) => _push(context, CategoryPlacesScreen(category: category));

  /// Opens a quest with its questions.
  ///
  /// @param context build context of the caller
  /// @param questId id of the quest to play
  /// @return a future that completes when the user goes back
  static Future<void> openQuest(BuildContext context, String questId) =>
      _push(context, QuestDetailsScreen(questId: questId));

  /// Opens the "about the app" screen with sources and licenses.
  ///
  /// @param context build context of the caller
  /// @return a future that completes when the user goes back
  static Future<void> openAbout(BuildContext context) =>
      _push(context, const AboutScreen());

  /// Pushes a screen on top of the current one.
  ///
  /// @param context build context of the caller
  /// @param screen the screen widget to show
  /// @return a future that completes when the screen is closed
  static Future<void> _push(BuildContext context, Widget screen) =>
      Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => screen));
}
