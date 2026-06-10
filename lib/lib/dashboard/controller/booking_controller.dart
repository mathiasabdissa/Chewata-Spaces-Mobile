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

      // Show payment instructions and reference input dialog
      final result = await Get.dialog<Map<String, String>>(
        _LeulPaymentDialog(totalPrice: totalPrice),
        barrierDismissible: false,
      );

      if (result == null || result['reference'] == null || result['reference']!.isEmpty) {
        Get.snackbar("Cancelled", "Payment verification cancelled.");
        return;
      }

      final reference = result['reference']!;
      final suffix = result['suffix'];

      // Show loading while verifying
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      // Verify the payment
      final verificationResult = await _bookingRepo.verifyLeulPayment(
        reference: reference,
        amount: totalPrice,
        suffix: suffix,
      );

      // Close loading dialog
      if (Get.isDialogOpen ?? false) Get.back();

      if (verificationResult != null) {
        // Payment verified! Create the booking
        print("Payment Verified Successfully: $verificationResult");
        await _createBooking(courtId, date, startTime, endTime, reference);
      }

    } catch (e) {
      // Close loading dialog if open
      if (Get.isDialogOpen ?? false) Get.back();
      print('Error during payment/booking: $e');
      Get.snackbar("Error", "Something went wrong: $e");
    }
  }

  Future<void> _createBooking(String courtId, DateTime date, String startTime, String endTime, String leulReference) async {
    try {
      String formattedDate = DateFormat('yyyy-MM-dd').format(date); // Use standard yyyy-MM-dd
      
      String formattedStartTime = _convertTimeTo24Hour(startTime);
      String formattedEndTime = _convertTimeTo24Hour(endTime);
      
      final res = await _bookingRepo.createBooking(
        courtId: courtId,
        date: formattedDate,
        startTime: formattedStartTime,
        endTime: formattedEndTime,
        leulReference: leulReference,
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

class _LeulPaymentDialog extends StatefulWidget {
  final double totalPrice;

  const _LeulPaymentDialog({required this.totalPrice});

  @override
  State<_LeulPaymentDialog> createState() => _LeulPaymentDialogState();
}

class _LeulPaymentDialogState extends State<_LeulPaymentDialog> {
  final _referenceController = TextEditingController();
  final _suffixController = TextEditingController();
  String _selectedProvider = 'telebirr'; // Default to Telebirr

  @override
  void dispose() {
    _referenceController.dispose();
    _suffixController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Complete Payment'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Please pay ETB ${widget.totalPrice.toStringAsFixed(2)} using Telebirr or CBE and enter the reference number below.',
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedProvider,
              decoration: const InputDecoration(
                labelText: 'Payment Method',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'telebirr', child: Text('Telebirr')),
                DropdownMenuItem(value: 'cbe', child: Text('CBE (Commercial Bank of Ethiopia)')),
              ],
              onChanged: (val) {
                if (val != null) setState(() => _selectedProvider = val);
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _referenceController,
              decoration: const InputDecoration(
                labelText: 'Transaction Reference',
                hintText: 'e.g. FT253089F68Z',
                border: OutlineInputBorder(),
              ),
            ),
            if (_selectedProvider == 'cbe') ...[
              const SizedBox(height: 16),
              TextField(
                controller: _suffixController,
                decoration: const InputDecoration(
                  labelText: 'Account Suffix (CBE Only)',
                  hintText: 'e.g. 16825193',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ]
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(result: null),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_referenceController.text.trim().isEmpty) {
              Get.snackbar('Error', 'Please enter a reference number');
              return;
            }
            Get.back(result: {
              'reference': _referenceController.text.trim(),
              'suffix': _suffixController.text.trim(),
            });
          },
          child: const Text('Verify & Book'),
        ),
      ],
    );
  }
}