import 'package:cityquest/models/place.dart';
import 'package:cityquest/models/place_category.dart';
import 'package:cityquest/state/place_filter.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  List<String> ids(List<Place> places) => [for (final p in places) p.id];

  test('an empty filter keeps every place in order', () {
    const filter = PlaceFilter();

    expect(filter.isActive, isFalse);
    expect(ids(filter.apply(testPlaces)), ['cascade', 'opera', 'english_park']);
  });

  test('search ignores letter case and surrounding spaces', () {
    final filter = const PlaceFilter().withQuery('  ՕՊԵՐԱՅԻՆ ');

    expect(ids(filter.apply(testPlaces)), ['opera']);
  });

  test('search looks into the address too', () {
    final filter = const PlaceFilter().withQuery('Սարյան');

    expect(ids(filter.apply(testPlaces)), ['english_park']);
  });

  test('the ligature և matches the spelling եվ', () {
    expect(PlaceFilter.normalize('Երևան'), PlaceFilter.normalize('Երեվան'));
  });

  test('category and text are combined', () {
    final filter = const PlaceFilter()
        .withCategory(PlaceCategory.parks)
        .withQuery('փողոց');

    expect(filter.isActive, isTrue);
    expect(ids(filter.apply(testPlaces)), ['english_park']);
  });

  test('withCategory(null) brings back all categories', () {
    final filter = const PlaceFilter()
        .withCategory(PlaceCategory.parks)
        .withCategory(null);

    expect(filter.apply(testPlaces), hasLength(3));
  });
}
