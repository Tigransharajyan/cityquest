import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Builds the global [ThemeData] of the application.
///
/// Armenian letters use the bundled "Noto Sans Armenian" font. That font has
/// no digits or Latin letters, so "Noto Sans" is used as a fallback for
/// them; both belong to the same Noto family and look consistent.
abstract final class AppTheme {
  /// Font family for Armenian text (declared in `pubspec.yaml`).
  static const fontFamily = 'NotoSansArmenian';

  /// Fallback font for digits, Latin letters and punctuation.
  static const fontFallback = ['NotoSans'];

  /// Creates the light theme used across the whole app.
  ///
  /// @return a fully configured Material 3 [ThemeData]
  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(seedColor: AppColors.apricot)
        .copyWith(
          primary: AppColors.apricot,
          onPrimary: Colors.white,
          surface: AppColors.paper,
          onSurface: AppColors.ink,
          error: AppColors.danger,
        );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: fontFamily,
      fontFamilyFallback: fontFallback,
      scaffoldBackgroundColor: AppColors.paper,
      splashFactory: InkSparkle.splashFactory,
    );
    final textTheme = _buildTextTheme(base.textTheme);
    final buttonText = textTheme.labelLarge!.copyWith(fontSize: 15);

    return base.copyWith(
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        actionTextColor: AppColors.apricot,
        contentTextStyle: textTheme.bodyMedium!.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.ink,
          foregroundColor: Colors.white,
          minimumSize: const Size(48, 52),
          padding: const EdgeInsets.symmetric(horizontal: 22),
          textStyle: buttonText,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.ink,
          minimumSize: const Size(48, 48),
          textStyle: buttonText,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.paper,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.paper,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.line,
        thickness: 1,
        space: 1,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.apricot,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.apricot,
        selectionHandleColor: AppColors.apricot,
      ),
    );
  }

  /// Applies CityQuest sizes, weights and colors to the default text theme.
  ///
  /// @param base default Material text theme to start from
  /// @return text theme with tuned styles and the app fonts applied
  static TextTheme _buildTextTheme(TextTheme base) {
    const ink = AppColors.ink;
    return base
        .copyWith(
          displaySmall: const TextStyle(
            fontSize: 36,
            height: 1.08,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.8,
            color: ink,
          ),
          headlineMedium: const TextStyle(
            fontSize: 28,
            height: 1.12,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
            color: ink,
          ),
          titleLarge: const TextStyle(
            fontSize: 20,
            height: 1.2,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
            color: ink,
          ),
          titleMedium: const TextStyle(
            fontSize: 16,
            height: 1.3,
            fontWeight: FontWeight.w700,
            color: ink,
          ),
          bodyLarge: const TextStyle(fontSize: 16, height: 1.6, color: ink),
          bodyMedium: const TextStyle(
            fontSize: 14,
            height: 1.5,
            color: AppColors.inkSoft,
          ),
          bodySmall: const TextStyle(
            fontSize: 13,
            height: 1.4,
            color: AppColors.inkFaint,
          ),
          labelLarge: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: ink,
          ),
          labelMedium: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: ink,
          ),
        )
        .apply(fontFamily: fontFamily, fontFamilyFallback: fontFallback);
  }
}
