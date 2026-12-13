import 'dart:convert';
import 'dart:io';

import 'package:cityquest/data/catalog_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

/// Asset bundle that serves files from a map instead of the real assets.
class _MapAssetBundle extends CachingAssetBundle {
  _MapAssetBundle(this._files);

  final Map<String, String> _files;

  @override
  Future<ByteData> load(String key) async {
    final text = _files[key];
    if (text == null) throw FlutterError('Asset $key not found');
    return ByteData.sublistView(utf8.encode(text));
  }
}

void main() {
  group('AssetCatalogRepository', () {
    test('loads places and quests from the bundle', () async {
      final repository = AssetCatalogRepository(
        bundle: _MapAssetBundle({
          AssetCatalogRepository.placesAsset: jsonEncode([
            placeJson(),
            placeJson(id: 'opera', category: 'culture'),
          ]),
          AssetCatalogRepository.questsAsset: jsonEncode([questJson()]),
        }),
      );

      final catalog = await repository.loadCatalog();

      expect(catalog.places, hasLength(2));
      expect(catalog.quests.single.id, 'walk');
    });

    test('turns broken JSON into CatalogLoadException', () async {
      final repository = AssetCatalogRepository(
        bundle: _MapAssetBundle({
          AssetCatalogRepository.placesAsset: '[{"id": ',
          AssetCatalogRepository.questsAsset: '[]',
        }),
      );

      expect(repository.loadCatalog(), throwsA(isA<CatalogLoadException>()));
    });

    test('turns a missing file into CatalogLoadException', () async {
      final repository = AssetCatalogRepository(bundle: _MapAssetBundle({}));

      expect(repository.loadCatalog(), throwsA(isA<CatalogLoadException>()));
    });
  });

  group('validation helpers', () {
    test('parsePlaces rejects duplicate ids', () {
      final source = jsonEncode([placeJson(), placeJson()]);

      expect(
        () => AssetCatalogRepository.parsePlaces(source),
        throwsFormatException,
      );
    });

    test('parsePlaces rejects JSON that is not a list', () {
      expect(
        () => AssetCatalogRepository.parsePlaces('{"id": "x"}'),
        throwsFormatException,
      );
    });

    test('validateQuestPlaces rejects a step with an unknown place', () {
      final quests = AssetCatalogRepository.parseQuests(
        jsonEncode([
          questJson(placeIds: ['cascade', 'nowhere']),
        ]),
      );

      expect(
        () => AssetCatalogRepository.validateQuestPlaces(testPlaces, quests),
        throwsFormatException,
      );
    });
  });

  group('real data files', () {
    final placesSource = File('assets/data/places.json').readAsStringSync();
    final questsSource = File('assets/data/quests.json').readAsStringSync();
    final places = AssetCatalogRepository.parsePlaces(placesSource);
    final quests = AssetCatalogRepository.parseQuests(questsSource);

    test('are valid and consistent', () {
      expect(places, hasLength(17));
      expect(quests, hasLength(5));
      expect(
        () => AssetCatalogRepository.validateQuestPlaces(places, quests),
        returnsNormally,
      );
    });

    test('every place has a bundled photo with an author and license', () {
      for (final place in places) {
        final photo = place.coverPhoto;
        expect(photo, isNotNull, reason: place.id);
        expect(File(photo!.asset).existsSync(), isTrue, reason: photo.asset);
        expect(photo.author, isNotEmpty, reason: place.id);
        expect(photo.license, startsWith('CC BY'), reason: place.id);
        expect(photo.sourceUrl, startsWith('https://'), reason: place.id);
      }
    });
  });
}
