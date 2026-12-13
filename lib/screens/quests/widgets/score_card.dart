import 'package:material_ui/material_ui.dart';

import '../../../core/strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../state/explorer_level.dart';

/// Dark card with the user's points, level and progress to the next level.
class ScoreCard extends StatelessWidget {
  /// Creates the card.
  ///
  /// @param points points collected so far
  /// @param maxPoints points available in all quests together
  /// @param completedQuests number of finished quests
  /// @param totalQuests number of all quests
  const ScoreCard({
    super.key,
    required this.points,
    required this.maxPoints,
    required this.completedQuests,
    required this.totalQuests,
  });

  final int points;
  final int maxPoints;
  final int completedQuests;
  final int totalQuests;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final level = ExplorerLevels.current(points);
    final nextLevel = ExplorerLevels.next(points);
    final faded = Colors.white.withValues(alpha: 0.62);

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.yourPoints,
                      style: textTheme.labelLarge?.copyWith(color: faded),
                    ),
                    const SizedBox(height: 6),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '$points',
                            style: textTheme.displaySmall?.copyWith(
                              color: AppColors.apricot,
                              fontSize: 56,
                              height: 1,
                            ),
                          ),
                          TextSpan(
                            text: '  / $maxPoints',
                            style: textTheme.titleMedium?.copyWith(
                              color: faded,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              _QuestRing(done: completedQuests, total: totalQuests),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Icon(
                Icons.workspace_premium_rounded,
                color: AppColors.apricot,
                size: 20,
              ),
              const SizedBox(width: 6),
              Text(
                level.title,
                style: textTheme.titleMedium?.copyWith(color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: ExplorerLevels.progressToNext(points),
              minHeight: 8,
              color: AppColors.apricot,
              backgroundColor: Colors.white.withValues(alpha: 0.12),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            nextLevel == null
                ? AppStrings.maxLevelReached
                : AppStrings.toNextLevel(
                    nextLevel.minPoints - points,
                    nextLevel.title,
                  ),
            style: textTheme.bodySmall?.copyWith(color: faded),
          ),
        ],
      ),
    );
  }
}

/// Circular indicator "2/5" of completed quests.
class _QuestRing extends StatelessWidget {
  const _QuestRing({required this.done, required this.total});

  static const _size = 78.0;

  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppStrings.questsDone(done, total),
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: _size,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CircularProgressIndicator(
              value: total == 0 ? 0 : done / total,
              strokeWidth: 7,
              strokeCap: StrokeCap.round,
              color: AppColors.apricot,
              backgroundColor: Colors.white.withValues(alpha: 0.12),
            ),
            Center(
              child: Text(
                '$done/$total',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
