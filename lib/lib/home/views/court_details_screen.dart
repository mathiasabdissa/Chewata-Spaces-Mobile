// lib/lib/home/views/court_details_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:play_ora/lib/home/controller/home_controller.dart';
import 'package:play_ora/lib/home/model/ground_detail.dart';
import 'package:play_ora/lib/home/model/popular_ground_model.dart' as pg;
import 'package:play_ora/lib/home/views/selcect_date_time_screen.dart';
import 'package:share_plus/share_plus.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';

class CourtDetailsScreen extends StatefulWidget {
  final String groundId;
  final String courtId;

  const CourtDetailsScreen({
    super.key,
    required this.groundId,
    required this.courtId,
  });

  @override
  State<CourtDetailsScreen> createState() => _CourtDetailsScreenState();
}

class _CourtDetailsScreenState extends State<CourtDetailsScreen> {
  final HomeController homeController = Get.find<HomeController>();
  final PageController _pageController = PageController();
  int _currentImageIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      homeController.getGroundDetails(widget.groundId);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.bgColor,
      body: Obx(() {
        final ground = homeController.groundDetailsList.value;
        if (ground.id == null) {
          return Center(child: CircularProgressIndicator(color: AppColors.primary));
        }

        final courts = ground.courts ?? [];
        final courtIndex = courts.indexWhere((c) => c.id.toString() == widget.courtId);
        if (courtIndex == -1) {
          return Center(child: Text('Court not found', style: AppTextStyle.regularSecondary16(context)));
        }
        
        final court = courts[courtIndex];
        final String courtName = court.name ?? ground.name ?? 'Unknown Court';

        return Stack(
          children: [
            // Scrollable Content
            CustomScrollView(
              slivers: [
                // Image Gallery
                SliverToBoxAdapter(
                  child: _buildImageHeader(context, colors, ground, court),
                ),

                // Details Content
                SliverToBoxAdapter(
                  child: Container(
                    decoration: BoxDecoration(
                      color: colors.bgColor,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24.r),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title 
                          Text(
                            courtName,
                            style: AppTextStyle.bold24(context),
                          ),
                          SizedBox(height: 20.h),

                          // Location
                          _buildLocationSection(context, colors, ground),

                          SizedBox(height: 24.h),

                          // Description
                          _buildDescriptionSection(context, colors, ground),

                          SizedBox(height: 24.h),

                          // Facilities
                          _buildFacilitiesSection(context, colors, ground),

                          SizedBox(height: 24.h),

                          // Timing & Price
                          _buildTimingPriceSection(context, colors, court),

                          SizedBox(height: 150.h), // Space for bottom button
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

             // Back Button
            Positioned(
              top: MediaQuery.of(context).padding.top + 10.h,
              left: 20.w,
              child: _buildBackButton(colors),
            ),

            // Share & Favorite Buttons
            Positioned(
              top: MediaQuery.of(context).padding.top + 10.h,
              right: 20.w,
              child: Row(
                children: [
                  _buildIconButton(
                    icon: Icons.share_outlined,
                    colors: colors,
                    onTap: () {
                      final String shareText = 'Check out $courtName at ${ground.name} located at ${ground.address ?? "our facilities"}! Book your slot now on Chewata Spaces: playora://court?groundId=${ground.id}&courtId=${court.id}';
                      Share.share(shareText);
                    },
                  ),
                ],
              ),
            ),

            // Bottom Book Button
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: _buildBottomBookingBar(context, colors, ground, court),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildImageHeader(BuildContext context, AppThemeColors colors, GroundDetailModel ground, Courts court) {
    final List<String> imageUrls = [];
    if (court.images != null && court.images!.isNotEmpty) {
      imageUrls.addAll(court.images!);
    } else {
      final String fallbackUrl = court.image ?? court.categoryImage ?? ground.image ?? '';
      if (fallbackUrl.isNotEmpty) {
        imageUrls.add(fallbackUrl);
      }
    }

    if (imageUrls.isEmpty) {
      return SizedBox(
        height: 250.h,
        width: double.infinity,
        child: Container(
          color: colors.shimmerBase,
          child: Icon(Icons.sports_soccer, size: 64.sp, color: colors.iconSecondary),
        ),
      );
    }

    return Stack(
      children: [
        SizedBox(
          height: 250.h,
          width: double.infinity,
          child: PageView.builder(
            controller: _pageController,
            itemCount: imageUrls.length,
            onPageChanged: (index) {
              setState(() {
                _currentImageIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return Image.network(
                imageUrls[index],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: double.infinity,
                  color: colors.shimmerBase,
                  child: Icon(Icons.sports_soccer, size: 64.sp, color: colors.iconSecondary),
                ),
              );
            },
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.4),
                    Colors.transparent,
                    Colors.transparent,
                    Colors.black.withOpacity(0.45),
                  ],
                  stops: const [0.0, 0.25, 0.75, 1.0],
                ),
              ),
            ),
          ),
        ),
        if (imageUrls.length > 1)
          Positioned(
            bottom: 20.h,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                imageUrls.length,
                (index) => Container(
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  width: _currentImageIndex == index ? 12.w : 6.w,
                  height: 6.h,
                  decoration: BoxDecoration(
                    color: _currentImageIndex == index
                        ? AppColors.primary
                        : Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(3.r),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildBackButton(AppThemeColors colors) {
    return GestureDetector(
      onTap: () => Get.back(),
      child: Container(
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          color: colors.surface.withOpacity(0.9),
          shape: BoxShape.circle,
          boxShadow: colors.cardShadow,
        ),
        child: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 20.sp,
          color: colors.iconPrimary,
        ),
      ),
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    required AppThemeColors colors,
    Color? iconColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          color: colors.surface.withOpacity(0.9),
          shape: BoxShape.circle,
          boxShadow: colors.cardShadow,
        ),
        child: Icon(
          icon,
          size: 20.sp,
          color: iconColor ?? colors.iconPrimary,
        ),
      ),
    );
  }

  Widget _buildLocationSection(BuildContext context, AppThemeColors colors, GroundDetailModel ground) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: colors.cardShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.location_on_rounded,
              size: 24.sp,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ground.name ?? '',
                  style: AppTextStyle.bold16(context),
                ),
                SizedBox(height: 4.h),
                Text(
                  ground.address ?? 'No address available',
                  style: AppTextStyle.regularSecondary12(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection(BuildContext context, AppThemeColors colors, GroundDetailModel ground) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Description', style: AppTextStyle.bold18(context)),
        SizedBox(height: 12.h),
        Text(
          ground.description ?? 'No description available.',
          style: AppTextStyle.regular14(context).copyWith(
            height: 1.6,
            color: colors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildFacilitiesSection(BuildContext context, AppThemeColors colors, GroundDetailModel ground) {
    final activeFacilities = <String>[];
    
    if (ground.parkingAvailable == true) activeFacilities.add('Parking');
    if (ground.cameraAllowed == true) activeFacilities.add('Camera Allowed');
    if (ground.waitingArea == true) activeFacilities.add('Waiting Area');
    if (ground.changingRoom == true) activeFacilities.add('Changing Room');
    if (ground.securityLocker == true) activeFacilities.add('Lockers');

    if (activeFacilities.isEmpty) return SizedBox.shrink();

    final facilityIcons = {
      'Parking': Icons.local_parking_rounded,
      'Camera Allowed': Icons.videocam_rounded,
      'Waiting Area': Icons.chair_rounded,
      'Changing Room': Icons.checkroom_rounded,
      'Lockers': Icons.lock_rounded,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Facilities', style: AppTextStyle.bold18(context)),
        SizedBox(height: 12.h),
        Wrap(
          spacing: 12.w,
          runSpacing: 12.h,
          children: activeFacilities.map((facility) {
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    facilityIcons[facility] ?? Icons.check_circle_rounded,
                    size: 16.sp,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    facility,
                    style: AppTextStyle.medium12(context).copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildTimingPriceSection(BuildContext context, AppThemeColors colors, Courts court) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: colors.cardShadow,
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildInfoItem(
              context: context,
              colors: colors,
              icon: Icons.access_time_rounded,
              title: 'Open Hours',
              value: '${court.openingTime} - ${court.closingTime}',
            ),
          ),
          Container(
            width: 1,
            height: 50.h,
            color: colors.divider,
          ),
          Expanded(
            child: _buildInfoItem(
              context: context,
              colors: colors,
              icon: Icons.attach_money_rounded,
              title: 'Price per Hour',
              value:
                  '${NumberFormat('#,###').format(double.tryParse(court.ratePerHour ?? '') ?? 0)} ${court.currencySymbol ?? '\$'}',
              isPrimary: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem({
    required BuildContext context,
    required AppThemeColors colors,
    required IconData icon,
    required String title,
    required String value,
    bool isPrimary = false,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          size: 24.sp,
          color: isPrimary ? AppColors.primary : colors.iconSecondary,
        ),
        SizedBox(height: 8.h),
        Text(
          title,
          style: AppTextStyle.regularSecondary12(context),
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: isPrimary
              ? AppTextStyle.boldPrimary14
              : AppTextStyle.bold14(context),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildBottomBookingBar(BuildContext context, AppThemeColors colors, GroundDetailModel ground, Courts court) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  List<pg.Courts> pgCourts = [];
                  if (ground.courts != null) {
                    pgCourts = ground.courts!.map((c) => pg.Courts(
                      id: c.id,
                      name: c.name,
                      categoryId: c.categoryId,
                      categoryName: c.categoryName,
                      categoryImage: c.categoryImage,
                      ratePerHour: c.ratePerHour,
                      openingTime: c.openingTime,
                      closingTime: c.closingTime,
                      currencySymbol: c.currencySymbol
                    )).toList();
                  }

                  final pgGround = pg.PopularGroundsModel(
                    id: ground.id,
                    name: ground.name,
                    address: ground.address,
                    latitude: ground.latitude,
                    longitude: ground.longitude,
                    image: ground.image,
                    courts: pgCourts,
                  );

                  Get.to(() => SelectDateTimeScreen(
                    ground: pgGround,
                    courtId: court.id.toString(),
                    price: court.ratePerHour ?? '0',
                  ));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                ),
                child: Text(
                  'Book Now',
                  style: AppTextStyle.boldWhite16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
