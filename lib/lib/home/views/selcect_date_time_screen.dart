// lib/lib/booking/views/select_date_time_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/home/model/popular_ground_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';
 
import '../../dashboard/controller/booking_controller.dart';
import '../../dashboard/model/available_slot_model.dart';
import 'package:intl/intl.dart';

class SelectDateTimeScreen extends StatefulWidget {
  final PopularGroundsModel ground;
  final String? courtId; // Optional if passing specifically
  final String? price; // Optional override

  const SelectDateTimeScreen({
    super.key, 
    required this.ground,
    this.courtId,
    this.price
  });

  @override
  State<SelectDateTimeScreen> createState() => _SelectDateTimeScreenState();
}

class _SelectDateTimeScreenState extends State<SelectDateTimeScreen> {
  final BookingController controller = Get.put(BookingController());
  DateTime selectedDate = DateTime.now();
  List<Slot> selectedSlots = []; // Changed to list for multiple selection
  
  @override
  void initState() {
    super.initState();
    // Fetch slots for initial date
    WidgetsBinding.instance.addPostFrameCallback((_) {
       _fetchSlots();
    });
  }

  void _fetchSlots() {
    final dateStr = DateFormat('yyyy-MM-dd').format(selectedDate);
    // Use widget.courtId if provided, else fallback or use ground ID
    // Logic depends on how courts are structured. If ground has multiple courts, we need specific court ID.
    // If passed from GroundDetails, use that.
    String idToUse = widget.courtId ?? widget.ground.id.toString(); 
    controller.getSlots(dateStr, idToUse);
    setState(() {
      selectedSlots.clear();
    });
  }

  void _onSlotTap(Slot slot) {
    setState(() {
      if (selectedSlots.isEmpty) {
        selectedSlots.add(slot);
      } else {
        if (selectedSlots.contains(slot)) {
            // Deselect: If tapping an already selected slot
            // Logic: reset selection or remove just this one? 
            // Better UX: If tap inside range, maybe just reset to that single slot or clear all
            selectedSlots.clear(); 
            selectedSlots.add(slot);
        } else {
            // New tap. Try to form a range.
            // Find all slots between currently selected and new slot
            // Ensure they are all available.
            
            // 1. Get all available slots from controller
            final allSlots = controller.availableSlots;
            
            // 2. Find index of current start/end and new slot
            // Since we might have disjoint selections (bad), let's assume we want contiguous.
            // We take the existing selection's min index and max index.
            
            int newSlotIndex = allSlots.indexOf(slot);
            if (newSlotIndex == -1) return; // Should not happen
            
            // Simple range logic: 
            // If new slot is AFTER the last selected slot, try to fill gap.
            // If new slot is BEFORE the first selected slot, try to fill gap.
            
            int firstSelectedIndex = allSlots.indexOf(selectedSlots.first);
            int lastSelectedIndex = allSlots.indexOf(selectedSlots.last);
            
            int startRange = newSlotIndex < firstSelectedIndex ? newSlotIndex : firstSelectedIndex;
            int endRange = newSlotIndex > lastSelectedIndex ? newSlotIndex : lastSelectedIndex;
            
            // Verify continuity
            bool isRangeAvailable = true;
            List<Slot> potentialRange = [];
            
            for (int i = startRange; i <= endRange; i++) {
                if (allSlots[i].available == false) {
                    isRangeAvailable = false;
                    break;
                }
                potentialRange.add(allSlots[i]);
            }
            
            if (isRangeAvailable) {
                selectedSlots = potentialRange;
            } else {
                // Cannot form range, just select the new one
                 selectedSlots.clear(); 
                 selectedSlots.add(slot);
                 Get.snackbar("Unavailable", "Some slots in between are not available.", snackPosition: SnackPosition.BOTTOM);
            }
        }
      }
    });
  }
  
  double get _totalPrice {
      double rate = double.tryParse(widget.price ?? widget.ground.pricePerHour.toString()) ?? 0.0;
      return selectedSlots.length * rate;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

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
        title: Text('Select date & time', style: AppTextStyle.bold20(context)),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Calendar Header
                  _buildCalendarHeader(colors),
                  SizedBox(height: 20.h),

                  // Calendar
                  _buildCalendar(colors),
                  SizedBox(height: 32.h),

                  // Time Slots
                  Text('Select time', style: AppTextStyle.bold20(context)),
                  SizedBox(height: 16.h),
                  _buildTimeSlots(colors),
                ],
              ),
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
              onTap: selectedSlots.isNotEmpty
                  ? () {
                      controller.processPaymentAndBooking(
                        ground: widget.ground,
                        date: selectedDate,
                        startTime: selectedSlots.first.startTime ?? '',
                        endTime: selectedSlots.last.endTime ?? '',
                        totalPrice: _totalPrice,
                        courtId: widget.courtId ?? widget.ground.id.toString()
                      );
                  }
                  : null,
              child: Row(
                children: [
                    Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total Price',
                  style: AppTextStyle.regularSecondary12(context),
                ),
                SizedBox(height: 4.h),
                Text(
                    '${_totalPrice.toStringAsFixed(0)} ${widget.ground.currencySymbol}',
                  style: AppTextStyle.bold20(context),
                ),
              ],
            ),
            SizedBox(width: 24.w),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      decoration: BoxDecoration(
                        color: selectedSlots.isNotEmpty
                            ? AppColors.primary
                            : colors.divider,
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Confirm Booking',
                              style: AppTextStyle.bold16(context).copyWith(
                                color: Colors.white,
                              ),
                            ),
                            //  if (selectedSlots.isNotEmpty) ...[
                            //     SizedBox(width: 8.w),
                            //     Container(
                            //         padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                            //         decoration: BoxDecoration(
                            //             color: Colors.white.withOpacity(0.2),
                            //             borderRadius: BorderRadius.circular(4.r)
                            //         ),
                            //         child: Text(
                            //           '\$${_totalPrice.toStringAsFixed(0)}',
                            //           style: AppTextStyle.bold16(context).copyWith(color: Colors.white),
                            //         ),
                            //     )
                            //  ]
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
       ), ],
      ),
    );
  }

  Widget _buildCalendarHeader(AppThemeColors colors) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '${_getMonthName(selectedDate.month)} ${selectedDate.year}',
          style: AppTextStyle.bold20(context),
        ),
        Row(
          children: [
            IconButton(
              icon: Icon(Icons.calendar_today, color: colors.iconPrimary),
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (picked != null) {
                  setState(() {
                    selectedDate = picked;
                  });
                  _fetchSlots();
                }
              },
            ),
            IconButton(
              icon: Icon(Icons.chevron_left, color: colors.iconPrimary),
              onPressed: () {
                setState(() {
                  selectedDate = DateTime(
                    selectedDate.year,
                    selectedDate.month - 1,
                  );
                });
                _fetchSlots();
              },
            ),
            IconButton(
              icon: Icon(Icons.chevron_right, color: colors.iconPrimary),
              onPressed: () {
                setState(() {
                  selectedDate = DateTime(
                    selectedDate.year,
                    selectedDate.month + 1,
                  );
                });
                _fetchSlots();
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCalendar(AppThemeColors colors) {
    final daysInMonth = DateTime(
      selectedDate.year,
      selectedDate.month + 1,
      0,
    ).day;

    final firstDayOfMonth = DateTime(
      selectedDate.year,
      selectedDate.month,
      1,
    ).weekday;

    return Column(
      children: [
        // Week days header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
              .map((day) => SizedBox(
            width: 40.w,
            child: Center(
              child: Text(
                day,
                style: AppTextStyle.bold14(context),
              ),
            ),
          ))
              .toList(),
        ),
        SizedBox(height: 16.h),

        // Calendar grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 8.h,
            crossAxisSpacing: 8.w,
          ),
          itemCount: daysInMonth + (firstDayOfMonth - 1),
          itemBuilder: (context, index) {
            if (index < firstDayOfMonth - 1) {
              return const SizedBox();
            }

            final day = index - (firstDayOfMonth - 2);
            final date = DateTime(selectedDate.year, selectedDate.month, day);
            final isSelected = selectedDate.day == day;
            final isPast = date.isBefore(
              DateTime.now().subtract(const Duration(days: 1)),
            );

            return GestureDetector(
              onTap: isPast
                  ? null
                  : () {
                setState(() {
                  selectedDate = date;
                });
                _fetchSlots();
              },
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    day.toString(),
                    style: AppTextStyle.regular14(context).copyWith(
                      color: isPast
                          ? colors.textSecondary.withOpacity(0.3)
                          : isSelected
                          ? Colors.white
                          : colors.textPrimary,
                      fontWeight:
                      isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTimeSlots(AppThemeColors colors) {
    return Obx(() {
       if (controller.availableSlots.isEmpty) {
         return Center(child: Text("No slots available", style: AppTextStyle.regular14(context)));
       }
       
       return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 2.1,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
        ),
        itemCount: controller.availableSlots.length,
        itemBuilder: (context, index) {
          final slot = controller.availableSlots[index];
          final isSelected = selectedSlots.contains(slot);
          final isAvailable = slot.available ?? false;

          return GestureDetector(
            onTap: isAvailable ? () => _onSlotTap(slot) : null,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withOpacity(0.1)
                    : isAvailable ? colors.surface : colors.divider.withOpacity(0.5),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isSelected 
                     ? AppColors.primary 
                     : isAvailable ? colors.divider : Colors.transparent,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Center(
                child: Text(
                  '${slot.startTime} - ${slot.endTime}',
                  style: AppTextStyle.regular12(context).copyWith(
                    color: isSelected 
                       ? AppColors.primary 
                       : isAvailable ? colors.textPrimary : colors.textSecondary.withOpacity(0.5),
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        },
      );
    });
  }

  String _getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return months[month - 1];
  }
}
