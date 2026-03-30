import 'dart:convert';
import 'package:flutter/services.dart';
import '../Model/level_models.dart';

class LevelLoader {
  static Future<List<LevelModel>> load(Difficulty difficulty) async {
    final name = difficulty.name;
    final jsonStr =
    await rootBundle.loadString('assets/levels/$name.json');

    final List data = json.decode(jsonStr);

    return data.map((e) => LevelModel(
      id: e['id'],
      letters: List<String>.from(e['letters']),
      words: List<String>.from(e['words']),
      maxHints: e['maxHints'],
      difficulty: difficulty,
    )).toList();
  }
}
