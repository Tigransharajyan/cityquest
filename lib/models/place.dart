import 'json_reader.dart';
import 'place_category.dart';
import 'place_photo.dart';

/// A point of interest in the city: a monument, museum, park and so on.
///
/// Instances are immutable: all fields are final and lists are unmodifiable.
class Place {
  /// Creates a place. Normally places are created by [Place.fromJson].
  const Place({
    required this.id,
    required this.name,
    required this.category,
    required this.shortDescription,
    required this.description,
    required this.facts,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.openingHours,
    required this.entryFee,
    required this.yearBuilt,
    required this.photos,
  });

  /// Builds a [Place] from one object of `places.json`.
  ///
  /// @param json decoded JSON object
  /// @return parsed place
  /// @throws FormatException when a field is missing or has a wrong type
  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: readString(json, 'id'),
      name: readString(json, 'name'),
      category: PlaceCategory.fromId(readString(json, 'category')),
      shortDescription: readString(json, 'shortDescription'),
      description: readString(json, 'description'),
      facts: readStringList(json, 'facts'),
      address: readString(json, 'address'),
      latitude: readDouble(json, 'latitude'),
      longitude: readDouble(json, 'longitude'),
      openingHours: readString(json, 'openingHours'),
      entryFee: readString(json, 'entryFee'),
      yearBuilt: readString(json, 'yearBuilt'),
      photos: List.unmodifiable(
        readObjectList(json, 'photos').map(PlacePhoto.fromJson),
      ),
    );
  }

  /// Unique identifier, e.g. `"cascade"`.
  final String id;
  final String name;
  final PlaceCategory category;

  /// One sentence shown in lists and cards.
  final String shortDescription;

  /// Full text; paragraphs are separated by an empty line.
  final String description;
  final List<String> facts;
  final String address;
  final double latitude;
  final double longitude;
  final String openingHours;
  final String entryFee;
  final String yearBuilt;
  final List<PlacePhoto> photos;

  /// Main photo of the place, or `null` when the place has no photos.
  PlacePhoto? get coverPhoto => photos.isEmpty ? null : photos.first;

  /// Splits [description] into separate, trimmed, non-empty paragraphs.
  ///
  /// @return paragraphs in reading order
  List<String> get paragraphs => description
      .split('\n\n')
      .map((paragraph) => paragraph.trim())
      .where((paragraph) => paragraph.isNotEmpty)
      .toList(growable: false);

  @override
  bool operator ==(Object other) => other is Place && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
