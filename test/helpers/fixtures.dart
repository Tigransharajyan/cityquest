import 'package:cityquest/data/catalog_repository.dart';
import 'package:cityquest/models/place.dart';
import 'package:cityquest/models/quest.dart';

/// Builds the JSON of a valid place. Override fields to create variants.
///
/// @param id place id
/// @param name place name
/// @param category category id from `places.json`
/// @param address street address
/// @return JSON map accepted by `Place.fromJson`
Map<String, dynamic> placeJson({
  String id = 'cascade',
  String name = 'Կասկադ',
  String category = 'monuments',
  String address = 'Թամանյան փողոց',
}) => {
  'id': id,
  'name': name,
  'category': category,
  'shortDescription': 'Աստիճաններ և արվեստ $name',
  'description': 'Առաջին պարբերություն։\n\nԵրկրորդ պարբերություն։',
  'facts': ['Փաստ 1', 'Փաստ 2', 'Փաստ 3'],
  'address': address,
  'latitude': 40.19,
  'longitude': 44.51,
  'openingHours': 'Շուրջօրյա',
  'entryFee': 'Անվճար',
  'yearBuilt': '1971',
  'photos': [
    {
      'asset': 'assets/images/places/$id.jpg',
      'author': 'Test Author',
      'license': 'CC BY 4.0',
      'sourceUrl': 'https://commons.wikimedia.org/wiki/File:Test.jpg',
    },
  ],
};

/// Builds the JSON of a valid two-step quest.
///
/// @param id quest id
/// @param placeIds places of the two steps
/// @param points points for completing the quest
/// @return JSON map accepted by `Quest.fromJson`
Map<String, dynamic> questJson({
  String id = 'walk',
  List<String> placeIds = const ['cascade', 'opera'],
  int points = 30,
}) => {
  'id': id,
  'title': 'Զբոսանք',
  'description': 'Կարճ զբոսանք կենտրոնով',
  'difficulty': 'easy',
  'points': points,
  'durationMinutes': 60,
  'steps': [
    for (var i = 0; i < placeIds.length; i++)
      {
        'placeId': placeIds[i],
        'question': 'Հարց ${i + 1}',
        'options': ['Սխալ ${i + 1}', 'Ճիշտ ${i + 1}', 'Այլ ${i + 1}'],
        'correctIndex': 1,
        'hint': 'Հուշում ${i + 1}',
      },
  ],
};

/// Three places from different categories.
final List<Place> testPlaces = [
  Place.fromJson(placeJson()),
  Place.fromJson(
    placeJson(
      id: 'opera',
      name: 'Օպերային թատրոն',
      category: 'culture',
      address: 'Թումանյան փողոց 36',
    ),
  ),
  Place.fromJson(
    placeJson(
      id: 'english_park',
      name: 'Անգլիական այգի',
      category: 'parks',
      address: 'Մարտիրոս Սարյան փողոց',
    ),
  ),
];

/// A quest through the first two test places.
final Quest testQuest = Quest.fromJson(questJson());

/// The small catalog used by controller and widget tests.
final Catalog testCatalog = Catalog(places: testPlaces, quests: [testQuest]);

/// [CatalogRepository] that returns prepared data or fails on purpose.
class FakeCatalogRepository implements CatalogRepository {
  /// Creates the fake.
  ///
  /// @param catalog data to return
  /// @param failuresBeforeSuccess how many first calls should throw
  FakeCatalogRepository({Catalog? catalog, this.failuresBeforeSuccess = 0})
    : catalog = catalog ?? testCatalog;

  final Catalog catalog;
  int failuresBeforeSuccess;

  /// Number of times [loadCatalog] was called.
  int calls = 0;

  @override
  Future<Catalog> loadCatalog() async {
    calls++;
    if (failuresBeforeSuccess > 0) {
      failuresBeforeSuccess--;
      throw const CatalogLoadException('Simulated failure');
    }
    return catalog;
  }
}
