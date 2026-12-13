import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

import '../data/key_value_store.dart';
import '../models/quest.dart';

/// What happened after the user picked an answer.
enum AnswerResult {
  /// The answer was wrong; the user can try again.
  wrong,

  /// The answer was right; the quest still has unsolved steps.
  correct,

  /// The answer was right and it was the last unsolved step.
  questCompleted,
}

/// Tracks which quest steps the user has already answered correctly.
///
/// Progress is saved on the device. Points are counted only for fully
/// completed quests.
class QuestProgressController extends ChangeNotifier {
  /// Creates the controller and restores previously saved progress.
  ///
  /// @param store storage used to save the progress
  QuestProgressController(this._store) : _solved = _restore(_store);

  /// Storage key; the value is a JSON object `{questId: [stepIndex, ...]}`.
  static const storageKey = 'quest_progress_v1';

  final KeyValueStore _store;
  Map<String, Set<int>> _solved;

  /// Checks whether one step of a quest is already solved.
  ///
  /// @param questId id of the quest
  /// @param stepIndex 0-based index of the step
  /// @return `true` if the step was answered correctly before
  bool isStepSolved(String questId, int stepIndex) =>
      _solved[questId]?.contains(stepIndex) ?? false;

  /// Counts solved steps of a quest.
  ///
  /// @param quest the quest
  /// @return number of correctly answered steps
  int solvedCount(Quest quest) {
    final solved = _solved[quest.id] ?? const <int>{};
    return solved.where((index) => index < quest.steps.length).length;
  }

  /// Checks whether every step of a quest is solved.
  ///
  /// @param quest the quest
  /// @return `true` if the quest is completed
  bool isCompleted(Quest quest) => solvedCount(quest) == quest.steps.length;

  /// Sums the points of all completed quests.
  ///
  /// @param quests all quests of the catalog
  /// @return total points of the user
  int totalPoints(List<Quest> quests) =>
      quests.where(isCompleted).fold(0, (sum, quest) => sum + quest.points);

  /// Counts completed quests.
  ///
  /// @param quests all quests of the catalog
  /// @return number of completed quests
  int completedCount(List<Quest> quests) => quests.where(isCompleted).length;

  /// Checks an answer and, if it is right, marks the step as solved.
  ///
  /// @param quest the quest being played
  /// @param stepIndex 0-based index of the step
  /// @param optionIndex index of the option the user picked
  /// @return the [AnswerResult] for this answer
  /// @throws RangeError when [stepIndex] does not exist in the quest
  Future<AnswerResult> submitAnswer(
    Quest quest,
    int stepIndex,
    int optionIndex,
  ) async {
    RangeError.checkValidIndex(stepIndex, quest.steps, 'stepIndex');
    if (!quest.steps[stepIndex].isCorrect(optionIndex)) {
      return AnswerResult.wrong;
    }
    if (isStepSolved(quest.id, stepIndex)) return AnswerResult.correct;

    final questSteps = {...?_solved[quest.id], stepIndex};
    await _replaceWith({..._solved, quest.id: questSteps});
    return isCompleted(quest)
        ? AnswerResult.questCompleted
        : AnswerResult.correct;
  }

  /// Forgets all answers of one quest so it can be played again.
  ///
  /// @param questId id of the quest to reset
  Future<void> reset(String questId) async {
    if (!_solved.containsKey(questId)) return;
    await _replaceWith(Map.of(_solved)..remove(questId));
  }

  /// Replaces the progress with a new map, notifies listeners and saves.
  ///
  /// @param newProgress the new progress map
  Future<void> _replaceWith(Map<String, Set<int>> newProgress) async {
    _solved = Map.unmodifiable(newProgress);
    notifyListeners();
    final json = {
      for (final entry in _solved.entries)
        entry.key: (entry.value.toList()..sort()),
    };
    try {
      await _store.writeString(storageKey, jsonEncode(json));
    } on StorageException catch (error, stackTrace) {
      developer.log(
        'Could not save quest progress',
        name: 'QuestProgressController',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// Reads progress saved during a previous session.
  ///
  /// Invalid entries are ignored instead of crashing the app.
  ///
  /// @param store storage to read from
  /// @return saved progress, or an empty map
  static Map<String, Set<int>> _restore(KeyValueStore store) {
    final raw = store.readString(storageKey);
    if (raw == null) return const {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return const {};
      return Map.unmodifiable({
        for (final entry in decoded.entries)
          if (entry.value is List)
            entry.key: Set<int>.unmodifiable(
              (entry.value as List).whereType<int>(),
            ),
      });
    } on FormatException catch (error) {
      developer.log(
        'Saved quest progress is corrupted, starting fresh',
        name: 'QuestProgressController',
        error: error,
      );
      return const {};
    }
  }
}
