import 'dart:developer' show log;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/auth/repo/auth_repo.dart';
import 'package:play_ora/lib/auth/view/reset_password_screen.dart';
import 'package:play_ora/lib/auth/view/verify_otp_screen.dart';
import 'package:play_ora/lib/dashboard/views/bottom_nav.dart';
import 'package:play_ora/utils/app_colors.dart';
import 'package:play_ora/widgets/football_loading_overlay.dart';

import 'package:google_sign_in/google_sign_in.dart';
import '../view/login_screen.dart';

class AuthController extends GetxController {
 final AuthRepo _repo = AuthRepo();
RxBool isLoading = false.obs;
TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();
TextEditingController forgotPasswordEmailController = TextEditingController();

TextEditingController newPasswordController = TextEditingController();
TextEditingController confirmPasswordController = TextEditingController();
  final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());
  final List<TextEditingController> otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );

  @override
dispose() {
  emailController.dispose();
  passwordController.dispose();
forgotPasswordEmailController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    signupEmailController.dispose();
    signupPasswordController.dispose();
    signupConfirmPasswordController.dispose();
     for (var controller in otpControllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
  super.dispose();
}

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController signupEmailController = TextEditingController();
  final TextEditingController signupPasswordController = TextEditingController();
  final TextEditingController signupConfirmPasswordController = TextEditingController();
  final TextEditingController signUpNumberController = TextEditingController();


bool _validateFields() {
  final email = emailController.text.trim();
  final password = passwordController.text.trim();

  if (email.isEmpty) {
    _showError("Email is required");
    return false;
  }

  if (!GetUtils.isEmail(email)) {
    _showError("Enter a valid email address");
    return false;
  }

  if (password.isEmpty) {
    _showError("Password is required");
    return false;
  }

  if (password.length < 6) {
    _showError("Password must be at least 6 characters");
    return false;
  }

  return true;
}


bool _validateForUpdatePassword() {
 
  final password = newPasswordController.text.trim();
  final confirmPassword = confirmPasswordController.text.trim();

  

  if (password.isEmpty) {
    _showError("Password is required");
    return false;
  }

  if (password.length < 6) {
    _showError("Password must be at least 6 characters");
    return false;
  }
  if (confirmPassword.isEmpty) {
    _showError("Confirm Password is required");
    return false;
  }

  if (password != confirmPassword) {
    _showError("Passwords do not match");
    return false;
  }
  return true;
}


bool _validateForForgotPassword() {
  final email = forgotPasswordEmailController.text.trim();
 

  if (email.isEmpty) {
    _showError("Email is required");
    return false;
  }

  if (!GetUtils.isEmail(email)) {
    _showError("Enter a valid email address");
    return false;
  }

 
  return true;
}



bool _validateofSignup() {
  final email = signupEmailController.text.trim();
  final password = signupPasswordController.text.trim();
final firstName = firstNameController.text.trim();
final lastName = lastNameController.text.trim();

 if (firstName.isEmpty) {
    _showError("First Name is required");
    return false;
  }
    if (lastName.isEmpty) {
    _showError("Last Name is required");
    return false;
  }
  if (email.isEmpty) {
    _showError("Email is required");
    return false;
  }

  if (!GetUtils.isEmail(email)) {
    _showError("Enter a valid email address");
    return false;
  }
  if (signUpNumberController.text.trim().isEmpty) {
    _showError("Contact Number is required");
    return false;
  }
  if (password.isEmpty) {
    _showError("Password is required");
    return false;
  }

  if (password.length < 6) {
    _showError("Password must be at least 6 characters");
    return false;
  }

  final confirmPassword = signupConfirmPasswordController.text.trim();
  if (confirmPassword.isEmpty) {
    _showError("Confirm Password is required");
    return false;
  }

  if (password != confirmPassword) {
    _showError("Passwords do not match");
    return false;
  }

 



  return true;
}


bool _validateOTP() {
  // Combine OTP digits
  final otp = otpControllers.map((c) => c.text.trim()).join();

  // 1️⃣ Check empty
  if (otp.isEmpty) {
    _showError("Please enter OTP");
    return false;
  }

  // 2️⃣ Check length (6-digit OTP)
  if (otp.length != 6) {
    _showError("OTP must be 6 digits");
    return false;
  }

  // 3️⃣ Check numeric only (optional but recommended)
  if (!RegExp(r'^\d{6}$').hasMatch(otp)) {
    _showError("OTP must contain only numbers");
    return false;
  }

  return true;
}


Future<void> login() async {
  if (!_validateFields()) return;

  try {
    isLoading.value = true;
    FootballLoadingOverlay.show();

    final response = await _repo.login(
      {
        'email': emailController.text.trim(),
        'password': passwordController.text.trim(),
      },
    );

    if (response != null ) {
       await _repo.saveUserData(response);
        Get.offAll(
          () => BottomNavScreen(),
          transition: Transition.leftToRightWithFade,
        );
      // _showSuccess("Login Successful");
    } else {
      // _showError(response?['message'] ?? 'Login failed');
    }
  } catch (e) {
    log("Login Error: $e");
    _showError("Something went wrong");
  } finally {
    isLoading.value = false;
    FootballLoadingOverlay.hide();
  }
}

  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;
      FootballLoadingOverlay.show();

      final GoogleSignIn googleSignIn = GoogleSignIn(
        scopes: [
          'email',
          'profile',
        ],
      );

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        isLoading.value = false;
        FootballLoadingOverlay.hide();
        return;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final idToken = googleAuth.idToken;
      final accessToken = googleAuth.accessToken;

      if (idToken == null && accessToken == null) {
        _showError("Failed to obtain Google authentication tokens.");
        return;
      }

      final response = await _repo.googleSignIn({
        'id_token': idToken ?? accessToken,
        'email': googleUser.email,
        'name': googleUser.displayName,
      });

      if (response != null) {
        await _repo.saveUserData(response);
        Get.offAll(
          () => BottomNavScreen(),
          transition: Transition.leftToRightWithFade,
        );
      } else {
        _showError("Failed to authenticate with backend.");
      }
    } catch (e) {
      log("Google Sign-In Error: $e");
      _showError("Google sign-in failed. Please try again.");
    } finally {
      isLoading.value = false;
      FootballLoadingOverlay.hide();
    }
  }




Future<void> updatePassword() async {
  if (!_validateForUpdatePassword()) return;

  try {
    isLoading.value = true;
    FootballLoadingOverlay.show();

    final response = await _repo.updatePassword(
      {
        'email': forgotPasswordEmailController.text.trim(),
        'password': newPasswordController.text.trim(),
        'password_confirmation': confirmPasswordController.text.trim(),
      },
    );

    if (response != null ) {
       Get.offAll(
          () => LoginScreen(),
          transition: Transition.leftToRightWithFade,
        );
      _showSuccess(response['message'] ?? 'Password updated successfully');
    } else {
      // _showError(response?['message'] ?? 'Login failed');
    }
  } catch (e) {
    log("Login Error: $e");
    _showError("Something went wrong");
  } finally {
    isLoading.value = false;
    FootballLoadingOverlay.hide();
  }
}


 Future<void> resendOTPForForgot() async {
  if (!_validateForForgotPassword()) return;

  try {
    isLoading.value = true;
    FootballLoadingOverlay.show();

    final response = await _repo.resendOTP(
      {
        'email': forgotPasswordEmailController.text.trim(),
       
      },
    );

    if (response != null ) {
           Get.to(
                      () => VerificationScreen(
                    email: forgotPasswordEmailController.text,
                        isFromSignup: false,
                  ),
                  transition: Transition.rightToLeft,
                );
      _showSuccess('OTP has been sent to your email');
    } else {
      // _showError(response?['message'] ?? 'Login failed');
    }
  } catch (e) {
    log("Login Error: $e");
    _showError("Something went wrong");
  } finally {
    isLoading.value = false;
    FootballLoadingOverlay.hide();
  }
}


 Future<void> resendOTP() async {
 

  try {
    isLoading.value = true;
    FootballLoadingOverlay.show();

    final response = await _repo.resendOTP(
      {
        'email': forgotPasswordEmailController.text.trim(),
       
      },
    );

    if (response != null ) {
        
      _showSuccess('OTP has been sent to your email');
    } else {
      // _showError(response?['message'] ?? 'Login failed');
    }
  } catch (e) {
    log("Login Error: $e");
    _showError("Something went wrong");
  } finally {
    isLoading.value = false;
    FootballLoadingOverlay.hide();
  }
}

Future<void> signUp() async {
  if (!_validateofSignup()) return;

  try {
    isLoading.value = true;
    FootballLoadingOverlay.show();

    final response = await _repo.register(
      {
        'email': signupEmailController.text.trim(),
        'password': signupPasswordController.text.trim(),
        'password_confirmation': signupConfirmPasswordController.text.trim(),
        'name': '${firstNameController.text.trim()} ${lastNameController.text.trim()}',
        'contact_no': signUpNumberController.text.trim(),
      },
    );

    if (response != null ) {

       Get.to(
                        () => VerificationScreen(
                      email:  signupEmailController.text,
                          isFromSignup: true,
                    ),
                    transition: Transition.rightToLeft,
                  );
      // _showSuccess("Login Successful");
    } else {
      _showError(response?['message'] ?? 'Login failed');
    }
  } catch (e) {
    log("Login Error: $e");
    _showError("Something went wrong");
  } finally {
    isLoading.value = false;
    FootballLoadingOverlay.hide();
  }
}

 

Future<void> verifyOTP(bool isFromSignup) async {
  if (!_validateOTP()) return;

  final String otp = otpControllers
      .map((controller) => controller.text)
      .join()
      .trim();

  try {
    isLoading.value = true;
    FootballLoadingOverlay.show();

    final response = await _repo.verifyOTP({
      'otp': otp,
      'email': isFromSignup ? signupEmailController.text.trim() : forgotPasswordEmailController.text.trim(),
    });

    if (response == null) return;

    if (isFromSignup) {
      await _repo.saveUserData(response);

      Get.offAll(
        () => BottomNavScreen(),
        transition: Transition.leftToRightWithFade,
      );
    } else {
      Get.to(
        () => const ResetPasswordScreen(),
        transition: Transition.rightToLeft,
      );
    }
  } catch (e) {
    log("Verify OTP Error: $e");
    _showError("Something went wrong");
  } finally {
    isLoading.value = false;
    FootballLoadingOverlay.hide();
  }
}



 
  void _showError(String message) {
    Get.snackbar(
      "Error",
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red.shade600,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
    );
  }

  void _showSuccess(String message) {
    Get.snackbar(
      "Success",
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.primary,
      colorText: AppColors.white,
      duration: const Duration(seconds: 3),
    );
  }


}
  


