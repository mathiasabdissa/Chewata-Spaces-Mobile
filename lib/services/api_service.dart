import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart' show Colors, EdgeInsets;
import 'package:get/route_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/app_constants.dart';
import '../utils/functions.dart';
import 'network_checker.dart';
import '../lib/auth/view/login_screen.dart';

class ApiService {
  static const String _endPoint = '/api/v1/';
  static String bearer = 'bearer ';

  static Future<String> getAccessToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString(AppConstants.accessToken) ?? '';
    print(token);
    return bearer + token;
  }


  Future<Map<String, dynamic>?> callApiWithForm({
    String? api,
    FormData? formData,
  }) async {

    if (!await NetworkChecker.checkAndShowNoInternet()) return null;

    String baseUrl = await AppConstants.serverUrl;
    BaseOptions options = BaseOptions(
      headers: {
        'Authorization': await getAccessToken(),
        'Accept': 'application/json',
      },
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    );
    Dio dio = Dio(options);
    String serverUrl = "$_endPoint$api";
    print('its server url $serverUrl');

    try {
      var response = await dio.post(serverUrl, data: formData);
      print("Get Data: ${response.data}");
      if (response.statusCode == 200) {
        return _resolveImageUrls(response.data['data']);
      }
    } on DioException catch (e) {
      print(e.response?.data);

      if (e.type == DioExceptionType.connectionTimeout) {
        snackBar(
            'Request Timeout', 'Check your internet connection and try again.');
      } else if (e.response == null) {
        snackBar(
            'No Internet', 'Check your internet connection and try again.');
      } else if (e.response!.statusCode! >= 500) {
        snackBar(
            'Internal Server Error', 'Something went wrong, please try again!');
      } else if (e.response!.statusCode! == 401) {
        // Extract the nested message safely
        String msg = e.response?.data?['message']?['message'] ??
            'The provided credentials are incorrect.';
        snackBar('Unauthorized', msg);
        if (!e.requestOptions.path.endsWith('sign-in')) {
          removeToken();
          Get.offAll(() => const LoginScreen());
        }
      } else if (e.response!.statusCode! >= 400) {
        snackBar(
            'Warning', '${e.response!.data['msg'] ?? 'Something went wrong!'}');
      }
    }

    return null;
  }

  // New method for APIs that return a List in ['data']
  Future<List<dynamic>?> callApiWithFormForList({
    String? api,
    FormData? formData,
  }) async {

    if (!await NetworkChecker.checkAndShowNoInternet()) return null;

    String baseUrl = await AppConstants.serverUrl;
    BaseOptions options = BaseOptions(
      headers: {
        'Authorization': await getAccessToken(),
        'Accept': 'application/json',
      },
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    );
    Dio dio = Dio(options);
    String serverUrl = "$_endPoint$api";

    try {
      var response = await dio.post(serverUrl, data: formData);
      if (response.statusCode == 200) {
        return _resolveImageUrls(response.data['data']);
      }
    } on DioException catch (e) {
       _handleDioError(e);
    }

    return null;
  }

  Future<Map<String, dynamic>?> callApiWithMap({
    required String api,
    required String requestType,
    required Map<String, dynamic> mapData,
  }) async {

    if (!await NetworkChecker.checkAndShowNoInternet()) return null;
    String baseUrl = await AppConstants.serverUrl;
    BaseOptions options = BaseOptions(
      headers: {
        'Authorization': await getAccessToken(),
        'Accept': 'application/json',
      },
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    );
    Dio dio = Dio(options);
    String serverUrl = "$_endPoint$api";

    try {
      Response response;
      if (requestType == 'Get') {
        response = await dio.get(serverUrl);
      } else if (requestType == 'Post') {
        response = await dio.post(serverUrl, data: mapData);
      } else if (requestType == 'Put') {
        response = await dio.put(serverUrl, data: mapData);
      } else {
        response = await dio.delete(serverUrl, data: mapData);
      }

      print("Get Data: ${response.data}");
      if (response.statusCode == 200) {
        return _resolveImageUrls(response.data['data']); //this will never change
      }
    } on DioException catch (e) {
       _handleDioError(e);
    }
    return null;
  }




  Future<Map<String, dynamic>?> callApiWithoutData({
    required String api,
    required String requestType,
    required Map<String, dynamic> mapData,
  }) async {

    if (!await NetworkChecker.checkAndShowNoInternet()) return null;
    String baseUrl = await AppConstants.serverUrl;
    BaseOptions options = BaseOptions(
      headers: {
        'Authorization': await getAccessToken(),
        'Accept': 'application/json',
      },
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    );
    Dio dio = Dio(options);
    String serverUrl = "$_endPoint$api";

    try {
      Response response;
      if (requestType == 'Get') {
        response = await dio.get(serverUrl);
      } else if (requestType == 'Post') {
        response = await dio.post(serverUrl, data: mapData);
      } else if (requestType == 'Put') {
        response = await dio.put(serverUrl, data: mapData);
      } else {
        response = await dio.delete(serverUrl, data: mapData);
      }

      print("Get Data: ${response.data}");
      if (response.statusCode == 200) {
        return _resolveImageUrls(response.data);  
      }
    } on DioException catch (e) {
       _handleDioError(e);
    }
    return null;
  }



  // New method for APIs that return a List in ['data']
  Future<List<dynamic>?> callApiWithMapForList({
    required String api,
    required String requestType,
    required Map<String, dynamic> mapData,
  }) async {

    if (!await NetworkChecker.checkAndShowNoInternet()) return null;
    String baseUrl = await AppConstants.serverUrl;
    BaseOptions options = BaseOptions(
      headers: {
        'Authorization': await getAccessToken(),
        'Accept': 'application/json',
      },
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    );
    Dio dio = Dio(options);
    String serverUrl = "$_endPoint$api";

    try {
      Response response;
      if (requestType == 'Get') {
        response = await dio.get(serverUrl);
      } else if (requestType == 'Post') {
        response = await dio.post(serverUrl, data: mapData);
      } else {
        response = await dio.put(serverUrl, data: mapData);
      }

      if (response.statusCode == 200) {
        return _resolveImageUrls(response.data['data']);
      }
    } on DioException catch (e) {
       _handleDioError(e);
    }
    return null;
  }

  // Private helper to avoid code duplication for error handling
  void _handleDioError(DioException e) {
      print(e.response?.data);

      if (e.type == DioExceptionType.connectionTimeout) {
        snackBar(
            'Request Timeout', 'Check your internet connection and try again.');
      } else if (e.response == null) {
        snackBar(
            'No Internet', 'Check your internet connection and try again.');
      } else if (e.response!.statusCode! >= 500) {
        snackBar(
            'Internal Server Error', 'Something went wrong, please try again!');
      } else if (e.response!.statusCode == 401) {
        String msg = 'The provided credentials are incorrect.';

        try {
          final data = e.response?.data;
          if (data is Map<String, dynamic>) {
            final messageObj = data['message'];
            if (messageObj is Map<String, dynamic> &&
                messageObj['message'] is String) {
              msg = messageObj['message'];
            } else if (messageObj is String) {
              msg = messageObj;
            } else if (data['error'] is String) {
              msg = data['error'];
            }
          }
        } catch (e) {}

        if (Get.isSnackbarOpen) Get.closeAllSnackbars();
        Get.snackbar(
          "Warning",
          msg,
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red.withValues(alpha: 0.9),
          colorText: Colors.white,
          margin: EdgeInsets.all(16),
          duration: Duration(seconds: 4),
        );
        if (!e.requestOptions.path.endsWith('sign-in')) {
          removeToken();
          Get.offAll(() => const LoginScreen());
        }
      } else if (e.response!.statusCode! >= 400) {
        String errorMsg = 'Something went wrong!';
        if (e.response?.data is Map<String, dynamic>) {
            errorMsg = e.response!.data['message'] ??
                e.response!.data['msg'] ??
                e.response!.data['error'] ??
                'Something went wrong!';
        } else if (e.response?.data is String) {
           // If the response is just a string (e.g. HTML or plain text error)
           // We can truncate it if it's too long, or just say generic error
           // For HTML 404, usually we don't want to show the full HTML.
           if (e.response!.data.toString().contains("<!DOCTYPE html>")) {
              errorMsg = "Server returned an error (HTML response). Please check the API URL.";
           } else {
              errorMsg = e.response!.data.toString();
           }
        }
        snackBar('Error', errorMsg);
      }
  }

  static Future<bool> saveUserData(Map data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();


    await prefs.setString(AppConstants.accessToken, data['token']);
    await prefs.setString(
        AppConstants.userId, data['user']['id'].toString());


    return true;
  }

  Future<void> removeToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // ── GET SAVED USER ───────────────────────────────────────
  // static Future<User> getSavedUserData() async {
  //   final prefs = await SharedPreferences.getInstance();
  //
  //   return User(
  //     token: prefs.getString(AppConstants.accessTocken),
  //     id: prefs.getString(AppConstants.userId),
  //     role: prefs.getString(AppConstants.userRole),
  //     schoolCode: prefs.getString(AppConstants.schoolCode),
  //     schoolLogo: prefs.getString(AppConstants.schoolLogo),
  //     schoolBranchId:
  //     prefs.getString(AppConstants.schoolBranchId), // ← same key
  //   );
  // }
  //
  // static Future<void> removeUserData() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   await prefs.remove(AppConstants.accessTocken);
  //   // await prefs.remove(AppConstants.schoolCode);
  //   // await prefs.remove(AppConstants.schoolLogo);
  //   await prefs.remove(AppConstants.userRole);
  //   await prefs.remove(AppConstants.userId);
  //   await prefs.remove(AppConstants.schoolBranchId); // 👈 new
  // }

  static dynamic _resolveImageUrls(dynamic data) {
    if (data is Map) {
      final Map<String, dynamic> result = {};
      data.forEach((key, value) {
        result[key.toString()] = _resolveImageUrls(value);
      });
      return result;
    } else if (data is List) {
      return data.map((item) => _resolveImageUrls(item)).toList();
    } else if (data is String) {
      final String baseUrl = AppConstants.serverUrl;
      if (data.startsWith('http://127.0.0.1:8000')) {
        return data.replaceFirst('http://127.0.0.1:8000', baseUrl);
      } else if (data.startsWith('http://localhost:8000')) {
        return data.replaceFirst('http://localhost:8000', baseUrl);
      }
    }
    return data;
  }
}