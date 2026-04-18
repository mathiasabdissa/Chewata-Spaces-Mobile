import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/profile/controller/profile_controller.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  ProfileController profileController = Get.find<ProfileController>();
 


  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.bgColor,
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                // Custom App Bar with Profile Header
                SliverAppBar(
                  expandedHeight: 250.h,
                  pinned: true,
                  elevation: 0,
                  backgroundColor: colors.bgColor,
                  leading: IconButton(
                    icon: Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: colors.surface.withOpacity(0.9),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.arrow_back_ios_rounded,
                          color: colors.iconPrimary, size: 18.sp),
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: _buildProfileHeader(context, colors),
                  ),
                ),

                // Profile Content
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(20.w),
                    child: Column(
                      children: [
                        SizedBox(height: 20.h),

                        // Form Fields
                        _buildTextField(
                          context: context,
                          colors: colors,
                          controller: profileController.firstNameController,
                          label: 'First Name',
                        ),
                        SizedBox(height: 16.h),

                        _buildTextField(
                          context: context,
                          colors: colors,
                          controller: profileController.lastNameController,
                          label: 'Last Name',
                        ),
                        SizedBox(height: 16.h),

                        _buildTextField(
                          context: context,
                          colors: colors,
                          controller: profileController.emailController,
                          label: 'Email',
                          readOnly: true,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        SizedBox(height: 16.h),

                        _buildTextField(
                          context: context,
                          colors: colors,
                          controller: profileController.contactController,
                          label: 'Contact Number',
                          keyboardType: TextInputType.phone,
                        ),
                        SizedBox(height: 16.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Save Button
          Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: colors.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: GestureDetector(
              onTap: () {
                profileController.updateProfile();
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
                    'Save',
                    style: AppTextStyle.bold16(context).copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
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
                  // Avatar with Camera Icon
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
                          final selectedImage =
                              profileController.selectedImage.value;
                          final picture =
                              profileController.profileModel.value?.picture;

                          return CircleAvatar(
                            radius: 45.r,
                            backgroundColor: Colors.white.withOpacity(0.3),
                            child: selectedImage != null
                                ? ClipOval(
                                    child: Image.file(
                                      selectedImage,
                                      width: 90.r,
                                      height: 90.r,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : picture != null && picture.isNotEmpty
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
                      // Camera Icon Overlay
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () {
                            profileController.showImagePickerOptions(context);
                          },
                          child: Container(
                            padding: EdgeInsets.all(8.r),
                            decoration: BoxDecoration(
                              color: colors.surface,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: colors.bgColor,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.camera_alt,
                              size: 16.sp,
                              color: colors.iconPrimary,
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
                      '${profileController.profileModel.value?.name ?? ''}',
                      style: AppTextStyle.bold24(context).copyWith(
                        color: Colors.white,
                      ),
                    );
                  }),
                  SizedBox(height: 4.h),

                  // Email
                  Obx(() {
                    return Text(
                      '${profileController.profileModel.value?.email ?? ''}',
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

  Widget _buildTextField({
    required BuildContext context,
    required AppThemeColors colors,
    required TextEditingController controller,
    required String label,
    bool readOnly = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: AppTextStyle.regular14(context).copyWith(
            color: colors.textSecondary,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(16.w),
        ),
        style: AppTextStyle.regular16(context).copyWith(
          color: readOnly ? colors.textSecondary : colors.textPrimary,
        ),
      ),
    );
  }
}


