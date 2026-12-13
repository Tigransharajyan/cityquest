import 'package:material_ui/material_ui.dart';

import '../../../core/strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/category_style.dart';
import '../../../models/quest.dart';
import '../../../widgets/common.dart';
import 'ticket_shape.dart';

/// Quest card drawn as a tram ticket: info on the left, a torn-off stub on
/// the right that shows the progress.
class QuestTicketCard extends StatelessWidget {
  /// Creates the card.
  ///
  /// @param quest quest to show
  /// @param solvedSteps how many steps are already answered
  /// @param onTap called when the card is tapped
  const QuestTicketCard({
    super.key,
    required this.quest,
    required this.solvedSteps,
    required this.onTap,
  });

  /// Width of the right "stub" part of the ticket.
  static const _stubWidth = 88.0;

  final Quest quest;
  final int solvedSteps;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const shape = TicketShape(stubWidth: _stubWidth);
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: AppColors.mist,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 18, 14, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Pill(
                        label: quest.difficulty.label,
                        color: quest.difficulty.color,
                      ),
                      const SizedBox(height: 10),
                      Text(quest.title, style: textTheme.titleLarge),
                      const SizedBox(height: 6),
                      Text(
                        quest.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 14,
                        runSpacing: 6,
                        children: [
                          MetaItem(
                            icon: Icons.place_outlined,
                            label: AppStrings.stopsCount(quest.steps.length),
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
                    ],
                  ),
                ),
              ),
              const TicketDivider(),
              SizedBox(
                width: _stubWidth - 1,
                child: Center(
                  child: _QuestStatus(
                    solved: solvedSteps,
                    total: quest.steps.length,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Stub content: "Start" arrow, a progress ring, or a green check.
class _QuestStatus extends StatelessWidget {
  const _QuestStatus({required this.solved, required this.total});

  final int solved;
  final int total;

  @override
  Widget build(BuildContext context) {
    final labelStyle = Theme.of(context).textTheme.labelMedium;
    if (solved >= total) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _StatusCircle(
            color: AppColors.success,
            icon: Icons.check_rounded,
          ),
          const SizedBox(height: 6),
          Text(
            AppStrings.completed,
            style: labelStyle?.copyWith(color: AppColors.success),
          ),
        ],
      );
    }
    if (solved == 0) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _StatusCircle(
            color: AppColors.ink,
            icon: Icons.arrow_forward_rounded,
          ),
          const SizedBox(height: 6),
          Text(AppStrings.start, style: labelStyle),
        ],
      );
    }
    return SizedBox.square(
      dimension: 52,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: solved / total,
            strokeWidth: 5,
            strokeCap: StrokeCap.round,
            backgroundColor: AppColors.line,
          ),
          Center(child: Text('$solved/$total', style: labelStyle)),
        ],
      ),
    );
  }
}

/// Filled circle with a white icon.
class _StatusCircle extends StatelessWidget {
  const _StatusCircle({required this.color, required this.icon});

  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Icon(icon, color: Colors.white),
    );
  }
}
