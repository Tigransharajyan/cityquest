import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/app_navigator.dart';
import '../../core/strings.dart';
import '../../state/catalog_controller.dart';
import '../../state/quest_progress_controller.dart';
import 'widgets/quest_ticket_card.dart';
import 'widgets/score_card.dart';

/// Third tab: the user's score and the list of quests.
class QuestsScreen extends StatelessWidget {
  /// Creates the quests screen.
  const QuestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogController>();
    final progress = context.watch<QuestProgressController>();
    final quests = catalog.quests;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: EdgeInsets.fromLTRB(
          20,
          16,
          20,
          MediaQuery.paddingOf(context).bottom + 24,
        ),
        children: [
          Text(AppStrings.questsTitle, style: textTheme.displaySmall),
          const SizedBox(height: 8),
          Text(AppStrings.questsSubtitle, style: textTheme.bodyMedium),
          const SizedBox(height: 20),
          ScoreCard(
            points: progress.totalPoints(quests),
            maxPoints: catalog.maxPoints,
            completedQuests: progress.completedCount(quests),
            totalQuests: quests.length,
          ),
          const SizedBox(height: 28),
          Text(AppStrings.allQuests, style: textTheme.titleLarge),
          const SizedBox(height: 14),
          for (final quest in quests)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: QuestTicketCard(
                quest: quest,
                solvedSteps: progress.solvedCount(quest),
                onTap: () => AppNavigator.openQuest(context, quest.id),
              ),
            ),
        ],
      ),
    );
  }
}
