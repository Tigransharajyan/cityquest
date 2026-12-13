import 'package:material_ui/material_ui.dart';

import '../../../core/strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/quest.dart';

/// Shows the "quest completed" celebration from the bottom of the screen.
///
/// @param context build context of the quest screen
/// @param quest the quest that was just finished
/// @return a future that completes when the sheet is closed
Future<void> showQuestCompletedSheet(BuildContext context, Quest quest) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    builder: (_) => _QuestCompletedSheet(quest: quest),
  );
}

/// Content of the celebration sheet: trophy, message and earned points.
class _QuestCompletedSheet extends StatelessWidget {
  const _QuestCompletedSheet({required this.quest});

  final Quest quest;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.4, end: 1),
            duration: const Duration(milliseconds: 600),
            curve: Curves.elasticOut,
            builder: (context, scale, child) =>
                Transform.scale(scale: scale, child: child),
            child: Container(
              width: 96,
              height: 96,
              decoration: const BoxDecoration(
                color: AppColors.apricot,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.emoji_events_rounded,
                color: Colors.white,
                size: 52,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            AppStrings.questCompletedTitle,
            textAlign: TextAlign.center,
            style: textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            AppStrings.questCompletedText(quest.title),
            textAlign: TextAlign.center,
            style: textTheme.bodyLarge?.copyWith(color: AppColors.inkSoft),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.ink,
              borderRadius: BorderRadius.circular(99),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star_rounded, color: AppColors.apricot),
                const SizedBox(width: 6),
                Text(
                  '+${AppStrings.points(quest.points)}',
                  style: textTheme.titleMedium?.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(AppStrings.questCompletedAction),
            ),
          ),
        ],
      ),
    );
  }
}
