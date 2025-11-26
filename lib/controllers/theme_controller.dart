import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  final GetStorage _box = GetStorage();
  static const String _key = 'isLightMode';

  ThemeMode get theme => ThemeMode.light; // always light
  bool get isLightMode => true; // always true

  void saveTheme() {
    _box.write(_key, true); // store info if needed
    update();
  }

  void applyTheme() {
    Get.changeThemeMode(ThemeMode.light); // always light
    saveTheme();
  }
}
