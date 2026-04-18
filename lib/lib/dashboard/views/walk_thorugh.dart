import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_text_style.dart';
import '../../auth/view/login_screen.dart';
import '../controller/walk_through_controller.dart';
import 'bottom_nav.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  final logic = Get.put(WalkthroughController());

  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isFirstTime', false);
    Get.offAll(()=> LoginScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // PageView for background and avatar images only
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              logic.currentPage.value = index;
            },
            children: [
              buildOnboardingPage(
                context,
                'assets/images/Onboarding-1-bg.png',
                'assets/images/img_1.png',
                0,
              ),
              buildOnboardingPage(
                context,
                'assets/images/Onboarding-2-bg.png',
                'assets/images/img_2.png',
                1,
              ),
              buildOnboardingPage(
                context,
                'assets/images/Onboarding-3-bg.png',
                'assets/images/img_3.png',
                2,
              ),
            ],
          ),

          // Fixed bottom sheet with text and buttons
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 24.h),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Title
                    Obx(() {
                      return AnimatedSwitcher(
                        duration: Duration(milliseconds: 300),
                        child: Text(
                          logic.currentPage.value == 0
                              ? 'One-step solution to book'
                              : logic.currentPage.value == 1
                              ? 'Track your activity'
                              : 'Get personalized recommendations',
                          key: ValueKey(logic.currentPage.value),
                          style: AppTextStyle.mediumWhite16.copyWith(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.black
                          ),
                          textAlign: TextAlign.center,
                        ),
                      );
                    }),

                    SizedBox(height: 12.h),

                    // Description
                    Obx(() {
                      return AnimatedSwitcher(
                        duration: Duration(milliseconds: 300),
                        child: Text(
                          logic.currentPage.value == 0
                              ? 'The process of tracking a mobile number is straightforward a person can enter the phone number.'
                              : logic.currentPage.value == 1
                              ? 'Monitor your progress and stay motivated with detailed activity tracking.'
                              : 'Discover personalized content based on your preferences and interests.',
                          key: ValueKey('desc_${logic.currentPage.value}'),
                          textAlign: TextAlign.center,
                          style: AppTextStyle.mediumWhite16.copyWith(
                            color: Colors.grey[600],
                            height: 1.5,
                          ),
                        ),
                      );
                    }),

                    SizedBox(height: 20.h),

                    // Page indicators and buttons row
                    Obx(() {
                      bool isLastPage = logic.currentPage.value == 2;
                      return Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Skip button (hidden on last page)
                              if (!isLastPage)
                                TextButton(
                                  onPressed: () {
                                    completeOnboarding();
                                  },
                                  style: TextButton.styleFrom(
                                    backgroundColor: AppColors.lightGrey2,
                                    foregroundColor: Colors.black,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 24.w,
                                      vertical: 12.h,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                  ),
                                  child: Text(
                                    'Skip',
                                    style: AppTextStyle.medium16(context).copyWith(color: Colors.black),
                                  ),
                                )
                              else
                                SizedBox(width: 60.w),
                              // Page indicators
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(3, (index) => buildDot(index)),
                              ),

                              // Next/Get Started button
                              ElevatedButton(
                                onPressed: () {
                                  if (isLastPage) {
                                    completeOnboarding();
                                  } else {
                                    _pageController.nextPage(
                                      duration: Duration(milliseconds: 500),
                                      curve: Curves.ease,
                                    );
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  foregroundColor: AppColors.white,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isLastPage ? 16.w : 24.w,
                                    vertical: 12.h,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  elevation: 0,
                                ),
                                child: Text(
                                  isLastPage ? 'Get Started' : 'Next',
                                  style: AppTextStyle.mediumWhite16.copyWith(
                                    color: AppColors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildOnboardingPage(
      BuildContext context,
      String backgroundImage,
      String avatarImage,
      int pageIndex,
      ) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Full screen background image
        Image.asset(
          backgroundImage,
          fit: BoxFit.cover,
        ),

        // Avatar/Character image positioned at top-center
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: 200.h, // Leave space for bottom sheet
          child: Center(
            child: Image.asset(
              avatarImage,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    );
  }

  Widget buildDot(int index) {
    return Obx(() {
      bool isActive = logic.currentPage.value == index;
      return AnimatedContainer(
        duration: Duration(milliseconds: 300),
        margin: EdgeInsets.symmetric(horizontal: 3.w),
        width: isActive ? 16.w : 8.w,
        height: 8.h,
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : Colors.grey[300],
          borderRadius: BorderRadius.circular(4.r),
        ),
      );
    });
  }
}