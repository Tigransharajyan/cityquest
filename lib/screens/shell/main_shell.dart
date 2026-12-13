import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/strings.dart';
import '../../state/catalog_controller.dart';
import '../../widgets/common.dart';
import '../categories/categories_screen.dart';
import '../favorites/favorites_screen.dart';
import '../home/home_screen.dart';
import '../quests/quests_screen.dart';
import 'city_nav_bar.dart';

/// Root screen: four tabs with a floating bottom navigation bar.
///
/// While the catalog loads it shows a spinner; if loading fails it shows an
/// error with a "retry" button instead of the tabs.
class MainShell extends StatefulWidget {
  /// Creates the shell.
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  /// Index of the open tab: 0 places, 1 categories, 2 quests, 3 favorites.
  int _tabIndex = 0;

  /// Switches to another tab.
  ///
  /// @param index index of the tab to open
  void _selectTab(int index) {
    if (index == _tabIndex) return;
    setState(() => _tabIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final status = context.select<CatalogController, LoadStatus>(
      (catalog) => catalog.status,
    );

    return PopScope(
      // The system "back" gesture first returns to the first tab, and only
      // then closes the app.
      canPop: _tabIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _selectTab(0);
      },
      child: Scaffold(
        extendBody: true,
        body: switch (status) {
          LoadStatus.loading => const Center(
            child: CircularProgressIndicator(),
          ),
          LoadStatus.failed => EmptyState(
            icon: Icons.cloud_off_rounded,
            title: AppStrings.loadingError,
            message: AppStrings.loadingErrorHint,
            actionLabel: AppStrings.retry,
            onAction: context.read<CatalogController>().load,
          ),
          LoadStatus.ready => IndexedStack(
            index: _tabIndex,
            children: [
              const HomeScreen(),
              const CategoriesScreen(),
              const QuestsScreen(),
              FavoritesScreen(onExplore: () => _selectTab(0)),
            ],
          ),
        },
        bottomNavigationBar: status == LoadStatus.ready
            ? CityNavBar(currentIndex: _tabIndex, onSelected: _selectTab)
            : null,
      ),
    );
  }
}
