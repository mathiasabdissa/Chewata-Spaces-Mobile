// lib/lib/home/views/ground_details_screen.dart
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

class GroundDetailsScreen extends StatefulWidget {
  final String groundId;

  const GroundDetailsScreen({
    super.key,
    required this.groundId,
  });

  @override
  State<GroundDetailsScreen> createState() => _GroundDetailsScreenState();
}

class _GroundDetailsScreenState extends State<GroundDetailsScreen> {
  final HomeController homeController = Get.find<HomeController>();
  int _currentCourtIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      homeController.getGroundDetails(widget.groundId);
    });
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

        return Stack(
          children: [
            // Scrollable Content
            CustomScrollView(
              slivers: [
                // Image Gallery
                SliverToBoxAdapter(
                  child: _buildImageHeader(context, colors, ground),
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
                            ground.name ?? 'Unknown Ground',
                            style: AppTextStyle.bold24(context),
                          ),
                          SizedBox(height: 20.h),

                          // Location
                          _buildLocationSection(context, colors, ground),

                          SizedBox(height: 24.h),

                          // Description
                          _buildDescriptionSection(context, colors, ground),

                          SizedBox(height: 24.h),
                          
                          // Courts Horizontal List
                          _buildCourtsSelection(context, colors, ground),

                          SizedBox(height: 24.h),

                          // Facilities
                          _buildFacilitiesSection(context, colors, ground),

                          SizedBox(height: 24.h),

                          // Timing & Price (Updates based on selection)
                          _buildTimingPriceSection(context, colors, ground),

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
                      final String shareText = 'Check out ${ground.name} located at ${ground.address ?? "our facilities"}! Book your slot now on Chewata Spaces: playora://ground?id=${ground.id}';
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
              child: _buildBottomBookingBar(context, colors, ground),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildImageHeader(BuildContext context, AppThemeColors colors, GroundDetailModel ground) {
    final courts = ground.courts ?? [];
    final String imageUrl = (courts.isNotEmpty && _currentCourtIndex < courts.length)
        ? (courts[_currentCourtIndex].image ?? courts[_currentCourtIndex].categoryImage ?? ground.image ?? '')
        : (ground.image ?? '');

    return Stack(
      children: [
        SizedBox(
          height: 250.h,
          width: double.infinity,
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              width: double.infinity,
              color: colors.shimmerBase,
              child: Icon(Icons.sports_soccer, size: 64.sp, color: colors.iconSecondary),
            ),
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
                  // maxLines: 2,
                  // overflow: TextOverflow.ellipsis,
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
  
  Widget _buildCourtsSelection(BuildContext context, AppThemeColors colors, GroundDetailModel ground) {
    final courts = ground.courts ?? [];
    if (courts.isEmpty) return SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Select Court', style: AppTextStyle.bold18(context)),
        SizedBox(height: 12.h),
        SizedBox(
          height: 170.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: courts.length,
            separatorBuilder: (context, index) => SizedBox(width: 12.w),
            itemBuilder: (context, index) {
              final court = courts[index];
              final isSelected = _currentCourtIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _currentCourtIndex = index;
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                  decoration: BoxDecoration(
                     border: isSelected 
                              ? Border.all(color: AppColors.primary, width: 2) 
                              : null,
                    color: colors.card,
                    borderRadius: BorderRadius.circular(12.r),
                    boxShadow: colors.cardShadow,
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 100.w,
                        height: 100.h,
                  
                        decoration: BoxDecoration(
                           border: isSelected 
                              ? Border.all(color: Colors.grey, width: 0.1) 
                              : null,
                          borderRadius: BorderRadius.circular(12.r),
                         
                          image: DecorationImage(
                            image: NetworkImage(court.image ?? court.categoryImage ?? ground.image ?? '',    ),
                          ),
                          boxShadow: colors.cardShadow,
                        ),
                        child: Column(children: [],),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        court.name ?? 'Court ${index + 1}',
                        style: isSelected 
                            ? AppTextStyle.mediumPrimary14 
                            : AppTextStyle.medium14(context),
                      ),
                    ],
                  ),
                ),
              );
            },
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

  Widget _buildTimingPriceSection(BuildContext context, AppThemeColors colors, GroundDetailModel ground) {
    // If no courts, show nothing or default
    if ((ground.courts?.isEmpty ?? true)) return SizedBox.shrink();

    final currentCourt = ground.courts![_currentCourtIndex];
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
              value: '${currentCourt.openingTime} - ${currentCourt.closingTime}',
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
                       '${NumberFormat('#,###').format(double.tryParse(currentCourt.ratePerHour ?? '') ?? 0)} ${currentCourt.currencySymbol ?? '\$'}',


              //  '\$${currentCourt.ratePerHour}',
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

  Widget _buildBottomBookingBar(BuildContext context, AppThemeColors colors, GroundDetailModel ground) {
    if ((ground.courts?.isEmpty ?? true)) return SizedBox.shrink();
    
    final currentCourt = ground.courts![_currentCourtIndex];
   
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
            // Column(
            //   mainAxisSize: MainAxisSize.min,
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   children: [
            //     Text(
            //       'Price',
            //       style: AppTextStyle.regularSecondary12(context),
            //     ),
            //     SizedBox(height: 4.h),
            //     Text(
            //       '\$${currentCourt.ratePerHour}',
            //       style: AppTextStyle.bold20(context),
            //     ),
            //   ],
            // ),
            // SizedBox(width: 24.w),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  // Map GroundDetailModel to PopularGroundsModel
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

                  // Navigate to Booking Screen
                  Get.to(() => SelectDateTimeScreen(
                      ground: pgGround,
                      courtId: currentCourt.id.toString(),
                      price: currentCourt.ratePerHour ?? '0',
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


// class _ReviewCard extends StatelessWidget {
//   final ReviewModel review;
//   final AppThemeColors colors;

//   const _ReviewCard({
//     required this.review,
//     required this.colors,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(bottom: 12.h),
//       padding: EdgeInsets.all(16.w),
//       decoration: BoxDecoration(
//         color: colors.surface,
//         borderRadius: BorderRadius.circular(16.r),
//         boxShadow: colors.cardShadow,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               CircleAvatar(
//                 radius: 20.r,
//                 backgroundImage: NetworkImage(review.userImage),
//                 onBackgroundImageError: (_, __) {},
//                 child: review.userImage.isEmpty
//                     ? Icon(Icons.person, size: 20.sp)
//                     : null,
//               ),
//               SizedBox(width: 12.w),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       review.userName,
//                       style: AppTextStyle.medium14(context),
//                     ),
//                     SizedBox(height: 2.h),
//                     Text(
//                       _formatDate(review.createdAt),
//                       style: AppTextStyle.regularSecondary12(context),
//                     ),
//                   ],
//                 ),
//               ),
//               Row(
//                 children: List.generate(
//                   5,
//                       (index) => Icon(
//                     index < review.rating
//                         ? Icons.star_rounded
//                         : Icons.star_outline_rounded,
//                     size: 14.sp,
//                     color: AppColors.warning,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 12.h),
//           Text(
//             review.comment,
//             style: AppTextStyle.regular14(context).copyWith(
//               color: colors.textSecondary,
//               height: 1.5,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _formatDate(DateTime date) {
//     final now = DateTime.now();
//     final difference = now.difference(date);

//     if (difference.inDays == 0) {
//       return 'Today';
//     } else if (difference.inDays == 1) {
//       return 'Yesterday';
//     } else if (difference.inDays < 7) {
//       return '${difference.inDays} days ago';
//     } else if (difference.inDays < 30) {
//       return '${(difference.inDays / 7).floor()} weeks ago';
//     } else {
//       return '${(difference.inDays / 30).floor()} months ago';
//     }
//   }
// }