import 'dart:convert';
import 'dart:io';

void main() {
  generate(
    output: 'easy.json',
    minLen: 3,
    maxLen: 4,
    minSubWords: 1,
    maxHints: 3,
    difficulty: 'easy',
  );

  generate(
    output: 'medium.json',
    minLen: 5,
    maxLen: 6,
    minSubWords: 2,
    maxHints: 2,
    difficulty: 'medium',
  );

  generate(
    output: 'hard.json',
    minLen: 6,
    maxLen: 7,
    minSubWords: 3,
    maxHints: 1,
    difficulty: 'hard',
  );

  generate(
    output: 'veryhard.json',
    minLen: 7,
    maxLen: 8,
    minSubWords: 4,
    maxHints: 1,
    difficulty: 'veryHard',
  );
}


void generate({
  required String output,
  required int minLen,
  required int maxLen,
  required int minSubWords,
  required int maxHints,
  required String difficulty,
}) {
  final words = File('words.txt')
      .readAsLinesSync()
      .map((w) => w.trim().toUpperCase())
      .where((w) => w.length >= 3)
      .toList();

  int id = 1;
  final levels = [];

  for (var word in words) {
    if (word.length < minLen || word.length > maxLen) continue;

    final letters = word.split('');
    final subWords = words.where((w) =>
    w.length >= 3 &&
        w.length < word.length &&
        _canBuild(w, letters)).toList();

    if (subWords.length < minSubWords) continue;

    levels.add({
      "id": id++,
      "letters": letters,
      "words": [word, ...subWords.take(6)],
      "maxHints": maxHints,
      "difficulty": difficulty
    });
  }

  File(output).writeAsStringSync(
    const JsonEncoder.withIndent('  ').convert(levels),
  );

  print('✅ Generated ${levels.length} $difficulty levels');
}


bool _canBuild(String word, List<String> letters) {
  final tempLetters = List<String>.from(letters);

  for (final char in word.split('')) {
    if (!tempLetters.remove(char)) {
      return false;
    }
  }
  return true;
}
