import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';
import '../../dashboard/views/bottom_nav.dart';

class BookingSuccessScreen extends StatelessWidget {
  const BookingSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.bgColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            children: [
              // Top section with "Order placed" text
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  'Order placed',
                  style: AppTextStyle.bold20(context).copyWith(
                    fontSize: 32.sp,
                  ),
                ),
              ),

              // Center content
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Success Icon
                    Container(
                      width: 160.w,
                      height: 160.w,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 80.sp,
                        ),
                      ),
                    ),

                    SizedBox(height: 40.h),

                    // Success Title
                    Text(
                      'Booking Successfull',
                      style: AppTextStyle.bold20(context).copyWith(
                        fontSize: 24.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 16.h),

                    // Success Message
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Text(
                        'Congratulations, your booking for service has been successful comfortably at your home',
                        style: AppTextStyle.regular16(context).copyWith(
                          color: colors.textSecondary,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),

              // Bottom Button
              GestureDetector(
                onTap: () {
                  // Navigate back to home
                  Get.offAll(()=> BottomNavScreen()); // or Get.offAll(() => HomeScreen());
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Center(
                    child: Text(
                      'Back to home',
                      style: AppTextStyle.bold16(context).copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}