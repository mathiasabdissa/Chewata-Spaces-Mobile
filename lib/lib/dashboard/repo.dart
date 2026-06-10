

 
 
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:play_ora/services/api_service.dart';
import 'package:dio/dio.dart';
import 'package:play_ora/services/network_checker.dart' show NetworkChecker;
import 'package:play_ora/utils/app_constants.dart';
import 'package:play_ora/utils/functions.dart';


class BookingRepo {
  ApiService apiService = Get.put(ApiService());

 
 
  // Returns the list of categories directly
  Future<List<dynamic>> getAllUpcomingBookings() async {
    final res = await apiService.callApiWithMapForList(
      api: 'bookings/upcoming',
      requestType: 'Get',
      mapData: {},
    );

    return res ?? [];
  }

   Future<List<dynamic>> getAllCompletedBookings() async {
    final res = await apiService.callApiWithMapForList(
      api: 'bookings/completed',
      requestType: 'Get',
      mapData: {},
    );

    return res ?? [];
  } 

Future<Map<String, dynamic>?> getAvailableSlots(String date, String courtId) async {
  // Use the exact base URL
  String baseUrl = AppConstants.serverUrl; 
  
  Dio dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    headers: {
      'Authorization': await ApiService.getAccessToken(), // Added 'Bearer ' prefix
      'Accept': 'application/json',
    },
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
  ));
  String token = await ApiService.getAccessToken();
print({"check token ${token}"});
  try {
    // REMOVE the leading slash here so Dio joins it correctly to the baseUrl
    final response = await dio.get(
      "/api/v1/booking/available-slots", 
      queryParameters: {
        'date': date,      // Ensure format is yyyy-MM-dd (e.g., 2026-01-23)
        'court_id': courtId,
      },
    );

    // This is the most important print for debugging
    print("REAL URL HIT: ${response.requestOptions.uri}");

    if (response.statusCode == 200) {
      return response.data as Map<String, dynamic>;
    }
  } on DioException catch (e) {
    print("Status Code: ${e.response?.statusCode}");
    print("Error Data: ${e.response?.data}");
    _handleDioError(e);
  } catch (e) {
    print("Unexpected error: $e");
  }
  return null;
}
  
  
  Future<dynamic> createBooking({
      required String courtId,
      required String date,
      required String startTime,
      required String endTime,
      required String leulReference,
  }) async {
    final res = await apiService.callApiWithMap(
        api: 'new-booking',
        requestType: 'Post',
        mapData: {
          'court_id': courtId,
          'date': date,
          'start_time': startTime,
          'end_time': endTime,
          'leul_reference': leulReference,
        }
    );
    return res;
  }

  /// Calls our Laravel backend which proxies the Leul verification.
  /// Returns verification details on success, null on failure.
  Future<Map<String, dynamic>?> verifyLeulPayment({
    required String reference,
    required double amount,
    String? suffix, // Required for CBE payments
  }) async {
    final payload = <String, dynamic>{
      'reference': reference,
      'amount': amount,
    };
    if (suffix != null && suffix.isNotEmpty) {
      payload['suffix'] = suffix;
    }

    final res = await apiService.callApiWithoutData(
      api: 'booking/verify-payment',
      requestType: 'Post',
      mapData: payload,
    );
    return res;
  }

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
           if (e.response!.data.toString().contains('<!DOCTYPE html>')) {
              errorMsg = "Server returned an error (HTML response). Please check the API URL.";
           } else {
              errorMsg = e.response!.data.toString();
           }
        }
        snackBar('Error', errorMsg);
      }
  }

}
