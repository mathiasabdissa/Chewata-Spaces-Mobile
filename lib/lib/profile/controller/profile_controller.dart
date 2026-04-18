import 'dart:developer' show log;
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:play_ora/lib/auth/repo/auth_repo.dart';
import 'package:play_ora/lib/profile/model/profile_model.dart';
import 'package:play_ora/lib/profile/repo/profile_repo.dart';
import 'package:play_ora/utils/app_colors.dart';
import 'package:play_ora/utils/app_theme_colors.dart';
import 'package:play_ora/widgets/football_loading_overlay.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileController extends GetxController {
 final AuthRepo _repo = AuthRepo();
final ProfileRepo _profileRepo = ProfileRepo();
Rx<ProfileModel?> profileModel = Rx<ProfileModel?>(null);

// Selected image file (observable for real-time UI update)
Rx<File?> selectedImage = Rx<File?>(null);

// Derived observables
RxString firstName = ''.obs;
RxString lastName = ''.obs;

// Text controllers
final TextEditingController firstNameController =
    TextEditingController(text: 'First Name');
final TextEditingController lastNameController =
    TextEditingController(text: 'Last Name');
final TextEditingController emailController =
    TextEditingController(text: 'ronaldrichards@gmail.com');
final TextEditingController contactController = TextEditingController();
final TextEditingController passwordController = TextEditingController();

final TextEditingController newPasswordController = TextEditingController();
final TextEditingController confirmPasswordController = TextEditingController();
final TextEditingController currentPasswordController = TextEditingController();




// Image picker instance
final ImagePicker _imagePicker = ImagePicker();

/// Pick image from gallery or camera
Future<void> pickImage({ImageSource source = ImageSource.gallery}) async {
  try {
    final XFile? pickedFile = await _imagePicker.pickImage(
      source: source,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );
    
    if (pickedFile != null) {
      selectedImage.value = File(pickedFile.path);
    }
  } catch (e) {
    log("Image Picker Error: $e");
    _showError("Failed to pick image");
  }
}




bool _validateFields() {
 
  final password = newPasswordController.text.trim();
  final confirmPassword = confirmPasswordController.text.trim();
  final currentPassword = currentPasswordController.text.trim();

  
if( currentPassword.isEmpty) {
    _showError("Current password is required");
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

  if (password != confirmPassword) {
    _showError("Passwords do not match");
    return false;
  }



  return true;
}


/// Show image picker options (Gallery or Camera)
void showImagePickerOptions(BuildContext context) {
   final colors = context.colors;
  Get.bottomSheet(
    Container(
      padding: const EdgeInsets.all(20),
      decoration:   BoxDecoration(
        color: colors.bgColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.photo_library, color: AppColors.primary),
            title: const Text('Choose from Gallery'),
            onTap: () {
              Get.back();
              pickImage(source: ImageSource.gallery);
            },
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt, color: AppColors.primary),
            title: const Text('Take a Photo'),
            onTap: () {
              Get.back();
              pickImage(source: ImageSource.camera);
            },
          ),
        ],
      ),
    ),
  );
}
Future<void> updatePassword() async {

  SharedPreferences prefs = await SharedPreferences.getInstance();
 
  if (!_validateFields()) return;

  try {
   
    FootballLoadingOverlay.show();

    final response = await _repo.updatePassword(
      {
        'email':  profileModel.value?.email?.trim(),
        'password': newPasswordController.text.trim(),
        'password_confirmation': confirmPasswordController.text.trim(),
      },
    );

    if (response != null ) {
     Get.back();
      _showSuccess(response['message'] ?? 'Password updated successfully');
    } else {
      // _showError(response?['message'] ?? 'Login failed');
    }
  } catch (e) {
    log("Login Error: $e");
    _showError("Something went wrong");
  } finally {
  
    FootballLoadingOverlay.hide();
  }
}
/// Clear selected image
void clearSelectedImage() {
  selectedImage.value = null;
}

Future<void> getProfile() async {
  var res = await _profileRepo.getProfile();
  if (res != null) {
    profileModel.value = ProfileModel.fromJson(res);
    _splitName(profileModel.value?.name);
    firstNameController.text = firstName.value;
    lastNameController.text = lastName.value;
    emailController.text = profileModel.value?.email ?? '';
    contactController.text = profileModel.value?.contactNo ?? '';
  }
}

/// Update profile with API call
Future<void> updateProfile() async {
  // Combine first and last name
  String fullName = '${firstNameController.text.trim()} ${lastNameController.text.trim()}'.trim();
  
  if (fullName.isEmpty) {
    _showError("Name is required");
    return;
  }
  
  try {
    FootballLoadingOverlay.show();
    
    final response = await _profileRepo.updateProfile(
      name: fullName,
      contactNo: contactController.text.trim(),
      password: passwordController.text.trim().isNotEmpty 
          ? passwordController.text.trim() 
          : null,
      picture: selectedImage.value,
    );
    
    if (response != null) {
      // Update profile model with new data
      profileModel.value = ProfileModel.fromJson(response);
      _splitName(profileModel.value?.name);
      
      
      // Clear selected image after successful upload
      selectedImage.value = null;
      
      _showSuccess("Profile updated successfully");
    
    } else {
      _showError("Failed to update profile");
    }
  } catch (e) {
    log("Update Profile Error: $e");
    _showError("Something went wrong");
  } finally {
    FootballLoadingOverlay.hide();
  }
}

void _splitName(String? fullName) {
  if (fullName == null || fullName.trim().isEmpty) {
    firstName.value = '';
    lastName.value = '';
    return;
  }

  final parts = fullName.trim().split(RegExp(r'\s+'));

  firstName.value = parts.first;
  lastName.value = parts.length > 1
      ? parts.sublist(1).join(' ')
      : '';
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

@override
void onInit() {
  getProfile();
  super.onInit();
}

@override
void dispose() {
  firstNameController.dispose();
  lastNameController.dispose();
  emailController.dispose();
  contactController.dispose();
  passwordController.dispose();
  super.dispose();
}
}