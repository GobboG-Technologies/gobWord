// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../Controller/game_controller.dart';
//
//
// class WordGrid extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<GameController>();
//
//     return Obx(() {
//       return Wrap(
//         spacing: 12,
//         children: controller.level.words.map((word) {
//           final found = controller.foundWords.contains(word);
//           return Container(
//             padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
//             decoration: BoxDecoration(
//               color: found ? Colors.green : Colors.grey.shade800,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Text(
//               word,
//               style: const TextStyle(color: Colors.white, fontSize: 20),
//             ),
//           );
//         }).toList(),
//       );
//     });
//   }
// }

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../Controller/game_controller.dart';

class WordGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<GameController>();

    return Obx(() {
      final words = controller.level.words; // ✅ reactive

      return Wrap(
        spacing: 12,
        children: words.map((word) {
          final found = controller.foundWords.contains(word);

          return
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: found ? Colors.green : Colors.grey.shade800,
                borderRadius: BorderRadius.circular(12),
                boxShadow: found
                    ? [
                  BoxShadow(
                    color: Colors.greenAccent.withOpacity(0.6),
                    blurRadius: 12,
                  )
                ]
                    : [],
              ),
              child: AnimatedScale(
                scale: found ? 1.1 : 1.0,
                duration: const Duration(milliseconds: 200),
                child: Text(
                  word,
                  style: const TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            );

          //   AnimatedContainer(
          //   duration: const Duration(milliseconds: 300),
          //   padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          //   decoration: BoxDecoration(
          //     color: found ? Colors.green : Colors.grey.shade800,
          //     borderRadius: BorderRadius.circular(12),
          //   ),
          //   child: Text(
          //     word,
          //     style: const TextStyle(color: Colors.white, fontSize: 20),
          //   ),
          // );
        }).toList(),
      );
    });
  }
}

