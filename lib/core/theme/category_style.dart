import 'package:material_ui/material_ui.dart';

import '../../models/place_category.dart';
import '../../models/quest.dart';
import '../strings.dart';
import 'app_colors.dart';

/// Visual style of each [PlaceCategory]: Armenian label, color and icon.
///
/// Implemented as an extension so the model stays free of UI code, while
/// widgets can still write `place.category.color`.
extension PlaceCategoryStyle on PlaceCategory {
  /// Armenian name of the category.
  String get label => switch (this) {
    PlaceCategory.monuments => 'Հուշարձաններ',
    PlaceCategory.museums => 'Թանգարաններ',
    PlaceCategory.parks => 'Այգիներ',
    PlaceCategory.sacred => 'Սրբավայրեր',
    PlaceCategory.culture => 'Մշակույթ',
  };

  /// One-line description shown on the categories screen.
  String get description => switch (this) {
    PlaceCategory.monuments => 'Քաղաքի պատմության խորհրդանիշները',
    PlaceCategory.museums => 'Ձեռագրեր, արվեստ և հնագիտություն',
    PlaceCategory.parks => 'Կանաչ անկյուններ զբոսանքի համար',
    PlaceCategory.sacred => 'Եկեղեցիներ և հոգևոր կենտրոններ',
    PlaceCategory.culture => 'Թատրոն, հրապարակներ և արվեստի շուկա',
  };

  /// Signature color: tuff red, lapis, garden green, gold, pomegranate.
  Color get color => switch (this) {
    PlaceCategory.monuments => const Color(0xFFC2412A),
    PlaceCategory.museums => const Color(0xFF2E44B0),
    PlaceCategory.parks => const Color(0xFF23804C),
    PlaceCategory.sacred => const Color(0xFFA8741A),
    PlaceCategory.culture => const Color(0xFF8B2A5A),
  };

  /// Icon used in chips, tiles and image placeholders.
  IconData get icon => switch (this) {
    PlaceCategory.monuments => Icons.account_balance_outlined,
    PlaceCategory.museums => Icons.museum_outlined,
    PlaceCategory.parks => Icons.park_outlined,
    PlaceCategory.sacred => Icons.church_outlined,
    PlaceCategory.culture => Icons.theater_comedy_outlined,
  };
}

/// Visual style of each [QuestDifficulty].
extension QuestDifficultyStyle on QuestDifficulty {
  /// Armenian name of the difficulty.
  String get label => switch (this) {
    QuestDifficulty.easy => AppStrings.difficultyEasy,
    QuestDifficulty.medium => AppStrings.difficultyMedium,
    QuestDifficulty.hard => AppStrings.difficultyHard,
  };

  /// Badge color: green, apricot or red.
  Color get color => switch (this) {
    QuestDifficulty.easy => AppColors.success,
    QuestDifficulty.medium => AppColors.apricot,
    QuestDifficulty.hard => AppColors.danger,
  };
}
