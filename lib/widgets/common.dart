import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';

/// Section title with an optional small note on the right.
class SectionHeader extends StatelessWidget {
  /// Creates the header.
  ///
  /// @param title section title
  /// @param trailing optional note, e.g. "17 վայր"
  /// @param padding space around the header
  const SectionHeader({
    super.key,
    required this.title,
    this.trailing,
    this.padding = const EdgeInsets.fromLTRB(20, 28, 20, 8),
  });

  final String title;
  final String? trailing;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Expanded(child: Text(title, style: textTheme.titleLarge)),
          if (trailing != null) Text(trailing!, style: textTheme.bodySmall),
        ],
      ),
    );
  }
}

/// Friendly message for empty lists and errors, with an optional button.
class EmptyState extends StatelessWidget {
  /// Creates the message.
  ///
  /// @param icon large icon at the top
  /// @param title short headline
  /// @param message optional explanation
  /// @param actionLabel optional button text
  /// @param onAction called when the button is pressed
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: const BoxDecoration(
                color: AppColors.apricotSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 40, color: AppColors.apricot),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              textAlign: TextAlign.center,
              style: textTheme.titleLarge,
            ),
            if (message != null) ...[
              const SizedBox(height: 8),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium,
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 24),
              FilledButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Small icon + text pair, e.g. "🕑 90 րոպե" in quest cards.
class MetaItem extends StatelessWidget {
  /// Creates the item.
  ///
  /// @param icon leading icon
  /// @param label text after the icon
  /// @param color color of both icon and text
  const MetaItem({
    super.key,
    required this.icon,
    required this.label,
    this.color = AppColors.inkSoft,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: color),
        ),
      ],
    );
  }
}

/// Rounded colored pill with a short text, e.g. a quest difficulty.
class Pill extends StatelessWidget {
  /// Creates the pill.
  ///
  /// @param label text inside the pill
  /// @param color accent color; the background is a pale version of it
  const Pill({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(color: color),
      ),
    );
  }
}
