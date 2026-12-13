import 'package:cityquest/data/key_value_store.dart';
import 'package:cityquest/models/place_category.dart';
import 'package:cityquest/state/catalog_controller.dart';
import 'package:cityquest/state/explorer_level.dart';
import 'package:cityquest/state/favorites_controller.dart';
import 'package:cityquest/state/quest_progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  group('FavoritesController', () {
    test('toggle adds and removes a place, newest first', () async {
      final favorites = FavoritesController(MemoryStore());

      expect(await favorites.toggle('cascade'), isTrue);
      expect(await favorites.toggle('opera'), isTrue);
      expect(favorites.ids, ['opera', 'cascade']);

      expect(await favorites.toggle('opera'), isFalse);
      expect(favorites.ids, ['cascade']);
    });

    test('favorites survive an app restart', () async {
      final store = MemoryStore();
      await FavoritesController(store).toggle('opera');

      final restarted = FavoritesController(store);

      expect(restarted.isFavorite('opera'), isTrue);
    });

    test('undo puts a place back at its old position', () async {
      final favorites = FavoritesController(MemoryStore());
      await favorites.add('english_park');
      await favorites.add('opera');
      await favorites.add('cascade');

      await favorites.remove('opera');
      await favorites.add('opera', index: 1);

      expect(favorites.ids, ['cascade', 'opera', 'english_park']);
    });

    test('corrupted saved data is ignored instead of crashing', () {
      final store = MemoryStore({FavoritesController.storageKey: '{oops'});

      expect(FavoritesController(store).ids, isEmpty);
    });

    test('favoritePlaces skips ids that are not in the catalog', () async {
      final favorites = FavoritesController(MemoryStore());
      await favorites.add('deleted_place');
      await favorites.add('opera');

      final places = favorites.favoritePlaces(testPlaces);

      expect(places.map((p) => p.id), ['opera']);
    });
  });

  group('QuestProgressController', () {
    test('a wrong answer does not change progress', () async {
      final progress = QuestProgressController(MemoryStore());

      final result = await progress.submitAnswer(testQuest, 0, 0);

      expect(result, AnswerResult.wrong);
      expect(progress.solvedCount(testQuest), 0);
    });

    test('answering every step completes the quest and gives points', () async {
      final progress = QuestProgressController(MemoryStore());

      expect(
        await progress.submitAnswer(testQuest, 0, 1),
        AnswerResult.correct,
      );
      expect(progress.totalPoints([testQuest]), 0);
      expect(
        await progress.submitAnswer(testQuest, 1, 1),
        AnswerResult.questCompleted,
      );

      expect(progress.isCompleted(testQuest), isTrue);
      expect(progress.totalPoints([testQuest]), testQuest.points);
      expect(progress.completedCount([testQuest]), 1);
    });

    test('progress survives an app restart', () async {
      final store = MemoryStore();
      await QuestProgressController(store).submitAnswer(testQuest, 0, 1);

      final restarted = QuestProgressController(store);

      expect(restarted.isStepSolved(testQuest.id, 0), isTrue);
    });

    test('reset clears the answers of a quest', () async {
      final progress = QuestProgressController(MemoryStore());
      await progress.submitAnswer(testQuest, 0, 1);

      await progress.reset(testQuest.id);

      expect(progress.solvedCount(testQuest), 0);
    });

    test('a step index outside the quest throws RangeError', () {
      final progress = QuestProgressController(MemoryStore());

      expect(() => progress.submitAnswer(testQuest, 9, 0), throwsRangeError);
    });
  });

  group('CatalogController', () {
    test('becomes ready after a successful load', () async {
      final catalog = CatalogController(FakeCatalogRepository());

      await catalog.load();

      expect(catalog.status, LoadStatus.ready);
      expect(catalog.placeById('opera')?.name, 'Օպերային թատրոն');
      expect(catalog.placeById('missing'), isNull);
      expect(catalog.placesIn(PlaceCategory.parks), hasLength(1));
      expect(catalog.questsForPlace('cascade').single.id, 'walk');
      expect(catalog.maxPoints, 30);
    });

    test('reports failure and recovers on retry', () async {
      final repository = FakeCatalogRepository(failuresBeforeSuccess: 1);
      final catalog = CatalogController(repository);

      await catalog.load();
      expect(catalog.status, LoadStatus.failed);

      await catalog.load();
      expect(catalog.status, LoadStatus.ready);
      expect(repository.calls, 2);
    });

    test('place of the day is stable within a day and changes daily', () async {
      final catalog = CatalogController(FakeCatalogRepository());
      await catalog.load();

      final morning = catalog.placeOfTheDay(DateTime(2026, 5, 1, 8));
      final evening = catalog.placeOfTheDay(DateTime(2026, 5, 1, 22));
      final nextDay = catalog.placeOfTheDay(DateTime(2026, 5, 2, 8));

      expect(morning, evening);
      expect(nextDay, isNot(morning));
    });
  });

  group('ExplorerLevels', () {
    test('picks the level by points', () {
      expect(ExplorerLevels.current(0), ExplorerLevels.all.first);
      expect(ExplorerLevels.current(70), ExplorerLevels.all[1]);
      expect(ExplorerLevels.next(70), ExplorerLevels.all[2]);
    });

    test('progress is between 0 and 1 and full at the top level', () {
      expect(ExplorerLevels.progressToNext(0), 0);
      expect(ExplorerLevels.progressToNext(30), closeTo(0.5, 0.001));
      expect(ExplorerLevels.next(500), isNull);
      expect(ExplorerLevels.progressToNext(500), 1);
    });
  });
}
