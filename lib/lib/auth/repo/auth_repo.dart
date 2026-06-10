
import 'dart:developer';
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:play_ora/services/api_service.dart';


class AuthRepo {
  ApiService apiService = Get.put(ApiService());


 

  Future<Map<String, dynamic>?> login(
    Map<String, dynamic> mapData,
  ) async {
    log(mapData.toString());
    String api = 'sign-in';
    String requestType = 'Post';
    return await apiService.callApiWithMap(
      api: api,
      requestType: requestType,
      mapData: mapData,
    );
  }

  Future<Map<String, dynamic>?> googleSignIn(
    Map<String, dynamic> mapData,
  ) async {
    log(mapData.toString());
    String api = 'google-sign-in';
    String requestType = 'Post';
    return await apiService.callApiWithMap(
      api: api,
      requestType: requestType,
      mapData: mapData,
    );
  }

  Future<Map<String, dynamic>?> updatePassword(
    Map<String, dynamic> mapData,
  ) async {
    log(mapData.toString());
    String api = 'update-password';
    String requestType = 'Post';
    return await apiService.callApiWithoutData(
      api: api,
      requestType: requestType,
      mapData: mapData,
    );
  }


  Future<Map<String, dynamic>?> resendOTP(
    Map<String, dynamic> mapData,
  ) async {
    log(mapData.toString());
    String api = 'resend-otp';
    String requestType = 'Post';
    return await apiService.callApiWithMap(
      api: api,
      requestType: requestType,
      mapData: mapData,
    );
  }

 
  Future<Map<String, dynamic>?> register(
    Map<String, dynamic> mapData,
  ) async {
    log(mapData.toString());
    String api = 'sign-up';
    String requestType = 'Post';
    return await apiService.callApiWithMap(
      api: api,
      requestType: requestType,
      mapData: mapData,
    );
  } 

  Future<Map<String, dynamic>?> verifyOTP(
    Map<String, dynamic> mapData,
  ) async {
    log(mapData.toString());
    String api = 'verify-otp';
    String requestType = 'Post';
    return await apiService.callApiWithMap(
      api: api,
      requestType: requestType,
      mapData: mapData,
    );
  } 


  Future<void> saveUserData(Map map)async{
    await ApiService.saveUserData(map);
  }


}
