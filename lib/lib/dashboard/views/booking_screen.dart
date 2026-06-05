import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/dashboard/views/booking_tab_details_screen.dart';
import '../../../utils/app_colors.dart';
import '../controller/booking_controller.dart';

// class BookingController extends GetxController {
//   var selectedTab = 0.obs;

//   // You should later fetch these from your backend/API
//   final RxList<Map<String, dynamic>> upcomingBookings = RxList([
//     {
//       'imageUrl': 'https://picsum.photos/seed/football/200/200',
//       'title': 'Since Ground Hockey',
//       'location': 'Greece',
//       'date': '15 June, Monday',
//       'isCompleted': false,
//     },
//     {
//       'imageUrl': 'https://picsum.photos/seed/park/200/200',
//       'title': 'Boys and Girls at Park',
//       'location': 'Agrasen Institute',
//       'date': '20 June, Friday',
//       'isCompleted': false,
//     },
//   ]);

//   final RxList<Map<String, dynamic>> completedBookings = RxList([
//     {
//       'imageUrl': 'https://picsum.photos/seed/beach/200/200',
//       'title': 'Beach Volleyball Tournament',
//       'location': 'Karachi Beach',
//       'date': '05 January, Sunday',
//       'isCompleted': true,
//     },
//     {
//       'imageUrl': 'https://picsum.photos/seed/cricket/200/200',
//       'title': 'Cricket Match - Finals',
//       'location': 'LCCA Ground',
//       'date': '12 December, Saturday',
//       'isCompleted': true,
//     },
//     {
//       'imageUrl': 'https://picsum.photos/seed/badminton/200/200',
//       'title': 'Badminton Championship',
//       'location': 'WAPDA Sports Complex',
//       'date': '18 November, Wednesday',
//       'isCompleted': true,
//     },
//   ]);
// }

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BookingController());
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xff121212) : Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              Text(
                'My Booking',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
              SizedBox(height: 24.h),

              // Custom stylish tabs
              Obx(
                () => Row(
                  children: [
                    _buildTab('Upcoming', 0, controller, isDark),
                    SizedBox(width: 32.w),
                    _buildTab('Completed', 1, controller, isDark),
                  ],
                ),
              ),

              SizedBox(height: 24.h),

              // Tab content based on selected tab
              Expanded(
                child: Obx(() {
                  if (controller.selectedTab.value == 0) {
                    // Upcoming Tab
                    if (controller.bookingsList.isEmpty) {
                      return Center(
                        child: Text(
                          'No upcoming bookings',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: isDark ? Colors.grey[400] : Colors.grey[600],
                          ),
                        ),
                      );
                    }
                    return ListView.builder(
                      itemCount: controller.bookingsList.length,
                      itemBuilder: (context, index) {
                        final booking = controller.bookingsList[index];
                        return _BookingCard(
                          imageUrl:
                  booking.court?.groundImage ?? 'https://images.unsplash.com/photo-1504450758481-7338eba7524a?q=80&w=2069&auto=format&fit=crop',
                          title: booking.court?.name ?? '',
                          location: booking.court?.groundAddress ?? '',
                          date: booking.date ?? '',
                          isDark: isDark,
                          bookingTime:
                              '${booking.startTime} - ${booking.endTime}',
                          isCompleted: false,
                          paidAmount: booking.paidAmount != null
                              ? '${booking.paidAmount} ${booking.currencySymbol ?? '\$'}'
                              : 'N/A',
                        );
                      },
                    );
                  } else {
                    // Completed Tab
                    if (controller.completedBookingsList.isEmpty) {
                      return Center(
                        child: Text(
                          'No completed bookings yet',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: isDark ? Colors.grey[400] : Colors.grey[600],
                          ),
                        ),
                      );
                    }
                    return ListView.builder(
                      itemCount: controller.completedBookingsList.length,
                      itemBuilder: (context, index) {
                        final booking = controller.completedBookingsList[index];
                        return _BookingCard(
                          imageUrl:
                     controller.completedBookingsList[index].court?.groundImage ??         'https://images.unsplash.com/photo-1504450758481-7338eba7524a?q=80&w=2069&auto=format&fit=crop',
                          title: booking.court?.name ?? '',
                          location: booking.court?.groundAddress ?? '',
                          date: booking.date ?? '',
                          isDark: isDark,
                          bookingTime:
                              '${booking.startTime} - ${booking.endTime}',
                          isCompleted: false,
                          paidAmount: booking.paidAmount != null
                              ? '${booking.paidAmount} ${booking.currencySymbol ?? '\$'}'
                              : 'N/A',
                        );
                      },
                    );
                  }
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(
    String text,
    int index,
    BookingController controller,
    bool isDark,
  ) {
    final isSelected = controller.selectedTab.value == index;

    return GestureDetector(
      onTap: () => controller.selectedTab.value = index,
      child: Column(
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: isSelected
                  ? AppColors.primary
                  : (isDark ? Colors.grey[400] : Colors.grey[600]),
            ),
          ),
          if (isSelected)
            Container(
              margin: EdgeInsets.only(top: 4.h),
              height: 3.h,
              width: 80.w,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
        ],
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String location;
  final String date;
  final String bookingTime;
  final String paidAmount;
  final bool isDark;
  final bool isCompleted;

  const _BookingCard({
    required this.imageUrl,
    required this.title,
    required this.bookingTime,
    required this.paidAmount,
    required this.location,
    required this.date,
    required this.isDark,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(
          () => BookingTabDetailsScreen(
            imageUrl: imageUrl,
            title: title,
            location: location,
            date: date,
            isCompleted: isCompleted,
            bookingTime: bookingTime,
            paidAmount: paidAmount,
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 20.h),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xff1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withOpacity(0.3)
                  : Colors.grey.withOpacity(0.12),
              blurRadius: 12.r,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(16.r),
              ),
              child: Image.network(
                imageUrl,
                width: 120.w,
                height: 120.h,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 120.w,
                    height: 120.h,
                    color: Colors.grey[300],
                    child: Icon(Icons.sports, size: 48.sp, color: Colors.grey),
                  );
                },
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          size: 16.sp,
                          color: isDark ? Colors.grey[400] : Colors.grey[700],
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            location,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: isDark
                                  ? Colors.grey[400]
                                  : Colors.grey[700],
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_rounded,
                          size: 16.sp,
                          color: isDark ? Colors.grey[400] : Colors.grey[700],
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          date,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: isDark ? Colors.grey[400] : Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
