import 'json_reader.dart';

/// How hard a quest is. Harder quests give more points.
enum QuestDifficulty {
  easy,
  medium,
  hard;

  /// Finds a difficulty by its id in `quests.json`.
  ///
  /// @param id difficulty identifier, e.g. `"medium"`
  /// @return the matching [QuestDifficulty]
  /// @throws FormatException when [id] is unknown
  static QuestDifficulty fromId(String id) {
    for (final difficulty in QuestDifficulty.values) {
      if (difficulty.name == id) return difficulty;
    }
    throw FormatException('Unknown quest difficulty: "$id"');
  }
}

/// One stop of a quest: a place and a multiple-choice question about it.
class QuestStep {
  /// Creates a quest step.
  ///
  /// @param placeId id of the place this question is about
  /// @param question text of the question
  /// @param options possible answers (at least two)
  /// @param correctIndex index of the right answer inside [options]
  /// @param hint short nudge shown after a wrong answer
  const QuestStep({
    required this.placeId,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.hint,
  });

  /// Builds a [QuestStep] from JSON and checks that it is answerable.
  ///
  /// @param json decoded JSON object
  /// @return parsed step
  /// @throws FormatException when fields are missing, there are fewer than
  ///   two options or [correctIndex] points outside of [options]
  factory QuestStep.fromJson(Map<String, dynamic> json) {
    final options = readStringList(json, 'options');
    final correctIndex = readInt(json, 'correctIndex');
    if (options.length < 2) {
      throw const FormatException('A quest step needs at least two options');
    }
    if (correctIndex < 0 || correctIndex >= options.length) {
      throw FormatException('correctIndex $correctIndex is out of range');
    }
    return QuestStep(
      placeId: readString(json, 'placeId'),
      question: readString(json, 'question'),
      options: options,
      correctIndex: correctIndex,
      hint: readString(json, 'hint'),
    );
  }

  final String placeId;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String hint;

  /// Checks whether the chosen option is the right answer.
  ///
  /// @param optionIndex index of the option the user tapped
  /// @return `true` if the answer is correct
  bool isCorrect(int optionIndex) => optionIndex == correctIndex;
}

/// A themed walk through several places with a question at each stop.
class Quest {
  /// Creates a quest. Normally quests are created by [Quest.fromJson].
  const Quest({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.points,
    required this.durationMinutes,
    required this.steps,
  });

  /// Builds a [Quest] from one object of `quests.json`.
  ///
  /// @param json decoded JSON object
  /// @return parsed quest
  /// @throws FormatException when a field is missing or the quest is empty
  factory Quest.fromJson(Map<String, dynamic> json) {
    final steps = readObjectList(json, 'steps').map(QuestStep.fromJson);
    if (steps.isEmpty) {
      throw const FormatException('A quest needs at least one step');
    }
    return Quest(
      id: readString(json, 'id'),
      title: readString(json, 'title'),
      description: readString(json, 'description'),
      difficulty: QuestDifficulty.fromId(readString(json, 'difficulty')),
      points: readInt(json, 'points'),
      durationMinutes: readInt(json, 'durationMinutes'),
      steps: List.unmodifiable(steps),
    );
  }

  final String id;
  final String title;
  final String description;
  final QuestDifficulty difficulty;

  /// Points the user receives after answering every step correctly.
  final int points;

  /// Estimated walking time for the whole route.
  final int durationMinutes;
  final List<QuestStep> steps;

  /// Checks whether the route of this quest passes through a place.
  ///
  /// @param placeId id of the place
  /// @return `true` if any step is about that place
  bool involvesPlace(String placeId) =>
      steps.any((step) => step.placeId == placeId);
}
