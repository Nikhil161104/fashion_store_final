import 'package:fashion_store/controllers/theme_controller.dart';
import 'package:fashion_store/controllers/auth_controller.dart';
import 'package:fashion_store/utils/app_themes.dart';
import 'package:fashion_store/view/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'controllers/likes_controller.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await GetStorage.init();
  Get.put(ThemeController());
  Get.put(AuthController(), permanent: true);
  Get.put(LikesController(), permanent: true);
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    return GetMaterialApp(
      title: 'Fashion Store',
      theme: AppThemes.light,
      themeMode: themeController.theme,
      defaultTransition: Transition.fade,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
