import 'package:material_ui/material_ui.dart';

import '../../../core/app_navigator.dart';
import '../../../core/strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/place.dart';
import '../../../models/quest.dart';
import '../../../state/quest_progress_controller.dart';
import '../../../widgets/place_image.dart';
import 'answer_option_tile.dart';

/// One stop of a quest: the place, the question and the answer options.
///
/// The card remembers which options were already tried and wrong, and shows
/// the hint after the first mistake.
class QuestStepCard extends StatefulWidget {
  /// Creates the card.
  ///
  /// @param quest quest the step belongs to
  /// @param stepIndex 0-based index of the step
  /// @param place place of the step (`null` if it is missing in the data)
  /// @param isSolved whether the step is already answered correctly
  /// @param onAnswer checks the chosen option and returns the result
  const QuestStepCard({
    super.key,
    required this.quest,
    required this.stepIndex,
    required this.place,
    required this.isSolved,
    required this.onAnswer,
  });

  final Quest quest;
  final int stepIndex;
  final Place? place;
  final bool isSolved;
  final Future<AnswerResult> Function(int optionIndex) onAnswer;

  @override
  State<QuestStepCard> createState() => _QuestStepCardState();
}

class _QuestStepCardState extends State<QuestStepCard> {
  /// Options the user picked that turned out to be wrong.
  Set<int> _wrongOptions = const {};

  /// Prevents double taps while an answer is being saved.
  bool _isChecking = false;

  QuestStep get _step => widget.quest.steps[widget.stepIndex];

  /// Sends the chosen option for checking.
  ///
  /// @param optionIndex index of the tapped option
  Future<void> _choose(int optionIndex) async {
    if (_isChecking) return;
    setState(() => _isChecking = true);
    final result = await widget.onAnswer(optionIndex);
    if (!mounted) return;
    setState(() {
      _isChecking = false;
      if (result == AnswerResult.wrong) {
        _wrongOptions = {..._wrongOptions, optionIndex};
      }
    });
  }

  /// Decides how an option looks right now.
  ///
  /// @param index option index
  /// @return the visual state of that option
  AnswerOptionState _stateOf(int index) {
    if (widget.isSolved) {
      return _step.isCorrect(index)
          ? AnswerOptionState.correct
          : AnswerOptionState.disabled;
    }
    return _wrongOptions.contains(index)
        ? AnswerOptionState.wrong
        : AnswerOptionState.idle;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final borderColor = widget.isSolved ? AppColors.success : AppColors.line;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: borderColor, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _StepHeader(
            number: widget.stepIndex + 1,
            total: widget.quest.steps.length,
            isSolved: widget.isSolved,
          ),
          if (widget.place != null) ...[
            const SizedBox(height: 14),
            _PlaceLink(place: widget.place!),
          ],
          const SizedBox(height: 16),
          Text(_step.question, style: textTheme.titleMedium),
          const SizedBox(height: 14),
          for (var i = 0; i < _step.options.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AnswerOptionTile(
                index: i,
                text: _step.options[i],
                state: _stateOf(i),
                onTap: widget.isSolved || _wrongOptions.contains(i)
                    ? null
                    : () => _choose(i),
              ),
            ),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            child: _wrongOptions.isNotEmpty && !widget.isSolved
                ? _HintBox(hint: _step.hint)
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

/// "Կանգառ 1 / 4" label with a green check when the stop is done.
class _StepHeader extends StatelessWidget {
  const _StepHeader({
    required this.number,
    required this.total,
    required this.isSolved,
  });

  final int number;
  final int total;
  final bool isSolved;

  @override
  Widget build(BuildContext context) {
    final labelStyle = Theme.of(context).textTheme.labelLarge;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: isSolved ? AppColors.success : AppColors.ink,
            borderRadius: BorderRadius.circular(99),
          ),
          child: Text(
            AppStrings.stepOf(number, total),
            style: labelStyle?.copyWith(color: Colors.white, fontSize: 12),
          ),
        ),
        const Spacer(),
        if (isSolved) ...[
          const Icon(
            Icons.check_circle_rounded,
            color: AppColors.success,
            size: 20,
          ),
          const SizedBox(width: 4),
          Text(
            AppStrings.correctAnswer,
            style: labelStyle?.copyWith(color: AppColors.success),
          ),
        ],
      ],
    );
  }
}

/// Small photo and name of the place, opens its details screen.
class _PlaceLink extends StatelessWidget {
  const _PlaceLink({required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: AppColors.mist,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => AppNavigator.openPlace(context, place.id),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              SizedBox.square(
                dimension: 48,
                child: PlaceImage(
                  place: place,
                  cacheWidth: 150,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      place.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium,
                    ),
                    Text(
                      AppStrings.readAboutPlace,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.apricot,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.inkSoft),
            ],
          ),
        ),
      ),
    );
  }
}

/// Hint that appears after the first wrong answer.
class _HintBox extends StatelessWidget {
  const _HintBox({required this.hint});

  final String hint;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.mist,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.tips_and_updates_outlined,
            size: 20,
            color: AppColors.apricot,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${AppStrings.hint}՝ ',
                    style: textTheme.labelLarge,
                  ),
                  TextSpan(text: hint),
                ],
              ),
              style: textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
