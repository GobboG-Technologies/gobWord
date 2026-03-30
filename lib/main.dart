import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'Controller/game_controller.dart';
import 'Theme/app_theme.dart';
import 'View/difficulty_selection_page.dart';
import 'View/game_page.dart';
import 'View/level_select_page.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  Get.put(GameController(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(GameController()); // ✅ global

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Word Connect',
      theme: AppTheme.darkTheme,
      home: const DifficultySelectPage(), // 🔥
    );
  }
}
