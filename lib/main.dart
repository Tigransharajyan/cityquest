import 'dart:developer' as developer;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'data/catalog_repository.dart';
import 'data/key_value_store.dart';

/// Entry point: opens storage, locks portrait orientation and starts the app.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  final store = await _openStore();
  runApp(CityQuestRoot(store: store, repository: AssetCatalogRepository()));
}

/// Opens the persistent storage of the device.
///
/// If it cannot be opened, the app still starts with in-memory storage:
/// everything works, but favorites and points are not kept after restart.
///
/// @return a ready-to-use [KeyValueStore]
Future<KeyValueStore> _openStore() async {
  try {
    return PreferencesStore(await SharedPreferences.getInstance());
  } catch (error, stackTrace) {
    developer.log(
      'Persistent storage unavailable, using memory',
      name: 'main',
      error: error,
      stackTrace: stackTrace,
    );
    return MemoryStore();
  }
}
