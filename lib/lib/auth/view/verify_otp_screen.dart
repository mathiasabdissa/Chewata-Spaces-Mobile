import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/auth/controller/auth_controller.dart';
import 'package:play_ora/lib/auth/view/reset_password_screen.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';
import '../../dashboard/views/bottom_nav.dart';

class VerificationScreen extends StatefulWidget {
  final String email;
  final bool isFromSignup;

  const VerificationScreen({
    super.key,
    required this.email,
    required this.isFromSignup,
  });

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {


final AuthController _authController = Get.find();
  @override
  void dispose() {
   
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.bgColor,
      appBar: AppBar(
        backgroundColor: colors.bgColor,
        surfaceTintColor: colors.bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: colors.iconPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              'Verification',
              style: AppTextStyle.bold20(context).copyWith(fontSize: 32.sp),
            ),
            SizedBox(height: 12.h),

            // Subtitle
            RichText(
              text: TextSpan(
                text: 'Please enter the 6 digit code sent to ',
                style: AppTextStyle.regular14(
                  context,
                ).copyWith(color: colors.textSecondary, height: 1.5),
                children: [
                  TextSpan(
                    text: widget.email,
                    style: AppTextStyle.medium14(
                      context,
                    ).copyWith(color: AppColors.primary),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40.h),

            // OTP Input Fields
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (index) {
                return Container(
                  width: 50.w,
                  height: 60.h,
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: TextField(
                    controller: _authController.otpControllers[index],
                    focusNode: _authController.focusNodes[index],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 1,
                    style: AppTextStyle.bold20(context),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      counterText: '',
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty && index < 5) {
                    _authController.    focusNodes[index + 1].requestFocus();
                      } else if (value.isEmpty && index > 0) {
                        _authController.focusNodes[index - 1].requestFocus();
                      }
                    },
                  ),
                );
              }),
            ),
            SizedBox(height: 24.h),

            // Resend Code
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Didn't get code? ",
                    style: AppTextStyle.regular14(
                      context,
                    ).copyWith(color: colors.textSecondary),
                  ),
                  GestureDetector(
                    onTap: () {
                    _authController.resendOTP();
                    },
                    child: Text(
                      'Resend code',
                      style: AppTextStyle.medium14(
                        context,
                      ).copyWith(color: AppColors.primary),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),

            // Verify Button
            GestureDetector(
              onTap: () {
                _authController.verifyOTP(widget.isFromSignup);
                    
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
                    'Verify',
                    style: AppTextStyle.bold16(
                      context,
                    ).copyWith(color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
