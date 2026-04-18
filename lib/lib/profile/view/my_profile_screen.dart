// ============================================
// MY PROFILE SCREEN - ENHANCED UI
// ============================================
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/profile/controller/profile_controller.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';
import 'edit_profile_screen.dart';

class MyProfileScreen extends StatelessWidget {
    MyProfileScreen({super.key});
ProfileController profileController = Get.find();
  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.bgColor,
      body: CustomScrollView(
        slivers: [
          // Custom App Bar with Profile Header
          SliverAppBar(
            expandedHeight: 250.h,
            pinned: true,
            backgroundColor: colors.bgColor,
            leading: _buildBackButton(context, colors),
            actions: [
              _buildEditButton(context, colors),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _buildProfileHeader(context, colors),
            ),
          ),

          // Profile Content
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Stats Section
                  // _buildStatsSection(context, colors),

                  SizedBox(height: 24.h),

                  // Personal Information Section
                  _buildSectionTitle(context, 'Personal Information', colors),
                  SizedBox(height: 16.h),

                  _buildInfoCard(
                    context: context,
                    colors: colors,
                    children: [
                      Obx(
                   ( ) {
                          return _buildInfoRow(
                            context: context,
                            colors: colors,
                            icon: Icons.person_outline_rounded,
                            label: 'First Name',
                            value: profileController.firstName.value,
                          );
                        }
                      ),
                      _buildDivider(colors),
                      Obx(
                    ( ) {
                          return _buildInfoRow(
                            context: context,
                            colors: colors,
                            icon: Icons.person_outline_rounded,
                            label: 'Last Name',
                            value:  profileController.lastName.value,
                          );
                        }
                      ),
                    ],
                  ),

                  SizedBox(height: 16.h),

                  // Contact Information Section
                  _buildSectionTitle(context, 'Contact Information', colors),
                  SizedBox(height: 16.h),

                  _buildInfoCard(
                    context: context,
                    colors: colors,
                    children: [
                      Obx(
                  ( ) {
                          return _buildInfoRow(
                            context: context,
                            colors: colors,
                            icon: Icons.email_outlined,
                            label: 'Email Address',
                            value: profileController.profileModel.value!.email?? '',
                            isVerified: true,
                          );
                        }
                      ),
                      _buildDivider(colors),
                       Obx(
                      ( ) {
                          return _buildInfoRow(
                            context: context,
                            colors: colors,
                            icon: Icons.phone_outlined,
                            label: 'Phone Number',
                            value: profileController.profileModel.value?.contactNo?? '',
                            isVerified: true,
                          );
                        }
                      ),
                    ],
                  ),

                  SizedBox(height: 16.h),

                  // Additional Information Section

                  SizedBox(height: 32.h),

                  // Account Actions
                  // _buildAccountActions(context, colors),

                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackButton(BuildContext context, AppThemeColors colors) {
    return Container(
      margin: EdgeInsets.all(8.w),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.surface.withOpacity(0.9),
        shape: BoxShape.circle,
        
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        constraints: BoxConstraints(),
        padding: EdgeInsets.zero,
        icon: Icon(
          Icons.arrow_back_ios_rounded,
          color: colors.iconPrimary,
          size: 20.sp,
        ),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildEditButton(BuildContext context, AppThemeColors colors) {
    return Container(
      margin: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: colors.surface.withOpacity(0.9),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        icon: Icon(
          Icons.edit_outlined,
          color: AppColors.primary,
          size: 20.sp,
        ),
        onPressed: () {
          Get.to(
                () => const EditProfileScreen(),
            transition: Transition.rightToLeft,
          );
        },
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
                        child:  
                        
                            Obx(() {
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

                  // Name with Verified Badge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Obx(
                       () {
                          return Text(
                            profileController.profileModel.value?.name ?? 'User Name',
                            style: AppTextStyle.bold24(context).copyWith(
                              color: Colors.white,
                            ),
                          );
                        }
                      ),

                
               
                    ],
                  ),
                  SizedBox(height: 4.h),

                  // Email
                   Obx(
                    ( ) {
                      return Text(
                        profileController.profileModel.value?.email ?? 'ronaldrichards@gmail.com',
                        style: AppTextStyle.regular14(context).copyWith(
                          color: Colors.white.withOpacity(0.9),
                        ),
                      );
                    }
                  ),

                  // SizedBox(height: 8.h),

                  // // Role Badge
                  // Container(
                  //   padding: EdgeInsets.symmetric(
                  //     horizontal: 16.w,
                  //     vertical: 6.h,
                  //   ),
                  //   decoration: BoxDecoration(
                  //     color: Colors.white.withOpacity(0.2),
                  //     borderRadius: BorderRadius.circular(20.r),
                  //     border: Border.all(
                  //       color: Colors.white.withOpacity(0.3),
                  //     ),
                  //   ),
                  //   child: Text(
                  //     'Premium Member',
                  //     style: AppTextStyle.medium12(context).copyWith(
                  //       color: Colors.white,
                  //     ),
                  //   ),
                  // ),
              
              
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(BuildContext context, AppThemeColors colors) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatItem(
            context: context,
            colors: colors,
            icon: Icons.shopping_bag_outlined,
            value: '24',
            label: 'Orders',
            iconColor: AppColors.primary,
          ),
          _buildVerticalDivider(colors),
          _buildStatItem(
            context: context,
            colors: colors,
            icon: Icons.favorite_border_rounded,
            value: '12',
            label: 'Wishlist',
            iconColor: AppColors.error,
          ),
          _buildVerticalDivider(colors),
          _buildStatItem(
            context: context,
            colors: colors,
            icon: Icons.local_offer_outlined,
            value: '5',
            label: 'Coupons',
            iconColor: AppColors.warning,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required BuildContext context,
    required AppThemeColors colors,
    required IconData icon,
    required String value,
    required String label,
    required Color iconColor,
  }) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: iconColor,
            size: 24.sp,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          value,
          style: AppTextStyle.bold20(context),
        ),
        SizedBox(height: 2.h),
        Text(
          label,
          style: AppTextStyle.regularSecondary12(context),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider(AppThemeColors colors) {
    return Container(
      height: 60.h,
      width: 1.w,
      color: colors.divider,
    );
  }

  Widget _buildSectionTitle(
      BuildContext context,
      String title,
      AppThemeColors colors,
      ) {
    return Row(
      children: [
        Container(
          width: 4.w,
          height: 20.h,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        SizedBox(width: 12.w),
        Text(
          title,
          style: AppTextStyle.bold12(context),
        ),
      ],
    );
  }

  Widget _buildInfoCard({
    required BuildContext context,
    required AppThemeColors colors,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildInfoRow({
    required BuildContext context,
    required AppThemeColors colors,
    required IconData icon,
    required String label,
    required String value,
    bool isVerified = false,
  }) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Row(
        children: [
          // Icon Container
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: 20.sp,
            ),
          ),
          SizedBox(width: 16.w),

          // Label and Value
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyle.regularSecondary12(context),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        value,
                        style: AppTextStyle.medium14(context),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

 
             
                  ],
                ),
              ],
            ),
          ),

          // Copy Button
          IconButton(
            onPressed: () {
              // Copy to clipboard
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$label copied to clipboard'),
                  behavior: SnackBarBehavior.floating,
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            icon: Icon(
              Icons.copy_outlined,
              color: colors.iconSecondary,
              size: 18.sp,
            ),
            splashRadius: 20.r,
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(AppThemeColors colors) {
    return Divider(
      height: 1.h,
      thickness: 1.h,
      color: colors.divider,
      indent: 62.w,
    );
  }

  Widget _buildAccountActions(BuildContext context, AppThemeColors colors) {
    return Column(
      children: [
        // Change Password Button
        _buildActionButton(
          context: context,
          colors: colors,
          icon: Icons.lock_outline_rounded,
          label: 'Change Password',
          onTap: () {
            // Navigate to change password
          },
        ),
        SizedBox(height: 12.h),

        // Privacy Settings Button

        SizedBox(height: 12.h),

        // Delete Account Button
        _buildActionButton(
          context: context,
          colors: colors,
          icon: Icons.delete_outline_rounded,
          label: 'Delete Account',
          isDestructive: true,
          onTap: () {
            // Show delete confirmation
            _showDeleteAccountDialog(context, colors);
          },
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required BuildContext context,
    required AppThemeColors colors,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    final color = isDestructive ? AppColors.error : colors.textPrimary;
    final bgColor = isDestructive
        ? AppColors.error.withOpacity(0.1)
        : colors.surface;

    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Row(
            children: [
              Icon(
                icon,
                color: color,
                size: 22.sp,
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Text(
                  label,
                  style: AppTextStyle.medium14(context).copyWith(
                    color: color,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: color.withOpacity(0.5),
                size: 16.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteAccountDialog(BuildContext context, AppThemeColors colors) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        title: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                color: AppColors.error,
                size: 24.sp,
              ),
            ),
            SizedBox(width: 12.w),
            Text(
              'Delete Account',
              style: AppTextStyle.bold18(context),
            ),
          ],
        ),
        content: Text(
          'Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently removed.',
          style: AppTextStyle.regular14(context),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTextStyle.medium14(context),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Handle delete account
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: Text(
              'Delete',
              style: AppTextStyle.medium14(context).copyWith(
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}