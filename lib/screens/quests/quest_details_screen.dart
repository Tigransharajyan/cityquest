import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/category_style.dart';
import '../../models/quest.dart';
import '../../state/catalog_controller.dart';
import '../../state/quest_progress_controller.dart';
import '../../widgets/common.dart';
import 'widgets/quest_completed_sheet.dart';
import 'widgets/quest_step_card.dart';

/// Plays one quest: a route of stops, each with a question about the place.
///
/// Stops open one after another: the next stop unlocks when the current
/// question is answered correctly.
class QuestDetailsScreen extends StatefulWidget {
  /// Creates the screen.
  ///
  /// @param questId id of the quest to play
  const QuestDetailsScreen({super.key, required this.questId});

  final String questId;

  @override
  State<QuestDetailsScreen> createState() => _QuestDetailsScreenState();
}

class _QuestDetailsScreenState extends State<QuestDetailsScreen> {
  /// Grows on every restart so step cards forget their old wrong answers.
  int _attempt = 0;

  /// Checks an answer and celebrates when the whole quest is finished.
  ///
  /// @param quest quest being played
  /// @param stepIndex index of the answered step
  /// @param optionIndex index of the chosen option
  /// @return result of the check
  Future<AnswerResult> _answer(
    Quest quest,
    int stepIndex,
    int optionIndex,
  ) async {
    final result = await context.read<QuestProgressController>().submitAnswer(
      quest,
      stepIndex,
      optionIndex,
    );
    if (result == AnswerResult.wrong) {
      HapticFeedback.heavyImpact();
    } else {
      HapticFeedback.lightImpact();
    }
    if (result == AnswerResult.questCompleted && mounted) {
      await showQuestCompletedSheet(context, quest);
    }
    return result;
  }

  /// Asks for confirmation and then clears the progress of the quest.
  ///
  /// @param quest quest to restart
  Future<void> _confirmRestart(Quest quest) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.restartQuestTitle),
        content: const Text(AppStrings.restartQuestText),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(AppStrings.restartQuest),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await context.read<QuestProgressController>().reset(quest.id);
    setState(() => _attempt++);
  }

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogController>();
    final progress = context.watch<QuestProgressController>();
    final quest = catalog.questById(widget.questId);
    if (quest == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyState(
          icon: Icons.flag_outlined,
          title: AppStrings.questNotFound,
        ),
      );
    }

    final solved = progress.solvedCount(quest);
    // The first unanswered step is the one the user plays now.
    final currentStep = _firstUnsolvedStep(quest, progress);

    return Scaffold(
      appBar: AppBar(
        actions: [
          if (solved > 0)
            IconButton(
              tooltip: AppStrings.restartQuest,
              onPressed: () => _confirmRestart(quest),
              icon: const Icon(Icons.restart_alt_rounded),
            ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.paddingOf(context).bottom + 32,
        ),
        children: [
          _QuestHeader(quest: quest, solved: solved),
          const SizedBox(height: 18),
          const _TipBox(),
          const SizedBox(height: 22),
          for (var i = 0; i < quest.steps.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: i <= currentStep
                  ? QuestStepCard(
                      key: ValueKey('${quest.id}-$i-$_attempt'),
                      quest: quest,
                      stepIndex: i,
                      place: catalog.placeById(quest.steps[i].placeId),
                      isSolved: progress.isStepSolved(quest.id, i),
                      onAnswer: (option) => _answer(quest, i, option),
                    )
                  : _LockedStep(
                      number: i + 1,
                      total: quest.steps.length,
                      placeName:
                          catalog.placeById(quest.steps[i].placeId)?.name ?? '',
                    ),
            ),
        ],
      ),
    );
  }

  /// Finds the step the user should answer next.
  ///
  /// @param quest the quest
  /// @param progress saved answers
  /// @return index of the first unsolved step, or the number of steps when
  ///   everything is solved
  static int _firstUnsolvedStep(Quest quest, QuestProgressController progress) {
    for (var i = 0; i < quest.steps.length; i++) {
      if (!progress.isStepSolved(quest.id, i)) return i;
    }
    return quest.steps.length;
  }
}

/// Difficulty, title, description, facts and the progress bar.
class _QuestHeader extends StatelessWidget {
  const _QuestHeader({required this.quest, required this.solved});

  final Quest quest;
  final int solved;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final total = quest.steps.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Pill(label: quest.difficulty.label, color: quest.difficulty.color),
        const SizedBox(height: 12),
        Text(quest.title, style: textTheme.headlineMedium),
        const SizedBox(height: 10),
        Text(quest.description, style: textTheme.bodyLarge),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          children: [
            MetaItem(
              icon: Icons.place_outlined,
              label: AppStrings.stopsCount(total),
            ),
            MetaItem(
              icon: Icons.schedule_rounded,
              label: AppStrings.minutes(quest.durationMinutes),
            ),
            MetaItem(
              icon: Icons.star_rounded,
              label: AppStrings.points(quest.points),
              color: AppColors.apricot,
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: total == 0 ? 0 : solved / total),
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) => LinearProgressIndicator(
                    value: value,
                    minHeight: 8,
                    color: solved == total
                        ? AppColors.success
                        : AppColors.apricot,
                    backgroundColor: AppColors.mist,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text('$solved / $total', style: textTheme.labelLarge),
          ],
        ),
      ],
    );
  }
}

/// Soft apricot box that explains where to find the answers.
class _TipBox extends StatelessWidget {
  const _TipBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.apricotSoft,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.lightbulb_outline_rounded, color: AppColors.apricot),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              AppStrings.questTip,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: AppColors.ink),
            ),
          ),
        ],
      ),
    );
  }
}

/// Grey placeholder for a stop that is not unlocked yet.
class _LockedStep extends StatelessWidget {
  const _LockedStep({
    required this.number,
    required this.total,
    required this.placeName,
  });

  final int number;
  final int total;
  final String placeName;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.mist,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.paper,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.lock_outline_rounded,
              size: 20,
              color: AppColors.inkFaint,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.stepOf(number, total),
                  style: textTheme.bodySmall,
                ),
                const SizedBox(height: 2),
                Text(
                  placeName,
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.inkFaint,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
