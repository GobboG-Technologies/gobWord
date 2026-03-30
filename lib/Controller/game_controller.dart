


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Model/level_models.dart';
import '../Model/level_progress.dart';
import '../View/difficulty_selection_page.dart';
import '../Widgets/Sound_manager.dart';
import '../data/level_loader.dart';
import '../data/levels.dart';

class GameController extends GetxController {

  Rx<Difficulty?> selectedDifficulty = Rx<Difficulty?>(null);
  RxInt currentLevelIndex = 0.obs;
  RxInt unlockedLevel = 0.obs;
  RxBool shakeWheel = false.obs;
  RxBool wrongSelection = false.obs;


  RxBool isReplayMode = false.obs;
  final Map<String, LevelProgress> progressMap = {};
  String _levelKey(LevelModel level) =>
      '${level.difficulty.name}_${level.id}';

  RxList<LevelModel> loadedLevels = <LevelModel>[].obs;



  Future<void> loadDifficulty(Difficulty difficulty) async {
    selectedDifficulty.value = difficulty;
   // currentLevelIndex.value = 0;
   // unlockedLevel.value = 0;

    loadedLevels.value = await LevelLoader.load(difficulty);
    await loadSavedProgress(difficulty);
    loadLevel();
  }


  // LevelModel get level => gameLevels[currentLevelIndex.value];

  // List<LevelModel> get filteredLevels {
  //   if (selectedDifficulty.value == null) return [];
  //   return gameLevels
  //       .where((l) => l.difficulty == selectedDifficulty.value)
  //       .toList();
  // }

  List<LevelModel> get filteredLevels => loadedLevels;

  LevelModel get level {
    final levels = filteredLevels;

    if (levels.isEmpty) {
      throw Exception('No levels for selected difficulty');
    }

    if (currentLevelIndex.value >= levels.length) {
      currentLevelIndex.value = 0; // reset safely
    }

    return levels[currentLevelIndex.value];
  }


  // LevelModel get level => filteredLevels[currentLevelIndex.value];

  RxList<int> selectedIndexes = <int>[].obs;
  RxString currentWord = ''.obs;
  RxList<String> foundWords = <String>[].obs;

  RxInt remainingHints = 0.obs;
  RxBool levelCompleted = false.obs;

  @override
  void onInit() {
   // loadLevel();
    super.onInit();
    restoreLastSession();
  }



  void redoLevel() {
    foundWords.clear();
    isReplayMode.value = false;
    selectedIndexes.clear();
    currentWord.value = '';
    levelCompleted.value = false;
  }

  void loadLevel() {
    final current = level;
    final key = _levelKey(current);

    selectedIndexes.clear();
    currentWord.value = '';
    levelCompleted.value = false;
    remainingHints.value = current.maxHints;

    // 🔥 If level was already completed
    if (progressMap.containsKey(key) &&
        progressMap[key]!.completed) {

      // Show all words
      foundWords.assignAll(current.words);

      isReplayMode.value = true;   // disable wheel
    } else {
      foundWords.clear();
      isReplayMode.value = false;
    }
  }
  // void loadLevel() {
  //   final current = level;
  //   if (current == null) return;
  //
  //  // selectedIndexes.clear();
  //  // currentWord.value = '';
  //   foundWords.clear();
  //   levelCompleted.value = false;
  //   remainingHints.value = current.maxHints;
  // }

  Future<void> saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final diff = selectedDifficulty.value!.name;

    await prefs.setString('last_difficulty', diff);
    await prefs.setInt('${diff}_unlocked', unlockedLevel.value);
    await prefs.setInt('${diff}_current', currentLevelIndex.value);
  }


  Future<void> restoreLastSession() async {
    final prefs = await SharedPreferences.getInstance();
    final lastDiff = prefs.getString('last_difficulty');

    if (lastDiff == null) return;

    final difficulty = Difficulty.values.firstWhere(
          (d) => d.name == lastDiff,
      orElse: () => Difficulty.easy,
    );

    await loadDifficulty(difficulty);
  }


  Future<void> loadSavedProgress(Difficulty difficulty) async {
    final prefs = await SharedPreferences.getInstance();
    final diff = difficulty.name;

    unlockedLevel.value = prefs.getInt('${diff}_unlocked') ?? 0;
    currentLevelIndex.value = prefs.getInt('${diff}_current') ?? 0;
  }




  void startDrag() {
    selectedIndexes.clear();
    currentWord.value = '';
  }

  void selectLetter(int index) {
    if (!selectedIndexes.contains(index)) {
      selectedIndexes.add(index);
      currentWord.value += level.letters[index];
    }
  }

  void endDrag() {
    checkWord();
  }

  // void checkWord() {
  //   if (level.words.contains(currentWord.value) &&
  //       !foundWords.contains(currentWord.value)) {
  //
  //
  //     foundWords.add(currentWord.value);
  //
  //     if (foundWords.length == level.words.length) {
  //       levelCompleted.value = true;
  //       SoundManager.play('assets/sounds/correct.mp3');
  //       Future.delayed(const Duration(milliseconds: 600), nextLevel);
  //     }
  //   }
  //
  //   selectedIndexes.clear();
  //   currentWord.value = '';
  // }
  void checkWord() {
    final word = currentWord.value;

    // ✅ CORRECT word
    if (level.words.contains(word) && !foundWords.contains(word)) {
      foundWords.add(word);

      // 🔊 Correct sound
      SoundManager.play('assets/sounds/correct.mp3');

      // ⭐ Level completed?
      if (foundWords.length == level.words.length) {
        levelCompleted.value = true;

        Future.delayed(const Duration(milliseconds: 600), () {
          SoundManager.play('assets/sounds/win.mp3');
          nextLevel();
        });
      }
    }
    // ❌ WRONG word
    else if (word.isNotEmpty) {
      wrongSelection.value = true;
      SoundManager.play('assets/sounds/wrong.mp3');

      shakeWheel.value = true;

      Future.delayed(const Duration(milliseconds: 300), () {
        shakeWheel.value = false;
        wrongSelection.value = false;

        // 🔥 CLEAR AFTER RED FLASH
        selectedIndexes.clear();
        currentWord.value = '';
      });

      return; // ⛔ prevent immediate clearing
    }

// ✅ Correct word path clears immediately
    selectedIndexes.clear();
    currentWord.value = '';

    // else if (word.isNotEmpty) {
    //   wrongSelection.value = true;
    //   SoundManager.play('assets/sounds/wrong.mp3');
    //
    //   shakeWheel.value = true;
    //   Future.delayed(const Duration(milliseconds: 300), () {
    //     shakeWheel.value = false;
    //     wrongSelection.value = false;
    //   });
    // }

    // 🔄 Reset selection
    selectedIndexes.clear();
    currentWord.value = '';
  }

  //
  // void checkWord() {
  //   final word = currentWord.value;
  //
  //   if (level.words.contains(word) && !foundWords.contains(word)) {
  //
  //     // ✅ Word found
  //     foundWords.add(word);
  //
  //     // 🔊 Play sound for EVERY correct word
  //     SoundManager.play('assets/sounds/correct.mp3');
  //
  //     // ⭐ Check if level completed
  //     if (foundWords.length == level.words.length) {
  //       levelCompleted.value = true;
  //
  //       // 🎉 Slight delay feels premium
  //       Future.delayed(const Duration(milliseconds: 600), () {
  //         SoundManager.play('assets/sounds/win.mp3');
  //         nextLevel();
  //       });
  //     }
  //   }
  //
  //   // Reset selection
  //   selectedIndexes.clear();
  //   currentWord.value = '';
  // }


  void nextLevel() async {
    final totalLevels = filteredLevels.length;
    final current = level;

    int stars = remainingHints.value == current.maxHints ? 3 : 2;

    progressMap[_levelKey(current)] = LevelProgress(
      stars: stars,
      completed: true,
    );

    int targetIndex;

    // 🧠 If coming from replay mode
    if (isReplayMode.value) {
      // Go to next unplayed level
      targetIndex = unlockedLevel.value + 1;
    } else {
      // Normal progression
      targetIndex = currentLevelIndex.value + 1;

      // Update unlocked level only if progressing forward
      if (currentLevelIndex.value >= unlockedLevel.value) {
        unlockedLevel.value = currentLevelIndex.value;
      }
    }

    // 🚀 If next level exists
    if (targetIndex < totalLevels) {
      currentLevelIndex.value = targetIndex;
      isReplayMode.value = false;
      loadLevel();
      await saveProgress();
    } else {
      // 🎉 All levels completed
      SoundManager.play('assets/sounds/win.mp3');

      Get.snackbar(
        '🎉 Completed!',
        'All levels completed. Choose next difficulty.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.shade600,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );

      Future.delayed(const Duration(milliseconds: 600), () {
        Get.offAll(() => const DifficultySelectPage());
      });
    }
  }
  // void nextLevel() async {
  //   final totalLevels = filteredLevels.length;
  //   final current = level;
  //
  //   int stars = remainingHints.value == current.maxHints ? 3 : 2;
  //
  //   progressMap[_levelKey(current)] = LevelProgress(
  //     stars: stars,
  //     completed: true,
  //   );
  //
  //   // ✅ ONLY unlock if this level was the highest unlocked
  //   if (currentLevelIndex.value >= unlockedLevel.value) {
  //     unlockedLevel.value = currentLevelIndex.value + 1;
  //   }
  //
  //   // ✅ Move to next level if exists
  //   if (currentLevelIndex.value + 1 < totalLevels) {
  //     currentLevelIndex.value++;
  //     loadLevel();
  //     await saveProgress();
  //   } else {
  //     // 🎉 All levels completed
  //     SoundManager.play('assets/sounds/win.mp3');
  //
  //     Get.snackbar(
  //       '🎉 Completed!',
  //       'All levels completed. Choose next difficulty.',
  //       snackPosition: SnackPosition.TOP,
  //       backgroundColor: Colors.green.shade600,
  //       colorText: Colors.white,
  //       duration: const Duration(seconds: 2),
  //     );
  //
  //     Future.delayed(const Duration(milliseconds: 600), () {
  //       Get.offAll(() => const DifficultySelectPage());
  //     });
  //   }
  // }



  void selectDifficulty(Difficulty difficulty) async {
    selectedDifficulty.value = difficulty;
    await loadDifficulty(difficulty);
   // currentLevelIndex.value = 0;
    //unlockedLevel.value = 0;
  }

  void jumpToLevel(int index) {
    currentLevelIndex.value = index;
  }

  // void jumpToLevel(int index) {
  //   if (index <= unlockedLevel.value) {
  //     currentLevelIndex.value = index;
  //     loadLevel();
  //   }
  // }

  // ===== HINT SYSTEM =====
  void showHint() {
    if (remainingHints.value <= 0) return;

    final hiddenWords =
    level.words.where((w) => !foundWords.contains(w)).toList();

    if (hiddenWords.isNotEmpty) {
      foundWords.add(hiddenWords.first);
      remainingHints.value--;
    }

    if (foundWords.length == level.words.length) {
      levelCompleted.value = true;
      Future.delayed(const Duration(milliseconds: 600), nextLevel);
    }
  }
}

