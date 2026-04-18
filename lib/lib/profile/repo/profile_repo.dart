
 
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:play_ora/services/api_service.dart';


class ProfileRepo {
  ApiService apiService = Get.put(ApiService());


 

  Future<Map<String, dynamic>?> getProfile(
  
  ) async {
   
    String api = 'get-profile';
    String requestType = 'Get';
    return await apiService.callApiWithMap(
      api: api,
      requestType: requestType,
      mapData: {},
    );
  }

  /// Updates user profile with optional image upload
  /// [name] - Full name of the user
  /// [contactNo] - Contact number
  /// [password] - New password (optional)
  /// [picture] - Image file to upload (optional)
  Future<Map<String, dynamic>?> updateProfile({
    required String name,
    String? contactNo,
    String? password,
    File? picture,
  }) async {
    String api = 'update-profile';
    
    Map<String, dynamic> formMap = {
      'name': name,
    };
    
    if (contactNo != null && contactNo.isNotEmpty) {
      formMap['contact_no'] = contactNo;
    }
    
    if (password != null && password.isNotEmpty) {
      formMap['password'] = password;
    }
    
    if (picture != null) {
      String fileName = picture.path.split('/').last;
      formMap['picture'] = await MultipartFile.fromFile(
        picture.path,
        filename: fileName,
      );
    }
    
    FormData formData = FormData.fromMap(formMap);
    
    return await apiService.callApiWithForm(
      api: api,
      formData: formData,
    );
  }
}
