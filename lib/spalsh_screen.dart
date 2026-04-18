import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/dashboard/views/bottom_nav.dart';
import 'package:play_ora/utils/app_colors.dart';
import 'package:play_ora/utils/app_constants.dart';
import 'package:play_ora/utils/app_theme_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import 'lib/dashboard/views/walk_thorugh.dart';
class SplashScreen extends StatefulWidget {
  final bool isFirstTime;

  const SplashScreen({super.key, required this.isFirstTime});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // Initialize the animation controller for the loader
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true);

    // Define animations for the three dots

    // Navigate after a delay
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    // Wait for at least 3 seconds to show the splash screen
    await Future.delayed(const Duration(seconds: 3));
      final prefs = await SharedPreferences.getInstance();
       String? token = await prefs.getString(AppConstants.accessToken);
    // Navigate based on isFirstTime
    if (token == null || token.isEmpty) {
      // Update SharedPreferences to mark that the user has seen the onboarding

   
      Get.off(() => OnboardingScreen());
    } else {


       Get.off(() => const BottomNavScreen());
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color:  colors.bgColor,
        ),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.spaceBetween, // Space between top & bottom
          children: [
            Expanded(
              child: Center(
                child: Container(
                  // padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.white.withOpacity(0.2),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: 
                  // Icon(Icons.sports_football, color: colors.primary, size: 150.w,)
                  Image.asset(
                    'assets/images/app_splash.png', // Placeholder path
                    width: 200.w, // Adjust size as needed
                    height: 200.h,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.only(bottom: 6.h),
                child: SpinKitThreeBounce(
                  color: colors.splashLoader, // Loader color
                  size: 22.0, // Adjust size of bouncing dots
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
