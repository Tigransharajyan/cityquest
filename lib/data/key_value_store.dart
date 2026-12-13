import 'package:shared_preferences/shared_preferences.dart';

/// Minimal key-value storage used by the controllers to save user data.
///
/// Controllers depend on this small interface instead of directly on
/// `SharedPreferences`. This keeps them easy to test (see [MemoryStore])
/// and lets the app keep working even if the device storage is unavailable.
abstract interface class KeyValueStore {
  /// Reads a previously saved value.
  ///
  /// @param key storage key
  /// @return saved string or `null` when nothing is stored under [key]
  String? readString(String key);

  /// Saves a value under a key, replacing any previous value.
  ///
  /// @param key storage key
  /// @param value string to store
  /// @throws StorageException when the value could not be written
  Future<void> writeString(String key, String value);
}

/// Thrown when the device refuses to save data.
class StorageException implements Exception {
  /// Creates the exception.
  ///
  /// @param message description of what failed
  const StorageException(this.message);

  final String message;

  @override
  String toString() => 'StorageException: $message';
}

/// [KeyValueStore] backed by `SharedPreferences` (persistent on device).
class PreferencesStore implements KeyValueStore {
  /// Wraps an already initialized `SharedPreferences` instance.
  ///
  /// @param preferences instance from `SharedPreferences.getInstance()`
  const PreferencesStore(this._preferences);

  final SharedPreferences _preferences;

  @override
  String? readString(String key) => _preferences.getString(key);

  @override
  Future<void> writeString(String key, String value) async {
    final saved = await _preferences.setString(key, value);
    if (!saved) {
      throw StorageException('Could not save value for "$key"');
    }
  }
}

/// [KeyValueStore] that keeps values only in memory.
///
/// Used in tests and as a fallback when persistent storage cannot be
/// opened: the app still works, data just is not kept after a restart.
class MemoryStore implements KeyValueStore {
  /// Creates an in-memory store, optionally pre-filled with values.
  ///
  /// @param initialValues values available from the start
  MemoryStore([Map<String, String> initialValues = const {}])
    : _values = Map.of(initialValues);

  final Map<String, String> _values;

  @override
  String? readString(String key) => _values[key];

  @override
  Future<void> writeString(String key, String value) async {
    _values[key] = value;
  }
}
