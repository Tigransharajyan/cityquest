import 'package:cityquest/app.dart';
import 'package:cityquest/core/strings.dart';
import 'package:cityquest/data/key_value_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/fixtures.dart';

/// Starts the whole app with fake data on a tall phone-like screen.
///
/// @param tester widget tester of the current test
/// @param repository data source, the default returns [testCatalog]
Future<void> _pumpApp(
  WidgetTester tester, {
  FakeCatalogRepository? repository,
}) async {
  tester.view.physicalSize = const Size(1200, 4000);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    CityQuestRoot(
      store: MemoryStore(),
      repository: repository ?? FakeCatalogRepository(),
    ),
  );
  await tester.pumpAndSettle();
}

/// Taps a tab of the bottom navigation bar.
///
/// @param tester widget tester of the current test
/// @param index 0 places, 1 categories, 2 quests, 3 favorites
Future<void> _openTab(WidgetTester tester, int index) async {
  await tester.tap(find.byKey(ValueKey('nav_tab_$index')));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('home lists places and search filters them', (tester) async {
    await _pumpApp(tester);

    expect(find.text(AppStrings.allPlaces), findsOneWidget);
    expect(find.text('Անգլիական այգի'), findsWidgets);

    await tester.enterText(find.byType(TextField), 'օպերային');
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.searchResults), findsOneWidget);
    expect(find.text('Օպերային թատրոն'), findsOneWidget);
    expect(find.text('Անգլիական այգի'), findsNothing);
  });

  testWidgets('a search without results offers to clear filters', (
    tester,
  ) async {
    await _pumpApp(tester);

    await tester.enterText(find.byType(TextField), 'զզզզ');
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.nothingFound), findsOneWidget);

    await tester.tap(find.text(AppStrings.clearFilters));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.allPlaces), findsOneWidget);
  });

  testWidgets('a liked place appears in favorites and can be removed', (
    tester,
  ) async {
    await _pumpApp(tester);
    await _openTab(tester, 3);
    expect(find.text(AppStrings.favoritesEmptyTitle), findsOneWidget);

    await _openTab(tester, 0);
    await tester.enterText(find.byType(TextField), 'Անգլիական');
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(AppStrings.addToFavorites));
    await tester.pumpAndSettle();

    await _openTab(tester, 3);
    expect(find.text('Անգլիական այգի'), findsOneWidget);

    await tester.drag(find.byType(Dismissible), const Offset(-500, 0));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.favoritesEmptyTitle), findsOneWidget);

    await tester.tap(find.text(AppStrings.undo));
    await tester.pumpAndSettle();
    expect(find.text('Անգլիական այգի'), findsOneWidget);
  });

  testWidgets('playing a quest: hint after a mistake, then completion', (
    tester,
  ) async {
    await _pumpApp(tester);
    await _openTab(tester, 2);

    await tester.tap(find.text(testQuest.title));
    await tester.pumpAndSettle();
    expect(find.text('Հարց 1'), findsOneWidget);
    expect(find.text('Հարց 2'), findsNothing, reason: 'step 2 is locked');

    await tester.tap(find.text('Սխալ 1'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Հուշում 1'), findsOneWidget);

    await tester.tap(find.text('Ճիշտ 1'));
    await tester.pumpAndSettle();
    expect(find.text('Հարց 2'), findsOneWidget, reason: 'step 2 unlocked');

    await tester.tap(find.text('Ճիշտ 2'));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.questCompletedTitle), findsOneWidget);

    await tester.tap(find.text(AppStrings.questCompletedAction));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.questCompletedTitle), findsNothing);
  });

  testWidgets('a loading error shows a retry button that works', (
    tester,
  ) async {
    final repository = FakeCatalogRepository(failuresBeforeSuccess: 1);
    await _pumpApp(tester, repository: repository);

    expect(find.text(AppStrings.loadingError), findsOneWidget);

    await tester.tap(find.text(AppStrings.retry));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.loadingError), findsNothing);
    expect(find.text(AppStrings.allPlaces), findsOneWidget);
  });

  testWidgets('a place opens its details with address and facts', (
    tester,
  ) async {
    await _pumpApp(tester);
    await tester.enterText(find.byType(TextField), 'Անգլիական');
    await tester.pumpAndSettle();

    await tester.tap(find.text('Անգլիական այգի'));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.openInMaps), findsOneWidget);
    expect(find.text('Փաստ 2'), findsOneWidget);
    expect(find.text('Մարտիրոս Սարյան փողոց'), findsOneWidget);
  });
}
