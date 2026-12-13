import '../core/strings.dart';

/// A rank the user reaches by collecting quest points.
class ExplorerLevel {
  /// Creates a level.
  ///
  /// @param title Armenian name of the level
  /// @param minPoints points needed to reach it
  const ExplorerLevel(this.title, this.minPoints);

  final String title;
  final int minPoints;
}

/// The ladder of explorer levels, from beginner to city expert.
abstract final class ExplorerLevels {
  /// All levels sorted by [ExplorerLevel.minPoints].
  static const all = [
    ExplorerLevel(AppStrings.levelNovice, 0),
    ExplorerLevel(AppStrings.levelTraveler, 60),
    ExplorerLevel(AppStrings.levelExplorer, 120),
    ExplorerLevel(AppStrings.levelExpert, 190),
  ];

  /// Finds the level the user currently has.
  ///
  /// @param points user's points
  /// @return the highest level whose threshold is reached
  static ExplorerLevel current(int points) =>
      all.lastWhere((level) => points >= level.minPoints);

  /// Finds the next level to reach.
  ///
  /// @param points user's points
  /// @return the next level, or `null` when the top level is reached
  static ExplorerLevel? next(int points) {
    for (final level in all) {
      if (level.minPoints > points) return level;
    }
    return null;
  }

  /// Calculates how far the user is between the current and next level.
  ///
  /// @param points user's points
  /// @return a value from 0.0 to 1.0 (1.0 at the top level)
  static double progressToNext(int points) {
    final currentLevel = current(points);
    final nextLevel = next(points);
    if (nextLevel == null) return 1;
    final span = nextLevel.minPoints - currentLevel.minPoints;
    return (points - currentLevel.minPoints) / span;
  }
}
