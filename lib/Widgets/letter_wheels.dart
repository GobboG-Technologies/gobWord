


import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../Controller/game_controller.dart';

class LetterWheel extends StatelessWidget {
  const LetterWheel({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<GameController>();

    const double radius = 120;
    const double size = 70;

    return Obx(() {
      final letters = controller.level.letters;

      return GestureDetector(
        behavior: HitTestBehavior.translucent,
        onPanStart: (_) => controller.startDrag(),
        onPanUpdate: (details) {
          final localPos = details.localPosition;

          for (int i = 0; i < letters.length; i++) {
            final angle =
                (2 * pi / letters.length) * i - pi / 2;

            final center = Offset(
              radius + radius * cos(angle),
              radius + radius * sin(angle),
            );

            if ((localPos - center).distance <= size / 2) {
              controller.selectLetter(i);
            }
          }
        },
        onPanEnd: (_) => controller.endDrag(),
        child: SizedBox(
          width: radius * 2,
          height: radius * 2,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              for (int i = 0; i < letters.length; i++)
                _buildLetter(
                  letters[i],
                  i,
                  letters.length,
                  radius,
                  size,
                  controller.selectedIndexes.contains(i),
                ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildLetter(
      String letter,
      int index,
      int total,
      double radius,
      double size,
      bool selected,
      ) {

    final controller = Get.find<GameController>();

    final angle = (2 * pi / total) * index - pi / 2;

    return Positioned(
      left: radius + radius * cos(angle) - size / 2,
      top: radius + radius * sin(angle) - size / 2,
      child: AnimatedScale(
        scale: selected ? 1.15 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Obx(() =>Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            // gradient: LinearGradient(
            //   colors: selected
            //       ? [Colors.orange, Colors.deepOrange]
            //       : [Color(0xFF6A11CB), Color(0xFF2575FC)],
            // ),
            gradient: LinearGradient(
              colors: controller.wrongSelection.value && selected
                  ? [Colors.redAccent, Colors.red]
                  : selected
                  ? [Colors.orange, Colors.deepOrange]
                  : const [Color(0xFF6A11CB), Color(0xFF2575FC)],
            ),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 8,
              ),
            ],
          ),
          child: Center(
            child: Text(
              letter,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        )),
      ),
    );
  }
}
