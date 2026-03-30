import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/game_controller.dart';
import '../data/levels.dart';
import 'difficulty_selection_page.dart';
import 'game_page.dart';

class LevelSelectPage extends StatelessWidget {
  const LevelSelectPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<GameController>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.home, color: Colors.white),
          onPressed: () {
            Get.to(() => const DifficultySelectPage());
          },
        ),
      ),
      body: Center(
        child: Container(
          width: 900,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 30),
              const Text(
                'SELECT LEVEL',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 40),

              /// ✅ IMPORTANT FIX HERE
              Expanded(
                child: Obx(() {
                  final unlockedLevel = controller.unlockedLevel.value;
                  final currentLevel = controller.currentLevelIndex.value;

                  return GridView.builder(
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 5,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                    ),
                    //itemCount: gameLevels.length,
                    itemCount: controller.filteredLevels.length,
                    itemBuilder: (context, index) {
                      final unlocked = index <= unlockedLevel;
                      final current = index == currentLevel;

                      return GestureDetector(
                        onTap: unlocked
                            ? () {
                          controller.jumpToLevel(index);
                          controller.loadLevel();
                          Get.to(() => const GamePage());
                        }
                            : null,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: unlocked
                                ? LinearGradient(
                              colors: current
                                  ? [
                                Colors.orange,
                                Colors.deepOrange
                              ]
                                  : [
                                const Color(0xFF6A11CB),
                                const Color(0xFF2575FC),
                              ],
                            )
                                : LinearGradient(
                              colors: [
                                Colors.grey.shade700,
                                Colors.grey.shade800,
                              ],
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black54,
                                blurRadius: 8,
                              )
                            ],
                          ),
                          child: Center(
                            child: unlocked
                                ? Text(
                              '${index + 1}',
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            )
                                : const Icon(
                              Icons.lock,
                              color: Colors.white70,
                              size: 30,
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
