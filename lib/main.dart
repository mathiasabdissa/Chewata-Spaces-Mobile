import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:play_ora/utils/app_colors.dart';
import 'package:play_ora/spalsh_screen.dart';
import 'package:play_ora/utils/app_themes.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:play_ora/services/deep_link_service.dart';

import 'lib/dashboard/controller/theme_controller.dart';

void main() async {
 
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final bool isFirstTime = prefs.getBool('isFirstTime') ?? true;
  await GetStorage.init();

  // Initialize ThemeController BEFORE runApp
  Get.put(ThemeController(), permanent: true);
  await Get.putAsync(() => DeepLinkService().init());
  runApp(MyApp(isFirstTime: isFirstTime));
}

class MyApp extends StatelessWidget {
  final bool isFirstTime;
  const MyApp({super.key, required this.isFirstTime});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return Obx(() => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: themeController.themeMode.value,  // ✅ Added .value
          home: SplashScreen(isFirstTime: isFirstTime),
        ));
      },
    );
  }
}