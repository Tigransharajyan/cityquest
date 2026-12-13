import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/app_navigator.dart';
import '../../../core/strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../state/catalog_controller.dart';
import '../../../state/quest_progress_controller.dart';

/// Top of the home screen: city name, user's points, "about" button and
/// the big title.
class HomeHeader extends StatelessWidget {
  /// Creates the header.
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final quests = context.watch<CatalogController>().quests;
    final points = context.watch<QuestProgressController>().totalPoints(quests);
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 8, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.location_on_rounded,
                color: AppColors.apricot,
                size: 18,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  AppStrings.cityName,
                  style: textTheme.labelLarge?.copyWith(
                    color: AppColors.inkSoft,
                  ),
                ),
              ),
              _PointsPill(points: points),
              IconButton(
                tooltip: AppStrings.aboutApp,
                onPressed: () => AppNavigator.openAbout(context),
                icon: const Icon(Icons.info_outline_rounded),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(AppStrings.homeTitle, style: textTheme.displaySmall),
        ],
      ),
    );
  }
}

/// Dark pill with a star and the number of collected points.
class _PointsPill extends StatelessWidget {
  const _PointsPill({required this.points});

  final int points;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppStrings.points(points),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 6, 12, 6),
        decoration: BoxDecoration(
          color: AppColors.ink,
          borderRadius: BorderRadius.circular(99),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.star_rounded, color: AppColors.apricot, size: 18),
            const SizedBox(width: 4),
            Text(
              '$points',
              style: Theme.of(context).textTheme.labelLarge
                  ?.copyWith(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
