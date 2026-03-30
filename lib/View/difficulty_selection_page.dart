import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../Controller/game_controller.dart';
import '../Model/level_models.dart';
import 'level_select_page.dart';

class DifficultySelectPage extends StatelessWidget {
  const DifficultySelectPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<GameController>();

    return Scaffold(
      body: Center(
        child: Container(
          width: 900,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const Text(
                'WORD CONNECT',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 60),

              Wrap(
                spacing: 30,
                runSpacing: 30,
                children: [
                  _difficultyCard(
                    title: 'EASY',
                    color: Colors.green,
                    // onTap: () {
                    //   controller.selectDifficulty(Difficulty.easy);
                    //   Get.to(() => const LevelSelectPage());
                    // },

                    onTap: () {
                      final controller = Get.find<GameController>();
                      controller.loadDifficulty(Difficulty.easy);
                      Get.to(() => const LevelSelectPage());
                    },
                  ),
                  _difficultyCard(
                    title: 'MEDIUM',
                    color: Colors.orange,
                    onTap: () {
                      controller.selectDifficulty(Difficulty.medium);
                      Get.to(() => const LevelSelectPage());
                    },
                  ),
                  _difficultyCard(
                    title: 'HARD',
                    color: Colors.red,
                    onTap: () {
                      controller.selectDifficulty(Difficulty.hard);
                      Get.to(() => const LevelSelectPage());
                    },
                  ),
                  _difficultyCard(
                    title: 'VERY HARD',
                    color: Colors.purple,
                    onTap: () {
                      controller.selectDifficulty(Difficulty.veryHard);
                      Get.to(() => const LevelSelectPage());
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _difficultyCard({
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 220,
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [color.withOpacity(0.8), color],
          ),
          boxShadow: const [
            BoxShadow(color: Colors.black45, blurRadius: 10),
          ],
        ),
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }
}
