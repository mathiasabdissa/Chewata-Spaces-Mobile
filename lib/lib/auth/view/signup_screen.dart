import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/auth/controller/auth_controller.dart';


import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

final AuthController _authController = Get.put(AuthController()); 

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),

              // Title
              Text(
                'Sign up',
                style: AppTextStyle.bold20(context).copyWith(
                  fontSize: 32.sp,
                ),
              ),
              SizedBox(height: 12.h),

              // Subtitle
              Text(
                'Please enter your name, email address and password details to sign up',
                style: AppTextStyle.regular14(context).copyWith(
                  color: colors.textSecondary,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 40.h),

              // First Name TextField
              Container(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: TextField(
                  controller: _authController.firstNameController,
                  decoration: InputDecoration(
                    hintText: 'First Name',
                    hintStyle: AppTextStyle.regular16(context).copyWith(
                      color: colors.textSecondary,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16.w),
                  ),
                  style: AppTextStyle.regular16(context),
                ),
              ),
              SizedBox(height: 16.h),

              // Last Name TextField
              Container(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: TextField(
                  controller: _authController.lastNameController,
                  decoration: InputDecoration(
                    hintText: 'Last Name',
                    hintStyle: AppTextStyle.regular16(context).copyWith(
                      color: colors.textSecondary,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16.w),
                  ),
                  style: AppTextStyle.regular16(context),
                ),
              ),
              SizedBox(height: 16.h),

              // Email TextField
              Container(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: TextField(
                  controller: _authController.signupEmailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: 'name@gmail.com',
                    hintStyle: AppTextStyle.regular16(context).copyWith(
                      color: colors.textSecondary,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16.w),
                  ),
                  style: AppTextStyle.regular16(context),
                ),
              ),
                 SizedBox(height: 16.h),

              // Email TextField
              Container(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: TextField(
                  controller: _authController.signUpNumberController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: '+92 309 1234567',
                    hintStyle: AppTextStyle.regular16(context).copyWith(
                      color: colors.textSecondary,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16.w),
                  ),
                  style: AppTextStyle.regular16(context),
                ),
              ),
              SizedBox(height: 16.h),

              // Password TextField
              Container(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: TextField(
                  controller: _authController.signupPasswordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    hintStyle: AppTextStyle.regular16(context).copyWith(
                      color: colors.textSecondary,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16.w),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: colors.iconSecondary,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                  style: AppTextStyle.regular16(context),
                ),
              ),
              SizedBox(height: 16.h),

              // Confirm Password TextField
              Container(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: TextField(
                  controller: _authController.signupConfirmPasswordController,
                  obscureText: _obscureConfirmPassword,
                  decoration: InputDecoration(
                    hintText: 'Confirm Password',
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
              SizedBox(height: 32.h),

              // Sign Up Button
              GestureDetector(
                onTap: () {
                  _authController.signUp();
                  // Get.to(
                  //       () => VerificationScreen(
                  //     email: _authController.signupEmailController.text,
                  //         isFromSignup: true,
                  //   ),
                  //   transition: Transition.rightToLeft,
                  // );
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: Center(
                    child: Text(
                      'Sign up',
                      style: AppTextStyle.bold16(context).copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(child: Divider(color: colors.divider)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      'OR',
                      style: AppTextStyle.regular14(context).copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: colors.divider)),
                ],
              ),
              SizedBox(height: 20.h),

              // Google Sign-In Button
              OutlinedButton(
                onPressed: () {
                  _authController.signInWithGoogle();
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: colors.divider),
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  minimumSize: Size(double.infinity, 50.h),
                  shape: const StadiumBorder(),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'G  ',
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.bold,
                        fontSize: 20.sp,
                        color: Colors.redAccent,
                      ),
                    ),
                    Text(
                      'Continue with Google',
                      style: AppTextStyle.medium16(context),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32.h),

              // Login link
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: AppTextStyle.regular14(context).copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Text(
                        'Log in',
                        style: AppTextStyle.medium14(context).copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

