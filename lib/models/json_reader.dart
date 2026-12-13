/// Small helpers that read typed values from decoded JSON maps.
///
/// Every helper throws a [FormatException] with the field name when the
/// value is missing or has the wrong type. This turns broken data files into
/// clear error messages instead of random crashes deep inside the UI.
library;

/// Reads a non-empty string field.
///
/// @param json decoded JSON object
/// @param key field name
/// @return the string value
/// @throws FormatException when the field is missing, not a string or empty
String readString(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is! String || value.trim().isEmpty) {
    throw FormatException('Field "$key" must be a non-empty string');
  }
  return value;
}

/// Reads a whole number field.
///
/// @param json decoded JSON object
/// @param key field name
/// @return the integer value
/// @throws FormatException when the field is missing or not an integer
int readInt(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is! int) {
    throw FormatException('Field "$key" must be an integer');
  }
  return value;
}

/// Reads a numeric field as a double (accepts both `40` and `40.18`).
///
/// @param json decoded JSON object
/// @param key field name
/// @return the numeric value as double
/// @throws FormatException when the field is missing or not a number
double readDouble(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is! num) {
    throw FormatException('Field "$key" must be a number');
  }
  return value.toDouble();
}

/// Reads a list of strings.
///
/// @param json decoded JSON object
/// @param key field name
/// @return unmodifiable list of strings
/// @throws FormatException when the field is not a list of strings
List<String> readStringList(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is! List || value.any((item) => item is! String)) {
    throw FormatException('Field "$key" must be a list of strings');
  }
  return List.unmodifiable(value.cast<String>());
}

/// Reads a list of JSON objects.
///
/// @param json decoded JSON object
/// @param key field name
/// @return list of JSON objects
/// @throws FormatException when the field is not a list of objects
List<Map<String, dynamic>> readObjectList(
  Map<String, dynamic> json,
  String key,
) {
  final value = json[key];
  if (value is! List || value.any((item) => item is! Map<String, dynamic>)) {
    throw FormatException('Field "$key" must be a list of objects');
  }
  return value.cast<Map<String, dynamic>>();
}
