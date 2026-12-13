import 'package:cityquest/models/place.dart';
import 'package:cityquest/models/place_category.dart';
import 'package:cityquest/models/quest.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  group('Place.fromJson', () {
    test('reads every field of a valid place', () {
      final place = Place.fromJson(placeJson());

      expect(place.id, 'cascade');
      expect(place.category, PlaceCategory.monuments);
      expect(place.facts, hasLength(3));
      expect(place.latitude, closeTo(40.19, 0.0001));
      expect(place.coverPhoto?.author, 'Test Author');
    });

    test('splits the description into paragraphs', () {
      final place = Place.fromJson(placeJson());

      expect(place.paragraphs, [
        'Առաջին պարբերություն։',
        'Երկրորդ պարբերություն։',
      ]);
    });

    test('throws FormatException when a required field is missing', () {
      final json = placeJson()..remove('name');

      expect(() => Place.fromJson(json), throwsFormatException);
    });

    test('throws FormatException for an unknown category', () {
      final json = placeJson(category: 'restaurants');

      expect(() => Place.fromJson(json), throwsFormatException);
    });

    test('throws FormatException when a field has the wrong type', () {
      final json = placeJson()..['latitude'] = 'north';

      expect(() => Place.fromJson(json), throwsFormatException);
    });

    test('places with the same id are equal', () {
      expect(Place.fromJson(placeJson()), Place.fromJson(placeJson()));
    });
  });

  group('Quest.fromJson', () {
    test('reads steps and checks answers', () {
      final quest = Quest.fromJson(questJson());

      expect(quest.difficulty, QuestDifficulty.easy);
      expect(quest.steps, hasLength(2));
      expect(quest.steps.first.isCorrect(1), isTrue);
      expect(quest.steps.first.isCorrect(0), isFalse);
      expect(quest.involvesPlace('opera'), isTrue);
      expect(quest.involvesPlace('english_park'), isFalse);
    });

    test('throws when correctIndex points outside the options', () {
      final json = questJson();
      (json['steps'] as List).first['correctIndex'] = 5;

      expect(() => Quest.fromJson(json), throwsFormatException);
    });

    test('throws when a quest has no steps', () {
      final json = questJson()..['steps'] = <Object>[];

      expect(() => Quest.fromJson(json), throwsFormatException);
    });

    test('throws for an unknown difficulty', () {
      final json = questJson()..['difficulty'] = 'extreme';

      expect(() => Quest.fromJson(json), throwsFormatException);
    });
  });
}
