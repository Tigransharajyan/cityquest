import 'package:material_ui/material_ui.dart';

import '../../core/strings.dart';
import '../../core/theme/app_colors.dart';

/// One destination of the navigation bar.
class _NavItem {
  const _NavItem(this.icon, this.selectedIcon, this.label);

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

/// Floating dark navigation bar.
///
/// The selected tab grows into an apricot pill with its name; the other tabs
/// show only their icons. The width change is animated.
class CityNavBar extends StatelessWidget {
  /// Creates the bar.
  ///
  /// @param currentIndex index of the selected tab
  /// @param onSelected called with the index of the tapped tab
  const CityNavBar({
    super.key,
    required this.currentIndex,
    required this.onSelected,
  });

  /// Share of the bar width taken by the selected tab.
  static const _selectedShare = 0.52;

  static const _items = [
    _NavItem(
      Icons.explore_outlined,
      Icons.explore_rounded,
      AppStrings.tabExplore,
    ),
    _NavItem(
      Icons.grid_view_outlined,
      Icons.grid_view_rounded,
      AppStrings.tabCategories,
    ),
    _NavItem(Icons.flag_outlined, Icons.flag_rounded, AppStrings.tabQuests),
    _NavItem(
      Icons.favorite_border_rounded,
      Icons.favorite_rounded,
      AppStrings.tabFavorites,
    ),
  ];

  final int currentIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Container(
          height: 68,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.ink,
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: AppColors.ink.withValues(alpha: 0.28),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final selectedWidth = constraints.maxWidth * _selectedShare;
              final otherWidth =
                  (constraints.maxWidth - selectedWidth) / (_items.length - 1);
              return Row(
                children: [
                  for (var i = 0; i < _items.length; i++)
                    _NavButton(
                      key: ValueKey('nav_tab_$i'),
                      item: _items[i],
                      isSelected: i == currentIndex,
                      width: i == currentIndex ? selectedWidth : otherWidth,
                      onTap: () => onSelected(i),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// A single tab button inside [CityNavBar].
class _NavButton extends StatelessWidget {
  const _NavButton({
    super.key,
    required this.item,
    required this.isSelected,
    required this.width,
    required this.onTap,
  });

  final _NavItem item;
  final bool isSelected;
  final double width;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = isSelected
        ? Colors.white
        : Colors.white.withValues(alpha: 0.6);
    return Semantics(
      button: true,
      selected: isSelected,
      label: item.label,
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
        width: width,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.apricot : Colors.transparent,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(18),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    isSelected ? item.selectedIcon : item.icon,
                    color: foreground,
                    size: 22,
                  ),
                  if (isSelected) ...[
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        item.label,
                        maxLines: 1,
                        softWrap: false,
                        overflow: TextOverflow.fade,
                        style: Theme.of(context).textTheme.labelLarge
                            ?.copyWith(color: Colors.white, fontSize: 12.5),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
