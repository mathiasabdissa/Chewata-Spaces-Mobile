// lib/dashboard/views/profile_screen.dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/dashboard/views/settings_screen.dart';
import 'package:play_ora/lib/profile/controller/profile_controller.dart';
import 'package:play_ora/lib/profile/view/my_profile_screen.dart';
import 'package:play_ora/lib/profile/view/privacy_policy_screen.dart';
import 'package:play_ora/services/api_service.dart';
import 'package:play_ora/utils/app_theme_colors.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../auth/view/login_screen.dart';
import '../../profile/view/about_us_screen.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  ApiService _apiService = Get.put(ApiService());
  ProfileController profileController = Get.find<ProfileController>();
  @override
  Widget build(BuildContext context) {
    final colors = context.colors; // Using extension

    return Scaffold(
      backgroundColor: colors.bgColor,
      body: CustomScrollView(
        slivers: [
          // Custom App Bar with Profile Header
          SliverAppBar(
            expandedHeight: 250.h,
            pinned: true,
            elevation: 0,
            backgroundColor: colors.bgColor,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: _buildProfileHeader(context, colors),
            ),
          ),

          // Profile Content
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Menu Items
                  Text('General', style: AppTextStyle.mediumSecondary16(context)),

                  SizedBox(height: 16.h),

                  _buildMenuItem(
                    context: context,
                    icon: Icons.person_outline_rounded,
                    title: 'My Profile',
                    subtitle: 'Edit your information',
                    onTap: () {
                      Get.to(() => MyProfileScreen());
                    },
                  ),

                  _buildMenuItem(
                    context: context,
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                    subtitle: 'App preferences',
                    onTap: () => Get.to(
                      () => const SettingsScreen(),
                      transition: Transition.rightToLeft,
                    ),
                  ),

                  _buildMenuItem(
                    context: context,
                    icon: Icons.shield_outlined,
                    title: 'Privacy Policy',
                    subtitle: 'Read our privacy policy',
                    onTap: () {
                      Get.to(() => PrivacyPolicyScreen());
                    },
                  ),

                  SizedBox(height: 24.h),

                  Text('Support', style: AppTextStyle.mediumSecondary16(context)),

                  SizedBox(height: 16.h),

                  _buildMenuItem(
                    context: context,
                    icon: Icons.info_outline_rounded,
                    title: 'About Us',
                    subtitle: 'Learn more about us',
                    onTap: () {
                      Get.to(() => AboutUsScreen());
                    },
                  ),

                  SizedBox(height: 24.h),

                  // Logout Button
                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.only(bottom: 40.h),
                    child: ElevatedButton.icon(
                      onPressed: () => _showLogoutDialog(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.error.withOpacity(0.1),
                        foregroundColor: AppColors.error,
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        elevation: 0,
                      ),
                      icon: const Icon(Icons.logout_rounded),
                      label: Text('Log Out', style: AppTextStyle.mediumError14),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, AppThemeColors colors) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary,
            AppColors.primary.withOpacity(0.8),
            AppColors.secondary,
          ],
        ),
      ),
      child: Stack(
        children: [
          // Decorative Pattern
          Positioned(
            top: -50.h,
            right: -50.w,
            child: Container(
              width: 200.w,
              height: 200.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
          Positioned(
            bottom: -30.h,
            left: -30.w,
            child: Container(
              width: 150.w,
              height: 150.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.08),
              ),
            ),
          ),

          // Profile Info
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.all(24.w),
              child: Column(
                children: [
                  // Avatar with Status Indicator
                  Stack(
                    children: [
                      Container(
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: 3.w,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Obx(() {
                          final picture =
                              profileController.profileModel.value?.picture;

                          return CircleAvatar(
                            radius: 45.r,
                            backgroundColor: Colors.white.withOpacity(0.3),
                            child: picture != null && picture.isNotEmpty
                                ? ClipOval(
                                    child: CachedNetworkImage(
                                      imageUrl: picture,
                                      width: 90.r,
                                      height: 90.r,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) =>
                                          const CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                      errorWidget: (context, url, error) =>
                                          Icon(
                                        Icons.person,
                                        size: 50.sp,
                                        color: Colors.white,
                                      ),
                                    ),
                                  )
                                : Icon(
                                    Icons.person,
                                    size: 50.sp,
                                    color: Colors.white,
                                  ),
                          );
                        }),
                      ),
                      // Online Indicator
                      Positioned(
                        bottom: 8.h,
                        right: 8.w,
                        child: Container(
                          width: 20.w,
                          height: 20.h,
                          decoration: BoxDecoration(
                            color: AppColors.success,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 3.w,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),

                  // Name
                  Obx(() {
                    return Text(
                      profileController.profileModel.value?.name ?? 'User Name',
                      style: AppTextStyle.bold24(context).copyWith(
                        color: Colors.white,
                      ),
                    );
                  }),
                  SizedBox(height: 4.h),

                  // Email
                  Obx(() {
                    return Text(
                      profileController.profileModel.value?.email ??
                          'ronaldrichards@gmail.com',
                      style: AppTextStyle.regular14(context).copyWith(
                        color: Colors.white.withOpacity(0.9),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final colors = context.colors;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: colors.cardShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(icon, size: 24.sp, color: AppColors.primary),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: AppTextStyle.medium16(context)),
                      SizedBox(height: 2.h),
                      Text(
                        subtitle,
                        style: AppTextStyle.regularSecondary12(context),
                      ),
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
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    final colors = context.colors;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        title: Text('Log Out', style: AppTextStyle.bold18(context)),
        content: Text(
          'Are you sure you want to log out?',
          style: AppTextStyle.regularSecondary14(context),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTextStyle.mediumSecondary14(context),
            ),
          ),
          TextButton(
            onPressed: () {
              Get.offAll(() => LoginScreen());
              _apiService.removeToken();
              // Handle logout
            },
            child: Text('Log Out', style: AppTextStyle.mediumError14),
          ),
        ],
      ),
    );
  }
}

