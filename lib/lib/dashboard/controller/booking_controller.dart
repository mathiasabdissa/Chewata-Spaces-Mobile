import 'package:get/get.dart';
 
import 'package:play_ora/lib/dashboard/model/completed_booking_model.dart';
import 'package:play_ora/lib/dashboard/model/upcoming_booking_model.dart';
import 'package:play_ora/lib/dashboard/repo.dart';
import 'package:play_ora/lib/dashboard/model/available_slot_model.dart';
import 'package:play_ora/lib/home/model/popular_ground_model.dart';
import 'package:play_ora/utils/app_constants.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; 

class BookingController extends GetxController {
  final BookingRepo _bookingRepo = BookingRepo();  
  RxList<UpcomingBookingModel> bookingsList = RxList<UpcomingBookingModel>([]); 
   RxList<CompletedBookingModel> completedBookingsList = RxList<CompletedBookingModel>([]); 
   var selectedTab = 0.obs;

   // Booking Logic
   Rx<AvailableSlotModel?> availableSlotsModel = Rx<AvailableSlotModel?>(null);
   RxList<Slot> availableSlots = RxList<Slot>([]);
   
  @override
  void onInit() {
    Stripe.publishableKey = AppConstants.stripePublishableKey;
    getUpcomingBookings();
    getCompletedBookings();
    super.onInit();
  }

  Future<void> getSlots(String date, String courtId) async {
    try {
      // FootballLoadingOverlay.show();
      availableSlots.clear();
      final res = await _bookingRepo.getAvailableSlots(date, courtId);
      if (res != null) {
        availableSlotsModel.value = AvailableSlotModel.fromJson(res);
        if (availableSlotsModel.value?.slots != null) {
          availableSlots.value = availableSlotsModel.value!.slots!;
        }
      }
    } catch (e) {
      print("Error fetching slots: $e");
    } finally {
      // FootballLoadingOverlay.hide();
    }
  }

  Future<void> processPaymentAndBooking({
    required PopularGroundsModel ground,
    required DateTime date,
    required String startTime,
    required String endTime,
    required double totalPrice,
    required String courtId,
  }) async {
    try {
      if (totalPrice <= 0) {
        Get.snackbar("Error", "Invalid price");
        return;
      }

      // FootballLoadingOverlay.show();

      // 2. Create Payment Intent
      final paymentIntentData = await _bookingRepo.createPaymentIntent(totalPrice, 'USD'); 
      // Assuming currency is USD or fetch from ground model if available

      print("Stripe Response Data: $paymentIntentData");

      if (paymentIntentData == null || paymentIntentData['clientSecret'] == null) {
         Get.snackbar("Error", "Failed to initialize payment");
         return;
      }
      
      String paymentIntentId = paymentIntentData['id'] ?? 'Unknown ID';
      print("PAYMENT INTENT ID: $paymentIntentId");
      print("To send to server: { 'payment_intent_id': '$paymentIntentId', 'amount': $totalPrice }");

      // 3. Initialize Payment Sheet
      await Stripe.instance.initPaymentSheet(
          paymentSheetParameters: SetupPaymentSheetParameters(
            paymentIntentClientSecret: paymentIntentData['clientSecret'],
            merchantDisplayName: 'PlayOra',
            style: ThemeMode.light,
      ));

      // 4. Present Payment Sheet
      await Stripe.instance.presentPaymentSheet();
      String? brand;
      String? last4;
      // Fetch and print card details for the user
      print("Payment Successful - Fetching details...");
      final cardDetails = await _bookingRepo.getPaymentDetails(paymentIntentId);
      if (cardDetails != null) {
       brand = cardDetails['brand'] ?? 'Unknown';
         last4 = cardDetails['last4'] ?? '????';
        print("--------------------------------------------------");
        print("CARD BRAND: $brand");
        print("LAST 4 DIGITS: $last4");
        print("--------------------------------------------------");
      } else {
        print("Could not fetch card details.");
      }

      // 5. Create Booking on Success
      await _createBooking(courtId, date, startTime, endTime, paymentIntentId, brand?? '', last4??'');

    } on StripeException catch (e) {
      print('Stripe Error: $e');
       Get.snackbar("Payment Cancelled", "Payment flow was cancelled or failed.");
    } catch (e) {
      print('Error during payment/booking: $e');
      Get.snackbar("Error", "Something went wrong: $e");
    } finally {
       // FootballLoadingOverlay.hide();
    }
  }

  Future<void> _createBooking(String courtId, DateTime date, String startTime, String endTime, String paymentIntentId, String cardBrand, String cardLastDigits) async {
    try {
      String formattedDate = DateFormat('dd-MMM-yyyy').format(date); // Ensure format matches API requirement: 22-Jan-2026
      
      String formattedStartTime = _convertTimeTo24Hour(startTime);
      String formattedEndTime = _convertTimeTo24Hour(endTime);
      
      final res = await _bookingRepo.createBooking(
        courtId: courtId,
        date: formattedDate,
        startTime: formattedStartTime,
        endTime: formattedEndTime,
        paymentIntentId: paymentIntentId,
        cardBrand: cardBrand,
        cardLastDigits: cardLastDigits
      );
      
      if (res != null) {
        Get.snackbar("Success", "Booking confirmed successfully!", backgroundColor: Colors.green, colorText: Colors.white);
        getUpcomingBookings(); // Refresh list
        Get.until((route) => route.isFirst); // Go back to home or dashboard
      }
    } catch (e) {
      print("Booking creation failed: $e");
       Get.snackbar("Error", "Payment successful but booking failed. Please contact support.");
    }
  }

  Future<void> getUpcomingBookings() async {
  try {
    // FootballLoadingOverlay.show();

    final List<dynamic> res = await _bookingRepo.getAllUpcomingBookings();
    bookingsList.value = res
        .asMap()
        .entries
        .map((entry) => UpcomingBookingModel.fromJson(entry.value))
        .toList();

    print('Near by upcoming booking loaded: ${bookingsList.length}');
  } catch (e) {
    bookingsList.clear();
    print("Error in getUpcomingBookings: $e");
  } finally {
    // FootballLoadingOverlay.hide();
  }
}   




  Future<void> getCompletedBookings() async {
  try {
    // FootballLoadingOverlay.show();

    final List<dynamic> res = await _bookingRepo.getAllCompletedBookings();
    completedBookingsList.value = res
        .asMap()
        .entries
        .map((entry) => CompletedBookingModel.fromJson(entry.value))
        .toList();

    print('Near by upcoming booking loaded: ${completedBookingsList.length}');
  } catch (e) {
    completedBookingsList.clear();
    print("Error in getUpcomingBookings: $e");
  } finally {
    // FootballLoadingOverlay.hide();
  }
}  

  

  String _convertTimeTo24Hour(String timeStr) {
    try {
      // Try parsing "10:00 AM" format
      final DateTime date = DateFormat("hh:mm a").parse(timeStr);
      return DateFormat("HH:mm").format(date);
    } catch (e) {
      print("Time formatting error for $timeStr: $e");
      return timeStr;
    }
  }
}