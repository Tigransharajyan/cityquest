import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../models/place.dart';
import '../models/quest.dart';

/// Everything the app shows: all places and all quests.
class Catalog {
  /// Creates a catalog with unmodifiable copies of the given lists.
  ///
  /// @param places all places of the city
  /// @param quests all quests that use those places
  Catalog({required List<Place> places, required List<Quest> quests})
    : places = List.unmodifiable(places),
      quests = List.unmodifiable(quests);

  final List<Place> places;
  final List<Quest> quests;
}

/// Thrown when the catalog cannot be loaded or contains invalid data.
class CatalogLoadException implements Exception {
  /// Creates the exception.
  ///
  /// @param message technical description for logs
  /// @param cause original error, if any
  const CatalogLoadException(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => 'CatalogLoadException: $message';
}

/// Source of the catalog data (Repository pattern).
///
/// The UI and controllers only know this interface, so the data could later
/// come from a server instead of local files without changing any screen.
abstract interface class CatalogRepository {
  /// Loads all places and quests.
  ///
  /// @return the loaded [Catalog]
  /// @throws CatalogLoadException when data is missing or invalid
  Future<Catalog> loadCatalog();
}

/// [CatalogRepository] that reads JSON files bundled with the app.
class AssetCatalogRepository implements CatalogRepository {
  /// Creates the repository.
  ///
  /// @param bundle asset bundle to read from; defaults to [rootBundle]
  ///   (tests pass their own bundle with fake data)
  AssetCatalogRepository({AssetBundle? bundle})
    : _bundle = bundle ?? rootBundle;

  /// Path of the places data file declared in `pubspec.yaml`.
  static const placesAsset = 'assets/data/places.json';

  /// Path of the quests data file declared in `pubspec.yaml`.
  static const questsAsset = 'assets/data/quests.json';

  final AssetBundle _bundle;

  @override
  Future<Catalog> loadCatalog() async {
    try {
      final sources = await Future.wait([
        _bundle.loadString(placesAsset),
        _bundle.loadString(questsAsset),
      ]);
      final places = parsePlaces(sources[0]);
      final quests = parseQuests(sources[1]);
      validateQuestPlaces(places, quests);
      return Catalog(places: places, quests: quests);
    } on FormatException catch (error, stackTrace) {
      developer.log(
        'Invalid catalog data',
        name: 'CatalogRepository',
        error: error,
        stackTrace: stackTrace,
      );
      throw CatalogLoadException('Invalid data: ${error.message}', error);
    } on FlutterError catch (error, stackTrace) {
      // rootBundle throws FlutterError when an asset file does not exist.
      developer.log(
        'Catalog asset is missing',
        name: 'CatalogRepository',
        error: error,
        stackTrace: stackTrace,
      );
      throw CatalogLoadException('Data file is missing', error);
    }
  }

  /// Converts the text of `places.json` into [Place] objects.
  ///
  /// @param source raw JSON text
  /// @return parsed places in file order
  /// @throws FormatException when JSON is broken, a place is invalid or two
  ///   places share the same id
  static List<Place> parsePlaces(String source) {
    final places = _decodeObjectList(source).map(Place.fromJson).toList();
    final ids = places.map((place) => place.id).toSet();
    if (ids.length != places.length) {
      throw const FormatException('Place ids must be unique');
    }
    return places;
  }

  /// Converts the text of `quests.json` into [Quest] objects.
  ///
  /// @param source raw JSON text
  /// @return parsed quests in file order
  /// @throws FormatException when JSON is broken or a quest is invalid
  static List<Quest> parseQuests(String source) {
    return _decodeObjectList(source).map(Quest.fromJson).toList();
  }

  /// Makes sure every quest step points to a place that really exists.
  ///
  /// @param places all loaded places
  /// @param quests all loaded quests
  /// @throws FormatException naming the first unknown place id
  static void validateQuestPlaces(List<Place> places, List<Quest> quests) {
    final placeIds = places.map((place) => place.id).toSet();
    for (final quest in quests) {
      for (final step in quest.steps) {
        if (!placeIds.contains(step.placeId)) {
          throw FormatException(
            'Quest "${quest.id}" uses unknown place "${step.placeId}"',
          );
        }
      }
    }
  }

  /// Decodes JSON text that must contain a list of objects.
  ///
  /// @param source raw JSON text
  /// @return list of JSON objects
  /// @throws FormatException when the text is not a JSON list of objects
  static List<Map<String, dynamic>> _decodeObjectList(String source) {
    final decoded = jsonDecode(source);
    if (decoded is! List || decoded.any((e) => e is! Map<String, dynamic>)) {
      throw const FormatException('Expected a JSON list of objects');
    }
    return decoded.cast<Map<String, dynamic>>();
  }
}
