import 'package:material_ui/material_ui.dart';

import '../core/theme/category_style.dart';
import '../models/place_category.dart';

/// Small colored dot followed by the category name, e.g. "● Այգիներ".
class CategoryLabel extends StatelessWidget {
  /// Creates the label.
  ///
  /// @param category category to show
  /// @param onDark use white text for dark or photo backgrounds
  const CategoryLabel({super.key, required this.category, this.onDark = false});

  final PlaceCategory category;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final textColor = onDark ? Colors.white : category.color;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: onDark ? Colors.white : category.color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          category.label,
          style: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: textColor),
        ),
      ],
    );
  }
}
