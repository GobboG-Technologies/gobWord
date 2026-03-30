

enum Difficulty { easy, medium, hard, veryHard }
class LevelModel {
  final int id;
  final List<String> letters;
  final List<String> words;
  final int maxHints;
  final Difficulty difficulty;

  LevelModel({
    required this.id,
    required this.letters,
    required this.words,
    required this.maxHints,
    required this.difficulty,
  });
}
