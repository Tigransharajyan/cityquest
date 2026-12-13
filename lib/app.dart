import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/strings.dart';
import 'core/theme/app_theme.dart';
import 'data/catalog_repository.dart';
import 'data/key_value_store.dart';
import 'screens/shell/main_shell.dart';
import 'state/catalog_controller.dart';
import 'state/favorites_controller.dart';
import 'state/quest_progress_controller.dart';

/// Creates the app-wide state objects and puts them above the whole app,
/// so any screen can read them with `context.watch` / `context.read`.
///
/// Storage and data source are passed in from outside, which lets tests run
/// the real app with an in-memory store and fake data.
class CityQuestRoot extends StatelessWidget {
  /// Creates the root widget.
  ///
  /// @param store key-value storage for favorites and quest progress
  /// @param repository source of places and quests
  const CityQuestRoot({
    super.key,
    required this.store,
    required this.repository,
  });

  final KeyValueStore store;
  final CatalogRepository repository;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CatalogController(repository)..load(),
        ),
        ChangeNotifierProvider(create: (_) => FavoritesController(store)),
        ChangeNotifierProvider(create: (_) => QuestProgressController(store)),
      ],
      child: const CityQuestApp(),
    );
  }
}

/// The `MaterialApp`: theme, Armenian locale and the first screen.
class CityQuestApp extends StatelessWidget {
  /// Creates the app widget.
  const CityQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      locale: const Locale('hy'),
      supportedLocales: const [Locale('hy'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: const MainShell(),
    );
  }
}
