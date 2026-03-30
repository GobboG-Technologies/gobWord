

import '../Model/level_models.dart';

final List<LevelModel> gameLevels = [
  LevelModel(
    id: 1,
    letters: ['C', 'A', 'T', 'D', 'O', 'G'],
    words: ['CAT', 'DOG'],
    maxHints: 2,
      difficulty: Difficulty.easy,
  ),

  LevelModel(
    id: 2,
    letters: ['B', 'I', 'R', 'D'],
    words: ['BIRD'],
    maxHints: 1,
    difficulty: Difficulty.easy,
  ),

  LevelModel(
    id: 3,
    letters: ['F', 'I', 'S', 'H'],
    words: ['FISH'],
    maxHints: 1,
    difficulty: Difficulty.easy,
  ),

  LevelModel(
    id: 4,
    letters: ['H', 'O', 'U', 'S', 'E'],
    words: ['HOUSE'],
    maxHints: 2,
    difficulty: Difficulty.medium,
  ),

  LevelModel(
    id: 5,
    letters: ['P', 'L', 'A', 'N', 'E', 'T'],
    words: ['PLANET', 'PLANE'],
    maxHints: 2,
    difficulty: Difficulty.medium,
  ),

  LevelModel(
    id: 6,
    letters: ['F', 'L', 'U', 'T', 'T', 'E', 'R'],
    words: ['FLUTTER'],
    maxHints: 1,
    difficulty: Difficulty.hard,
  ),
  LevelModel(
    id: 7,
    letters: ['A', 'N', 'A', 'L', 'Y', 'T', 'I', 'C', 'S'],
    words: ['ANALYTICS'],
    maxHints: 1,
    difficulty: Difficulty.veryHard,
  ),
];
