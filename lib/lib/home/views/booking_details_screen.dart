import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/home/model/popular_ground_model.dart';
import 'package:play_ora/lib/home/views/payment_screen.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';
import '../model/ground_model.dart';

class BookingDetailsScreen extends StatelessWidget {
  final PopularGroundsModel ground;
  final DateTime selectedDate;
  final String selectedTimeSlot;

  const BookingDetailsScreen({
    super.key,
    required this.ground,
    required this.selectedDate,
    required this.selectedTimeSlot,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final bookingCode = 'GR${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

    return Scaffold(
      backgroundColor: colors.bgColor,
      appBar: AppBar(
        backgroundColor: colors.bgColor,
        elevation: 0,
        surfaceTintColor: colors.bgColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: colors.iconPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Booking details', style: AppTextStyle.bold20(context)),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Ground Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16.r),
                    child: Image.network(
                      ground.imageUrl,
                      height: 200.h,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 200.h,
                          color: colors.shimmerBase,
                          child: Icon(
                            Icons.sports_soccer,
                            size: 48.sp,
                            color: colors.iconSecondary,
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 20.h),

                  // Ground Name
                  Text(ground.courts?[0].name ?? '', style: AppTextStyle.bold20(context)),
                  SizedBox(height: 8.h),

                  // Location
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        size: 20.sp,
                        color: colors.iconSecondary,
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        ground.location,
                        style: AppTextStyle.regularSecondary14(context),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),

                  // Facilities
                  Text('Facilities', style: AppTextStyle.bold20(context)),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      _buildFacilityItem(context, '🅿️', 'Parking', colors),
                      SizedBox(width: 6.w),
                      _buildFacilityItem(context, '🚾', 'Cafeteria', colors),
                      SizedBox(width: 6.w),
                      _buildFacilityItem(context, '⏰', 'Waiting area', colors),
                      SizedBox(width: 6.w),
                      _buildFacilityItem(context, '🏪', 'Changing room', colors),
                    ],
                  ),
                  SizedBox(height: 24.h),

                  // Booking Info
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      children: [
                        _buildInfoRow(context, 'Ground', 'Ground 01', colors),
                        Divider(height: 24.h, color: colors.divider),
                        _buildInfoRow(context, 'Booking Code', bookingCode, colors),
                        Divider(height: 24.h, color: colors.divider),
                        _buildInfoRow(
                          context,
                          'Date',
                          '${_getWeekDay(selectedDate.weekday)} ${selectedDate.day} ${_getMonthName(selectedDate.month)}',
                          colors,
                        ),
                        Divider(height: 24.h, color: colors.divider),
                        _buildInfoRow(context, 'Time', selectedTimeSlot, colors),
                        Divider(height: 24.h, color: colors.divider),
                        _buildInfoRow(
                          context,
                          'Total',
                          '${ground.pricePerHour.toStringAsFixed(2)} ${ground.currencySymbol}',
                          colors,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Proceed Button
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
              onTap: () {
                Get.to(
                      () => PaymentScreen(
                    ground: ground,
                    selectedDate: selectedDate,
                    selectedTimeSlot: selectedTimeSlot,
                    bookingCode: bookingCode,
                  ),
                  transition: Transition.rightToLeft,
                );
              },
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Center(
                  child: Text(
                    'Proceed to payment',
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

  Widget _buildFacilityItem(
      BuildContext context,
      String emoji,
      String label,
      AppThemeColors colors,
      ) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Text(emoji, style: TextStyle(fontSize: 24.sp)),
          SizedBox(height: 4.h),
          Text(
            label,
            style: AppTextStyle.regular10(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
      BuildContext context,
      String label,
      String value,
      AppThemeColors colors,
      ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyle.regularSecondary14(context)),
        Text(
          value,
          style: AppTextStyle.bold14(context),
        ),
      ],
    );
  }

  String _getMonthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return months[month - 1];
  }

  String _getWeekDay(int weekday) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[weekday - 1];
  }
}
