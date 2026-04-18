import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/home/model/popular_ground_model.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';
import '../model/ground_model.dart';
import 'add_to_card_screen.dart';
import 'booking_success_screen.dart';

class PaymentScreen extends StatefulWidget {
  final PopularGroundsModel ground;
  final DateTime selectedDate;
  final String selectedTimeSlot;
  final String bookingCode;

  const PaymentScreen({
    super.key,
    required this.ground,
    required this.selectedDate,
    required this.selectedTimeSlot,
    required this.bookingCode,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? selectedPaymentMethod;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.bgColor,
      appBar: AppBar(
        backgroundColor: colors.bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: colors.iconPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Payment', style: AppTextStyle.bold20(context)),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(20.w),
              children: [
                _buildPaymentOption(
                  context,
                  'Google pay',
                  '💳',
                  'google_pay',
                  colors,
                ),
                SizedBox(height: 16.h),
                _buildPaymentOption(
                  context,
                  'Paypal',
                  '💙',
                  'paypal',
                  colors,
                ),
                SizedBox(height: 16.h),
                _buildPaymentOption(
                  context,
                  'Cash',
                  '💵',
                  'cash',
                  colors,
                ),
                SizedBox(height: 24.h),
                GestureDetector(
                  onTap: () {
                    Get.to(
                          () => const AddCardScreen(),
                      transition: Transition.rightToLeft,
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add, color: colors.iconPrimary, size: 20.sp),
                      SizedBox(width: 8.w),
                      Text(
                        'Add new card',
                        style: AppTextStyle.regular16(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Continue Button
          Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: colors.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: GestureDetector(
              onTap: selectedPaymentMethod != null
                  ? () {
                Get.to(
                      () => const BookingSuccessScreen(),
                  transition: Transition.fadeIn,
                );
              }
                  : null,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                decoration: BoxDecoration(
                  color: selectedPaymentMethod != null
                      ? AppColors.primary
                      : colors.divider,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Center(
                  child: Text(
                    'Continue',
                    style: AppTextStyle.bold16(context).copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(
      BuildContext context,
      String title,
      String emoji,
      String value,
      AppThemeColors colors,
      ) {
    final isSelected = selectedPaymentMethod == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPaymentMethod = value;
        });
      },
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : colors.divider,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48.w,
              height: 48.w,
              decoration: BoxDecoration(
                color: colors.bgColor,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Center(
                child: Text(emoji, style: TextStyle(fontSize: 24.sp)),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Text(title, style: AppTextStyle.regular16(context)),
            ),
            Container(
              width: 24.w,
              height: 24.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primary : colors.iconSecondary,
                  width: 2,
                ),
                color: isSelected ? AppColors.primary : Colors.transparent,
              ),
              child: isSelected
                  ? Center(
                child: Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                ),
              )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

