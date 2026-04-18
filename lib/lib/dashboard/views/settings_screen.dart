// lib/dashboard/views/settings_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:play_ora/utils/app_theme_colors.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../auth/view/login_screen.dart';
import '../../profile/view/change_password_screen.dart';
import '../controller/theme_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),

                // Header
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        padding: EdgeInsets.all(10.r),
                        decoration: BoxDecoration(
                          color: colors.surface,
                          borderRadius: BorderRadius.circular(12.r),
                          boxShadow: colors.cardShadow,
                        ),
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 20.sp,
                          color: colors.iconPrimary,
                        ),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Text('Settings', style: AppTextStyle.bold24(context)),
                  ],
                ),

                SizedBox(height: 30.h),

                // Appearance Section
                Text('Appearance', style: AppTextStyle.mediumSecondary16(context)),
                SizedBox(height: 16.h),

                // Dark Mode Toggle - ✅ FIXED
                Obx(() => _buildSettingsCard(
                  context: context,
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(12.r),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: themeController.isDarkMode
                                ? [
                              const Color(0xFF1a1a2e),
                              const Color(0xFF16213e),
                            ]
                                : [
                              const Color(0xFFFFB347),
                              const Color(0xFFFFCC33),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Icon(
                          themeController.isDarkMode
                              ? Icons.dark_mode_rounded
                              : Icons.light_mode_rounded,
                          size: 24.sp,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Dark Mode', style: AppTextStyle.medium16(context)),
                            SizedBox(height: 2.h),
                            Text(
                              themeController.themeMode.value == ThemeMode.system
                                  ? 'Following system theme'
                                  : themeController.isDarkMode
                                  ? 'Currently using dark theme'
                                  : 'Currently using light theme',
                              style: AppTextStyle.regularSecondary12(context),
                            ),
                          ],
                        ),
                      ),
                      Switch.adaptive(
                        value: themeController.isDarkMode,
                        onChanged: (value) {
                          // Toggle between light and dark (not system)
                          themeController.setThemeMode(
                            value ? ThemeMode.dark : ThemeMode.light,
                          );
                        },
                        activeColor: AppColors.primary,
                      ),
                    ],
                  ),
                )),

                SizedBox(height: 24.h),

                // Account Section
                Text('Account', style: AppTextStyle.mediumSecondary16(context)),
                SizedBox(height: 16.h),

                _buildNavigationItem(
                  context: context,
                  icon: Icons.lock_outline_rounded,
                  iconColor: const Color(0xFFFF5722),
                  title: 'Change Password',
                  subtitle: 'Update your password',
                  onTap: () {
                    Get.to(()=> ChangePasswordScreen());
                  },
                ),

                SizedBox(height: 12.h),

                // _buildNavigationItem(
                //   context: context,
                //   icon: Icons.delete_outline_rounded,
                //   iconColor: AppColors.error,
                //   title: 'Delete Account',
                //   subtitle: 'Permanently delete your account',
                //   onTap: () {
                //     showDeleteAccountDialog(context);
                //   },
                // ),

                SizedBox(height: 40.h),

                // App Version
                Center(
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(12.r),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child:
                        Image.asset('assets/images/app_splash.png',
                          width: 45.sp,
                          height: 45.sp,),
                  
                      ),
                      // SizedBox(height: 12.h),
                      // Text('PlayOra', style: AppTextStyle.bold18(context)),
                      SizedBox(height: 4.h),
                      Text('Version 1.0.0', style: AppTextStyle.regularSecondary14(context)),
                    ],
                  ),
                ),

                SizedBox(height: 40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsCard({
    required BuildContext context,
    required Widget child,
  }) {
    final colors = context.colors;
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: colors.cardShadow,
      ),
      child: child,
    );
  }

  Widget _buildNavigationItem({
    required BuildContext context,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final colors = context.colors;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: _buildSettingsCard(
          context: context,
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(icon, size: 24.sp, color: iconColor),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyle.medium16(context)),
                    SizedBox(height: 2.h),
                    Text(subtitle, style: AppTextStyle.regularSecondary12(context)),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 24.sp,
                color: colors.iconSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showDeleteAccountDialog(BuildContext context) {
    final colors = context.colors;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        contentPadding: EdgeInsets.zero,
        content: Container(
          width: 320.w,
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Warning Icon
              Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                  color: Colors.redAccent.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.warning_rounded,
                  color: Colors.redAccent,
                  size: 40.sp,
                ),
              ),
              SizedBox(height: 24.h),

              // Title
              Text(
                'Delete Account?',
                style: AppTextStyle.bold20(context),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),

              // Message
              Text(
                'Are you sure you want to permanently delete your account? This action cannot be undone.',
                style: AppTextStyle.regular14(context).copyWith(
                  color: colors.textSecondary,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),

              // Warning List
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.redAccent.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: Colors.redAccent.withOpacity(0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildWarningItem(context, 'All your bookings will be cancelled'),
                    SizedBox(height: 8.h),
                    _buildWarningItem(context, 'All your data will be permanently deleted'),
                    SizedBox(height: 8.h),
                    _buildWarningItem(context, 'You will lose access to your account'),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Buttons
              Column(
                children: [
                  // Delete Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        _showFinalDeleteConfirmation(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        'Yes, Delete Account',
                        style: AppTextStyle.bold16(context).copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),

                  // Cancel Button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        side: BorderSide(color: colors.divider),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Text(
                        'Cancel',
                        style: AppTextStyle.bold16(context),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWarningItem(BuildContext context, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.close_rounded,
          size: 16.sp,
          color: Colors.redAccent,
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            text,
            style: AppTextStyle.regular12(context).copyWith(
              color: Colors.redAccent,
            ),
          ),
        ),
      ],
    );
  }

  // Final confirmation with password
  void _showFinalDeleteConfirmation(BuildContext context) {
    final colors = context.colors;
    final TextEditingController passwordController = TextEditingController();
    bool obscurePassword = true;

    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            backgroundColor: colors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.r),
            ),
            contentPadding: EdgeInsets.zero,
            insetPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
            content: SingleChildScrollView(
              child: Container(
                width: 320.w,
                padding: EdgeInsets.all(24.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Lock Icon
                    Container(
                      width: 60.w,
                      height: 60.w,
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.lock_outline_rounded,
                        color: Colors.redAccent,
                        size: 30.sp,
                      ),
                    ),
                    SizedBox(height: 20.h),

                    // Title
                    Text(
                      'Confirm Deletion',
                      style: AppTextStyle.bold18(context),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 12.h),

                    // Message
                    Text(
                      'Please enter your password to confirm account deletion',
                      style: AppTextStyle.regular14(context).copyWith(
                        color: colors.textSecondary,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 20.h),

                    // Password Field
                    Container(
                      decoration: BoxDecoration(
                        color: colors.bgColor,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: TextField(
                        controller: passwordController,
                        obscureText: obscurePassword,
                        decoration: InputDecoration(
                          hintText: 'Enter password',
                          hintStyle: AppTextStyle.regular14(context).copyWith(
                            color: colors.textSecondary,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(16.w),
                          suffixIcon: IconButton(
                            icon: Icon(
                              obscurePassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: colors.iconSecondary,
                            ),
                            onPressed: () {
                              setState(() {
                                obscurePassword = !obscurePassword;
                              });
                            },
                          ),
                        ),
                        style: AppTextStyle.regular14(context),
                      ),
                    ),
                    SizedBox(height: 24.h),

                    // Buttons
                    Column(
                      children: [
                        // Confirm Delete Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              if (passwordController.text.isEmpty) {
                                Get.snackbar(
                                  'Error',
                                  'Please enter your password',
                                  backgroundColor: Colors.redAccent,
                                  colorText: Colors.white,
                                  snackPosition: SnackPosition.BOTTOM,
                                  margin: EdgeInsets.all(16.w),
                                  borderRadius: 12.r,
                                );
                                return;
                              }

                              // Close all dialogs
                              Navigator.of(context).pop();

                              // Show processing
                              Get.snackbar(
                                'Processing',
                                'Deleting your account...',
                                backgroundColor: Colors.orange,
                                colorText: Colors.white,
                                snackPosition: SnackPosition.BOTTOM,
                                margin: EdgeInsets.all(16.w),
                                borderRadius: 12.r,
                                duration: const Duration(seconds: 2),
                              );

                              // Navigate to login after delay
                              Future.delayed(const Duration(seconds: 2), () {
                                Get.offAll(() => LoginScreen());

                                Get.snackbar(
                                  'Account Deleted',
                                  'Your account has been permanently deleted',
                                  backgroundColor: Colors.redAccent,
                                  colorText: Colors.white,
                                  snackPosition: SnackPosition.BOTTOM,
                                  margin: EdgeInsets.all(16.w),
                                  borderRadius: 12.r,
                                );
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent,
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              'Confirm Delete',
                              style: AppTextStyle.bold16(context).copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 12.h),

                        // Cancel Button
                        SizedBox(
                          width: double.infinity,
                          child: TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                            ),
                            child: Text(
                              'Cancel',
                              style: AppTextStyle.bold16(context),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}