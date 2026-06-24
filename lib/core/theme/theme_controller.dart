import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../constants/app_constants.dart';

class ThemeController extends GetxController {
  ThemeController(this._storage);

  final GetStorage _storage;
  final Rx<ThemeMode> themeMode = ThemeMode.system.obs;

  @override
  void onInit() {
    super.onInit();
    _loadTheme();
  }

  void _loadTheme() {
    final saved = _storage.read<String>(AppConstants.themeKey);
    switch (saved) {
      case 'light':
        themeMode.value = ThemeMode.light;
      case 'dark':
        themeMode.value = ThemeMode.dark;
      default:
        themeMode.value = ThemeMode.system;
    }
  }

  void setLightMode() => _saveTheme(ThemeMode.light, 'light');

  void setDarkMode() => _saveTheme(ThemeMode.dark, 'dark');

  void setSystemMode() => _saveTheme(ThemeMode.system, 'system');

  void _saveTheme(ThemeMode mode, String key) {
    themeMode.value = mode;
    _storage.write(AppConstants.themeKey, key);
  }

  bool get isDarkMode {
    if (themeMode.value == ThemeMode.dark) return true;
    if (themeMode.value == ThemeMode.light) return false;
    return Get.isPlatformDarkMode;
  }
}
