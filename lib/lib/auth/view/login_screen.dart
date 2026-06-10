import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/auth/controller/auth_controller.dart';
import 'package:play_ora/lib/auth/view/signup_screen.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';
import '../../dashboard/views/bottom_nav.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  AuthController authController = Get.put(AuthController());
  bool _obscurePassword = true;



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
              // Skip button
              // Align(
              //   alignment: Alignment.topRight,
              //   child: TextButton(
              //     onPressed: () {
              //       // Navigate to home or skip
              //     },
              //     child: Text(
              //       'Skip',
              //       style: AppTextStyle.medium16(context),
              //     ),
              //   ),
              // ),
              SizedBox(height: 20.h),

              // Title
              Text(
                'Log in',
                style: AppTextStyle.bold20(context).copyWith(fontSize: 32.sp),
              ),
              SizedBox(height: 12.h),

              // Subtitle
              Text(
                'Please enter your email address and password details to login',
                style: AppTextStyle.regular14(
                  context,
                ).copyWith(color: colors.textSecondary, height: 1.5),
              ),
              SizedBox(height: 40.h),

              // Email TextField
              Container(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: TextField(
                  controller: authController.emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: 'ronaldrichards@gmail.com',
                    hintStyle: AppTextStyle.regular16(
                      context,
                    ).copyWith(color: colors.textSecondary),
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
                  controller: authController.passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    hintStyle: AppTextStyle.regular16(
                      context,
                    ).copyWith(color: colors.textSecondary),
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
              SizedBox(height: 12.h),

              // Forgot Password
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Get.to(
                      () => const ForgotPasswordScreen(),
                      transition: Transition.rightToLeft,
                    );
                  },
                  child: Text(
                    'Forgot password?',
                    style: AppTextStyle.medium14(context),
                  ),
                ),
              ),
              SizedBox(height: 24.h),

              // Login Button
              GestureDetector(
                onTap: () {
                  // Login logic
authController.login(
                    
                  );

                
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
                      'Log in',
                      style: AppTextStyle.bold16(
                        context,
                      ).copyWith(color: Colors.white),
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
                  authController.signInWithGoogle();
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

              // Sign up link
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: AppTextStyle.regular14(
                        context,
                      ).copyWith(color: colors.textSecondary),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.to(
                          () => const SignUpScreen(),
                          transition: Transition.rightToLeft,
                        );
                      },
                      child: Text(
                        'Sign up',
                        style: AppTextStyle.medium14(
                          context,
                        ).copyWith(color: AppColors.primary),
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
