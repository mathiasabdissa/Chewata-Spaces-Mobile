// lib/dashboard/controller/theme_controller.dart
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  static ThemeController get to => Get.find<ThemeController>();

  final _box = GetStorage();
  final _key = 'themeMode';

  // Use RxString to store theme mode: 'system', 'light', or 'dark'
  Rx<ThemeMode> themeMode = ThemeMode.system.obs;

  @override
  void onInit() {
    super.onInit();
    // Load saved theme preference
    _loadThemeFromBox();
  }

  void _loadThemeFromBox() {
    String? savedTheme = _box.read(_key);

    if (savedTheme == null) {
      // First time - use system theme
      themeMode.value = ThemeMode.system;
    } else {
      // Load saved preference
      switch (savedTheme) {
        case 'light':
          themeMode.value = ThemeMode.light;
          break;
        case 'dark':
          themeMode.value = ThemeMode.dark;
          break;
        default:
          themeMode.value = ThemeMode.system;
      }
    }
  }

  void _saveThemeToBox(String theme) => _box.write(_key, theme);

  void toggleTheme() {
    // Cycle through: system -> light -> dark -> system
    if (themeMode.value == ThemeMode.system) {
      setThemeMode(ThemeMode.light);
    } else if (themeMode.value == ThemeMode.light) {
      setThemeMode(ThemeMode.dark);
    } else {
      setThemeMode(ThemeMode.system);
    }
  }

  void setThemeMode(ThemeMode mode) {
    themeMode.value = mode;
    String modeString = mode == ThemeMode.light ? 'light' :
    mode == ThemeMode.dark ? 'dark' : 'system';
    _saveThemeToBox(modeString);
    Get.changeThemeMode(mode);
  }

  // Helper to check if currently using dark theme
  bool get isDarkMode {
    if (themeMode.value == ThemeMode.system) {
      var brightness = SchedulerBinding.instance.platformDispatcher.platformBrightness;
      return brightness == Brightness.dark;
    }
    return themeMode.value == ThemeMode.dark;
  }
}