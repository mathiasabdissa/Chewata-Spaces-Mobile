import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:play_ora/lib/home/model/court_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';
import 'ground_deatils_screen.dart';
import 'court_details_screen.dart';
import '../controller/home_controller.dart';

class CourtsViewAllScreen extends StatefulWidget {
  final List<CourtModel>? courts;
  const CourtsViewAllScreen({super.key, this.courts});

  @override
  State<CourtsViewAllScreen> createState() => _CourtsViewAllScreenState();
}

class _CourtsViewAllScreenState extends State<CourtsViewAllScreen> {
  final HomeController homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.bgColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context, colors),
            Expanded(
              child: Obx(() {
                final courts = widget.courts ?? homeController.courtsList;

                if (courts.isEmpty) {
                  return _buildEmptyState(context, colors);
                }

                return ListView.separated(
                  padding: EdgeInsets.all(20.w),
                  itemCount: courts.length,
                  separatorBuilder: (_, __) => SizedBox(height: 16.h),
                  itemBuilder: (context, index) {
                    final court = courts[index];
                    return _CourtListItemCard(
                      court: court,
                      colors: colors,
                      onTap: () => Get.to(
                        () => CourtDetailsScreen(
                          groundId: court.groundId.toString(),
                          courtId: court.id.toString(),
                        ),
                        transition: Transition.rightToLeft,
                        duration: const Duration(milliseconds: 300),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, AppThemeColors colors) {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: colors.surface,
                shape: BoxShape.circle,
                boxShadow: colors.cardShadow,
              ),
              child: Icon(
                Icons.arrow_back_ios_rounded,
                size: 16.sp,
                color: colors.iconPrimary,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Text(
            'All Courts',
            style: AppTextStyle.bold20(context),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, AppThemeColors colors) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.sports_soccer,
            size: 64.sp,
            color: colors.iconSecondary,
          ),
          SizedBox(height: 16.h),
          Text(
            'No courts available',
            style: AppTextStyle.regularSecondary16(context),
          ),
        ],
      ),
    );
  }
}

class _CourtListItemCard extends StatelessWidget {
  final CourtModel court;
  final AppThemeColors colors;
  final VoidCallback onTap;

  const _CourtListItemCard({
    required this.court,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: colors.cardShadow,
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Image.network(
                court.image ?? court.groundImage ?? '',
                width: 90.w,
                height: 90.w,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 90.w,
                    height: 90.w,
                    color: colors.shimmerBase,
                    child: Icon(
                      Icons.sports_soccer,
                      size: 32.sp,
                      color: colors.iconSecondary,
                    ),
                  );
                },
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    court.name ?? '',
                    style: AppTextStyle.bold16(context),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    court.groundName ?? '',
                    style: AppTextStyle.medium12(context).copyWith(color: AppColors.primary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        size: 12.sp,
                        color: colors.iconSecondary,
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          court.groundAddress ?? '',
                          style: AppTextStyle.regularSecondary12(context),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${NumberFormat('#,###').format(double.tryParse(court.ratePerHour ?? '0') ?? 0)} ${court.currencySymbol ?? '\$'}/hr',
                        style: AppTextStyle.boldPrimary14,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
