import 'package:material_ui/material_ui.dart';

import '../../../core/strings.dart';
import '../../../core/theme/app_colors.dart';

/// How an answer option looks.
enum AnswerOptionState {
  /// Not chosen yet, can be tapped.
  idle,

  /// Chosen and wrong.
  wrong,

  /// The right answer (shown after the step is solved).
  correct,

  /// A wrong option of an already solved step, greyed out.
  disabled,
}

/// One answer option with an Armenian letter badge (Ա, Բ, Գ…).
class AnswerOptionTile extends StatelessWidget {
  /// Creates the tile.
  ///
  /// @param index position of the option, decides the letter
  /// @param text option text
  /// @param state visual state, see [AnswerOptionState]
  /// @param onTap called on tap; `null` makes the tile inactive
  const AnswerOptionTile({
    super.key,
    required this.index,
    required this.text,
    required this.state,
    required this.onTap,
  });

  /// First letters of the Armenian alphabet used to label options.
  static const _letters = ['Ա', 'Բ', 'Գ', 'Դ', 'Ե', 'Զ'];

  final int index;
  final String text;
  final AnswerOptionState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final (background, border, accent) = switch (state) {
      AnswerOptionState.idle => (
        AppColors.paper,
        AppColors.line,
        AppColors.ink,
      ),
      AnswerOptionState.wrong => (
        AppColors.dangerSoft,
        AppColors.danger,
        AppColors.danger,
      ),
      AnswerOptionState.correct => (
        AppColors.successSoft,
        AppColors.success,
        AppColors.success,
      ),
      AnswerOptionState.disabled => (
        AppColors.paper,
        AppColors.line,
        AppColors.inkFaint,
      ),
    };
    final letter = index < _letters.length ? _letters[index] : '${index + 1}';
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: onTap != null,
      label: switch (state) {
        AnswerOptionState.correct => '${AppStrings.correctAnswer}: $text',
        AnswerOptionState.wrong => '${AppStrings.wrongAnswer}: $text',
        _ => text,
      },
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: border, width: 1.5),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(15),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: state == AnswerOptionState.idle
                          ? AppColors.mist
                          : accent.withValues(alpha: 0.14),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      letter,
                      style: textTheme.labelLarge?.copyWith(color: accent),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      text,
                      style: textTheme.bodyLarge?.copyWith(
                        height: 1.35,
                        color: state == AnswerOptionState.disabled
                            ? AppColors.inkFaint
                            : AppColors.ink,
                        fontWeight: state == AnswerOptionState.correct
                            ? FontWeight.w700
                            : FontWeight.w400,
                      ),
                    ),
                  ),
                  if (state == AnswerOptionState.correct)
                    const Icon(Icons.check_rounded, color: AppColors.success),
                  if (state == AnswerOptionState.wrong)
                    const Icon(Icons.close_rounded, color: AppColors.danger),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
