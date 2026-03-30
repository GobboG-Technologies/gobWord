import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/game_controller.dart';
import '../Widgets/animated_shake.dart';
import '../Widgets/letter_wheels.dart';
import '../Widgets/word_grid.dart';
import 'difficulty_selection_page.dart';


class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<GameController>();

    return Scaffold(
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // ===== HEADER =====
              SizedBox(
                height: 60,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        icon: const Icon(Icons.home, color: Colors.white),
                        onPressed: () {
                          Get.to(() => const DifficultySelectPage());
                        },
                      ),
                    ),

                    const Text(
                      'WORD CONNECT',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 2,
                      ),
                    ),

                    Align(
                      alignment: Alignment.centerRight,
                      child: Obx(() => Text(
                        'LEVEL ${controller.level.id}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      )),
                    ),
                  ],
                ),
              ),

              // ===== GAME AREA =====
              Obx(() {
                // 🔥 SHOW REPLAY DIALOG IF NEEDED
                if (controller.isReplayMode.value) {
                  Future.microtask(() {
                    _showReplayDialog(controller);
                  });
                }

                return AnimatedScale(
                  scale:
                  controller.levelCompleted.value ? 1.15 : 1.0,
                  duration: const Duration(milliseconds: 400),
                  child: AnimatedOpacity(
                    opacity:
                    controller.levelCompleted.value ? 0.0 : 1.0,
                    duration: const Duration(milliseconds: 400),
                    child: SizedBox(
                      height: 600,
                      child: Column(
                        children: [

                          // ===== WORD GRID =====
                          Expanded(
                            flex: 2,
                            child: Center(
                              child: WordGrid(),
                            ),
                          ),

                          // ===== LETTER WHEEL (DISABLED IN REPLAY MODE) =====
                          Expanded(
                            flex: 3,
                            child: Center(
                              child: IgnorePointer(
                                ignoring:
                                controller.isReplayMode.value,
                                child: Opacity(
                                  opacity: controller
                                      .isReplayMode.value
                                      ? 0.4
                                      : 1.0,
                                  child: AnimatedShake(
                                    shake: controller
                                        .shakeWheel.value,
                                    child: const LetterWheel(),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  // ===== REPLAY DIALOG =====
  void _showReplayDialog(GameController controller) {
    if (Get.isDialogOpen ?? false) return;

    Get.dialog(
      AlertDialog(
        backgroundColor: Colors.blueGrey.shade900,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          "Level Already Completed 🎉",
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          "You already completed this level.\n\n"
              "Do you want to continue or replay?",
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
              controller.redoLevel();
            },
            child: const Text(
              "Replay",
              style: TextStyle(color: Colors.orange),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              controller.nextLevel();
            },
            child: const Text("Continue"),
          ),
        ],
      ),
    );
  }
}
// class GamePage extends StatelessWidget {
//   const GamePage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     //final controller = Get.put(GameController());
//     final controller = Get.find<GameController>();
//     return Scaffold(
//       // appBar: AppBar(
//       //   leading: IconButton(
//       //     icon: const Icon(Icons.arrow_back, color: Colors.white),
//       //     onPressed: () => Get.back(),
//       //   ),
//       // ),
//       // appBar: AppBar(
//       //   backgroundColor: Colors.transparent,
//       //   elevation: 0,
//       //   leading: IconButton(
//       //     icon: const Icon(Icons.home, color: Colors.white),
//       //     onPressed: () {
//       //       Get.to(() => const DifficultySelectPage());
//       //     },
//       //   ),
//       // ),
//       body: Center(
//         child: Container(
//           //width: 900,
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             children: [
//               const SizedBox(height: 20),
//               SizedBox(
//                 height: 60,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                  // alignment: Alignment.center,
//                   children: [
//
//                     Align(
//                       alignment: Alignment.topRight,
//                       child: IconButton(
//                         icon: const Icon(Icons.home, color: Colors.white),
//                         onPressed: () {
//                           Get.to(() => const DifficultySelectPage());
//                         },
//                       ),
//                     ),
//                      Text(
//                       'WORD CONNECT',
//                       style: TextStyle(
//                         fontSize: 32,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                         letterSpacing: 2,
//                       ),
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Obx(() => Text(
//                           'LEVEL ${controller.level.id}',
//                           style: const TextStyle(
//                               color: Colors.white70,
//                               fontSize: 18,
//                               letterSpacing: 1.5,
//                               fontWeight: FontWeight.bold
//                           ),
//                         )),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//
//
//               Obx(() {
//
//                 final level = controller.level;
//
//                 return AnimatedScale(
//                   scale: controller.levelCompleted.value ? 1.15 : 1.0,
//                   duration: const Duration(milliseconds: 400),
//                   child: AnimatedOpacity(
//                     opacity: controller.levelCompleted.value ? 0.0 : 1.0,
//                     duration: const Duration(milliseconds: 400),
//                     child: SizedBox(
//                       height: 600, // keeps web stable
//                       child: Column(
//                         children: [
//                           // Row(
//                           //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           //   children: [
//                           //     Obx(() => Text(
//                           //       'LEVEL ${controller.level.id}',
//                           //       style: const TextStyle(
//                           //         color: Colors.white70,
//                           //         fontSize: 18,
//                           //         letterSpacing: 1.5,
//                           //       ),
//                           //     )),
//                           //     // Obx(() => Text(
//                           //     //   'HINTS: ${controller.remainingHints.value}',
//                           //     //   style: const TextStyle(
//                           //     //     color: Colors.orange,
//                           //     //     fontSize: 16,
//                           //     //     fontWeight: FontWeight.bold,
//                           //     //   ),
//                           //     // )),
//                           //   ],
//                           // ),
//
//                           // ===== TOP (WORDS) =====
//                           Expanded(
//                             flex: 2,
//                             child: Center(
//                               child: WordGrid(),
//                             ),
//                           ),
//
//                           // ===== MIDDLE (WHEEL) =====
//                           Expanded(
//                             flex: 3,
//                             child: Center(
//                               child: AnimatedShake(
//                                 shake: controller.shakeWheel.value,
//                                 child: LetterWheel(),
//                               )
//                               //LetterWheel(),
//                             ),
//                           ),
//
//                           // ===== BOTTOM (BUTTON) =====
//                           // Expanded(
//                           //   flex: 1,
//                           //   child: Center(
//                           //     child: ElevatedButton(
//                           //       onPressed: () => controller.showHint(),
//                           //       style: ElevatedButton.styleFrom(
//                           //         backgroundColor: Colors.orange,
//                           //         padding: const EdgeInsets.symmetric(
//                           //           horizontal: 32,
//                           //           vertical: 14,
//                           //         ),
//                           //         shape: RoundedRectangleBorder(
//                           //           borderRadius: BorderRadius.circular(30),
//                           //         ),
//                           //       ),
//                           //       child: const Text(
//                           //         'HINT',
//                           //         style: TextStyle(
//                           //           color: Colors.white,
//                           //           fontSize: 16,
//                           //           letterSpacing: 1.5,
//                           //           fontWeight: FontWeight.bold,
//                           //         ),
//                           //       ),
//                           //     ),
//                           //   ),
//                           // ),
//
//
//                         ],
//                       ),
//                     ),
//
//                     // child: Column(
//                     //   children: [
//                     //     WordGrid(),
//                     //     //const Spacer(),
//                     //     const SizedBox(height: 40),
//                     //     LetterWheel(),
//                     //     const SizedBox(height: 40),
//                     //     ElevatedButton(
//                     //       onPressed: () => controller.showHint(),
//                     //       style: ElevatedButton.styleFrom(
//                     //         backgroundColor: Colors.orange,
//                     //         shape: RoundedRectangleBorder(
//                     //           borderRadius: BorderRadius.circular(20),
//                     //         ),
//                     //       ),
//                     //       child: const Text(
//                     //         'HINT',
//                     //         style: TextStyle(
//                     //           color: Colors.white,
//                     //           fontSize: 16,
//                     //           letterSpacing: 1.2,
//                     //         ),
//                     //       ),
//                     //     ),
//                     //
//                     //   ],
//                     // ),
//                   ),
//                 );
//               }),
//
//
//               // Obx(() {
//               //   final controller = Get.find<GameController>();
//               //   return Text(
//               //     'LEVEL ${controller.currentLevelIndex.value + 1}',
//               //     style: const TextStyle(
//               //       color: Colors.white70,
//               //       fontSize: 18,
//               //       letterSpacing: 1.5,
//               //     ),
//               //   );
//               // }),
//               //
//               // const SizedBox(height: 40),
//               // WordGrid(),
//               // const Spacer(),
//               // LetterWheel(),
//               // const SizedBox(height: 30),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
