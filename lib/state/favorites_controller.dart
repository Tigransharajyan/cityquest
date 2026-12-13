import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

import '../data/key_value_store.dart';
import '../models/place.dart';

/// Keeps the list of places the user marked as favorite.
///
/// The list is saved on the device, so favorites survive app restarts.
/// The newest favorite is always first.
class FavoritesController extends ChangeNotifier {
  /// Creates the controller and restores previously saved favorites.
  ///
  /// @param store storage used to save the favorites
  FavoritesController(this._store) : _ids = _restore(_store);

  /// Storage key; the value is a JSON array of place ids.
  static const storageKey = 'favorite_place_ids';

  final KeyValueStore _store;
  List<String> _ids;

  /// Ids of favorite places, newest first.
  List<String> get ids => _ids;

  /// Checks whether a place is a favorite.
  ///
  /// @param placeId id of the place
  /// @return `true` if the place is in favorites
  bool isFavorite(String placeId) => _ids.contains(placeId);

  /// Adds the place to favorites or removes it if it is already there.
  ///
  /// @param placeId id of the place
  /// @return `true` if the place is a favorite after the call
  Future<bool> toggle(String placeId) async {
    if (isFavorite(placeId)) {
      await remove(placeId);
      return false;
    }
    await add(placeId);
    return true;
  }

  /// Adds a place to favorites (does nothing if it is already there).
  ///
  /// @param placeId id of the place
  /// @param index position in the list; `0` (the default) means "newest".
  ///   Used by "undo" to put a removed place back where it was.
  Future<void> add(String placeId, {int index = 0}) async {
    if (isFavorite(placeId)) return;
    final position = index.clamp(0, _ids.length);
    await _replaceWith([..._ids]..insert(position, placeId));
  }

  /// Removes a place from favorites (does nothing if it is not there).
  ///
  /// @param placeId id of the place
  Future<void> remove(String placeId) async {
    if (!isFavorite(placeId)) return;
    await _replaceWith(_ids.where((id) => id != placeId).toList());
  }

  /// Turns the saved ids into [Place] objects, keeping the favorites order.
  ///
  /// Ids of places that no longer exist in the catalog are skipped.
  ///
  /// @param allPlaces every place of the catalog
  /// @return favorite places, newest first
  List<Place> favoritePlaces(List<Place> allPlaces) {
    final placesById = {for (final place in allPlaces) place.id: place};
    return _ids
        .map((id) => placesById[id])
        .whereType<Place>()
        .toList(growable: false);
  }

  /// Replaces the whole list with a new one, notifies listeners and saves.
  ///
  /// @param newIds the new list of ids
  Future<void> _replaceWith(List<String> newIds) async {
    _ids = List.unmodifiable(newIds);
    notifyListeners();
    try {
      await _store.writeString(storageKey, jsonEncode(_ids));
    } on StorageException catch (error, stackTrace) {
      // The change stays in memory for this session; only saving failed.
      developer.log(
        'Could not save favorites',
        name: 'FavoritesController',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// Reads favorites saved during a previous session.
  ///
  /// @param store storage to read from
  /// @return saved ids, or an empty list if nothing valid was saved
  static List<String> _restore(KeyValueStore store) {
    final raw = store.readString(storageKey);
    if (raw == null) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return List.unmodifiable(decoded.whereType<String>());
      }
    } on FormatException catch (error) {
      developer.log(
        'Saved favorites are corrupted, starting fresh',
        name: 'FavoritesController',
        error: error,
      );
    }
    return const [];
  }
}
