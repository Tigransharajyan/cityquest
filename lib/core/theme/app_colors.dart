import 'package:material_ui/material_ui.dart';

/// Color palette of CityQuest.
///
/// The palette is taken from Yerevan itself: dark basalt [ink] for text,
/// warm apricot [apricot] as the single accent color and soft stone
/// [mist] for surfaces. Category colors live in `category_style.dart`.
abstract final class AppColors {
  /// Main text color and dark surfaces (navigation bar, score card).
  static const ink = Color(0xFF17161B);

  /// Secondary text: descriptions, subtitles.
  static const inkSoft = Color(0xFF5E5B66);

  /// Tertiary text: captions, addresses, disabled states.
  static const inkFaint = Color(0xFF9A97A1);

  /// Screen background.
  static const paper = Color(0xFFFFFFFF);

  /// Light surface for fields, chips and info blocks.
  static const mist = Color(0xFFF3F1EE);

  /// Thin dividers and outlines.
  static const line = Color(0xFFE6E2DD);

  /// Brand accent: Armenian apricot.
  static const apricot = Color(0xFFF2671F);

  /// Pale apricot used behind accent icons and tips.
  static const apricotSoft = Color(0xFFFFE6D6);

  /// Correct answers and completed quests.
  static const success = Color(0xFF1E9E5A);

  /// Pale background for correct answers.
  static const successSoft = Color(0xFFDDF4E7);

  /// Wrong answers and destructive actions.
  static const danger = Color(0xFFD7392B);

  /// Pale background for wrong answers.
  static const dangerSoft = Color(0xFFFBE1DE);
}
