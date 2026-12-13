import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

import '../data/catalog_repository.dart';
import '../models/place.dart';
import '../models/place_category.dart';
import '../models/quest.dart';

/// Loading state of the catalog.
enum LoadStatus { loading, ready, failed }

/// Holds all places and quests and answers questions about them.
///
/// Screens listen to this controller: when the data finishes loading (or
/// fails) they rebuild automatically through `provider`.
class CatalogController extends ChangeNotifier {
  /// Creates the controller. Call [load] to fetch the data.
  ///
  /// @param repository where the catalog is loaded from
  CatalogController(this._repository);

  final CatalogRepository _repository;

  LoadStatus _status = LoadStatus.loading;
  Catalog _catalog = Catalog(places: const [], quests: const []);
  Map<String, Place> _placesById = const {};
  bool _isDisposed = false;

  /// Current loading state.
  LoadStatus get status => _status;

  /// All places in the order of the data file.
  List<Place> get places => _catalog.places;

  /// All quests in the order of the data file.
  List<Quest> get quests => _catalog.quests;

  /// Total number of points the user can earn by completing every quest.
  int get maxPoints => quests.fold(0, (sum, quest) => sum + quest.points);

  /// Loads (or reloads after an error) the catalog from the repository.
  ///
  /// Never throws: failures are logged and exposed as [LoadStatus.failed],
  /// so the UI can show a friendly message with a "retry" button.
  ///
  /// @return a future that completes when loading has finished
  Future<void> load() async {
    if (_status != LoadStatus.loading) {
      _status = LoadStatus.loading;
      notifyListeners();
    }
    try {
      final catalog = await _repository.loadCatalog();
      _catalog = catalog;
      _placesById = {for (final place in catalog.places) place.id: place};
      _status = LoadStatus.ready;
    } catch (error, stackTrace) {
      developer.log(
        'Catalog failed to load',
        name: 'CatalogController',
        error: error,
        stackTrace: stackTrace,
      );
      _status = LoadStatus.failed;
    }
    if (!_isDisposed) notifyListeners();
  }

  /// Finds a place by its id.
  ///
  /// @param id place identifier
  /// @return the place, or `null` if no place has this id
  Place? placeById(String id) => _placesById[id];

  /// Finds a quest by its id.
  ///
  /// @param id quest identifier
  /// @return the quest, or `null` if no quest has this id
  Quest? questById(String id) {
    for (final quest in quests) {
      if (quest.id == id) return quest;
    }
    return null;
  }

  /// Lists the places of one category.
  ///
  /// @param category category to filter by
  /// @return places of that category in data-file order
  List<Place> placesIn(PlaceCategory category) => places
      .where((place) => place.category == category)
      .toList(growable: false);

  /// Lists the quests whose route passes through a place.
  ///
  /// @param placeId id of the place
  /// @return matching quests
  List<Quest> questsForPlace(String placeId) => quests
      .where((quest) => quest.involvesPlace(placeId))
      .toList(growable: false);

  /// Picks the "place of the day": a different place every calendar day,
  /// the same for every launch during that day.
  ///
  /// @param date the current date
  /// @return the place for that day, or `null` when there are no places
  Place? placeOfTheDay(DateTime date) {
    if (places.isEmpty) return null;
    final day = DateTime.utc(date.year, date.month, date.day);
    final dayNumber = day.difference(DateTime.utc(2000)).inDays;
    return places[dayNumber % places.length];
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
