import 'package:material_ui/material_ui.dart';

import '../../../core/strings.dart';
import '../../../core/theme/app_colors.dart';

/// Rounded search box with a "clear" button that appears while typing.
class SearchField extends StatelessWidget {
  /// Creates the field.
  ///
  /// @param controller holds the typed text
  /// @param onChanged called with the new text after every change
  const SearchField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide.none,
    );
    // Rebuild only the suffix button when the text changes.
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) => TextField(
        controller: controller,
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        style: Theme.of(context).textTheme.bodyLarge,
        decoration: InputDecoration(
          hintText: AppStrings.searchHint,
          hintStyle: Theme.of(context).textTheme.bodyLarge
              ?.copyWith(color: AppColors.inkFaint),
          filled: true,
          fillColor: AppColors.mist,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: AppColors.inkSoft,
          ),
          suffixIcon: value.text.isEmpty
              ? null
              : IconButton(
                  tooltip: AppStrings.clearSearch,
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () {
                    controller.clear();
                    onChanged('');
                  },
                ),
          border: border,
          enabledBorder: border,
          focusedBorder: border.copyWith(
            borderSide: const BorderSide(color: AppColors.ink, width: 1.5),
          ),
        ),
      ),
    );
  }
}
