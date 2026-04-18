// ============================================
// 1. CHANGE PASSWORD SCREEN
// ============================================
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/profile/controller/profile_controller.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
 ProfileController profileController = Get.find<ProfileController>();

  bool _obscureOldPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    profileController.currentPasswordController.clear();
    profileController.newPasswordController.clear();
    profileController.confirmPasswordController.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.bgColor,
      appBar: AppBar(
        backgroundColor: colors.bgColor,
        elevation: 0,
        surfaceTintColor: colors.bgColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: colors.iconPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Change Password', style: AppTextStyle.bold20(context)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 12.h),

            // Subtitle
            Text(
              'Your new password must be different from previous used passwords.',
              style: AppTextStyle.regular14(context).copyWith(
                color: colors.textSecondary,
                height: 1.5,
              ),
            ),
            SizedBox(height: 40.h),

            // Old Password TextField
            Text(
              'Current Password',
              style: AppTextStyle.medium14(context),
            ),
            SizedBox(height: 8.h),
            Container(
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: TextField(
                controller: profileController.currentPasswordController,
                obscureText: _obscureOldPassword,
                decoration: InputDecoration(
                  hintText: 'Enter current password',
                  hintStyle: AppTextStyle.regular16(context).copyWith(
                    color: colors.textSecondary,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16.w),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureOldPassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: colors.iconSecondary,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureOldPassword = !_obscureOldPassword;
                      });
                    },
                  ),
                ),
                style: AppTextStyle.regular16(context),
              ),
            ),
            SizedBox(height: 24.h),

            // New Password TextField
            Text(
              'New Password',
              style: AppTextStyle.medium14(context),
            ),
            SizedBox(height: 8.h),
            Container(
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: TextField(
                controller: profileController.newPasswordController,
                obscureText: _obscureNewPassword,
                decoration: InputDecoration(
                  hintText: 'Enter new password',
                  hintStyle: AppTextStyle.regular16(context).copyWith(
                    color: colors.textSecondary,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16.w),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureNewPassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: colors.iconSecondary,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureNewPassword = !_obscureNewPassword;
                      });
                    },
                  ),
                ),
                style: AppTextStyle.regular16(context),
              ),
            ),
            SizedBox(height: 24.h),

            // Confirm Password TextField
            Text(
              'Confirm Password',
              style: AppTextStyle.medium14(context),
            ),
            SizedBox(height: 8.h),
            Container(
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: TextField(
                controller: profileController.confirmPasswordController,
                obscureText: _obscureConfirmPassword,
                decoration: InputDecoration(
                  hintText: 'Re-enter new password',
                  hintStyle: AppTextStyle.regular16(context).copyWith(
                    color: colors.textSecondary,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16.w),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirmPassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: colors.iconSecondary,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureConfirmPassword = !_obscureConfirmPassword;
                      });
                    },
                  ),
                ),
                style: AppTextStyle.regular16(context),
              ),
            ),
            SizedBox(height: 16.h),

            // Password Requirements
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: AppColors.primary.withOpacity(0.2),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 16.sp,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        'Password Requirements:',
                        style: AppTextStyle.medium12(context).copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  _buildRequirement('At least 8 characters', colors),
                  _buildRequirement('Contains uppercase letter', colors),
                  _buildRequirement('Contains lowercase letter', colors),
                  _buildRequirement('Contains number', colors),
                ],
              ),
            ),
            SizedBox(height: 32.h),

            // Change Password Button
            GestureDetector(
              onTap: () {
                // Validate fields
            profileController.updatePassword();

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
                    'Change Password',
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
    );
  }

  Widget _buildRequirement(String text, AppThemeColors colors) {
    return Padding(
      padding: EdgeInsets.only(top: 4.h),
      child: Row(
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 14.sp,
            color: colors.textSecondary,
          ),
          SizedBox(width: 8.w),
          Text(
            text,
            style: AppTextStyle.regular12(context).copyWith(
              color: colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
