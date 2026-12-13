import 'json_reader.dart';

/// A bundled photo of a place together with its attribution.
///
/// The author, license and source link are shown in the app because the
/// photos come from Wikimedia Commons under Creative Commons licenses.
class PlacePhoto {
  /// Creates a photo description.
  ///
  /// @param asset path of the image inside the app bundle
  /// @param author name of the photographer
  /// @param license short license name, e.g. "CC BY-SA 4.0"
  /// @param sourceUrl page of the original file on Wikimedia Commons
  const PlacePhoto({
    required this.asset,
    required this.author,
    required this.license,
    required this.sourceUrl,
  });

  /// Builds a [PlacePhoto] from one entry of the `photos` array.
  ///
  /// @param json decoded JSON object
  /// @return parsed photo
  /// @throws FormatException when a required field is missing
  factory PlacePhoto.fromJson(Map<String, dynamic> json) {
    return PlacePhoto(
      asset: readString(json, 'asset'),
      author: readString(json, 'author'),
      license: readString(json, 'license'),
      sourceUrl: readString(json, 'sourceUrl'),
    );
  }

  final String asset;
  final String author;
  final String license;
  final String sourceUrl;
}
