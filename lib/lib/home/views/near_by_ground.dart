// lib/lib/home/views/popular_grounds_view_all_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:play_ora/lib/home/model/nearBy_ground_model.dart';
import 'package:play_ora/lib/home/model/popular_ground_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';
import 'ground_deatils_screen.dart'; 
import '../controller/home_controller.dart';

class NearByGroundsViewAllScreen extends StatefulWidget {
  List<NearbyGroundModel>? ground;
    NearByGroundsViewAllScreen({super.key, this.ground});

  @override
  State<NearByGroundsViewAllScreen> createState() =>
      _NearByGroundsViewAllScreenState();
}

class _NearByGroundsViewAllScreenState
    extends State<NearByGroundsViewAllScreen> {
  final HomeController homeController = Get.find<HomeController>();
  // String _selectedFilter = 'All';
  // final List<String> _filters = [
  //   'All',
  //   'Popular',
  //   'Nearest',
  //   // 'Top Rated',
  //   'Lowest Price',
  // ];
  double _getPrice(dynamic ground) {
    if (ground is PopularGroundsModel) return ground.pricePerHour;
    // NearByGroundModel doesn't have price, return 0.0 or handle as 'Free/Unknown'
    return 0.0;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.bgColor,
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar
            _buildAppBar(context, colors),

            // Filter Chips
            // _buildFilterChips(context, colors),

            // Grounds List
            Expanded(
              child: Obx(() {
                // FIX: Remove the argument here
                final grounds = widget.ground ?? [];

                if (grounds.isEmpty) {
                  return _buildEmptyState(context, colors);
                }

                return ListView.separated(
                  padding: EdgeInsets.all(20.w),
                  itemCount: grounds.length,
                  separatorBuilder: (_, __) => SizedBox(height: 16.h),
                  itemBuilder: (context, index) {
                    final ground = grounds[index];
                    return _GroundCard(
                      ground:
                          ground, // Ensure _GroundCard accepts 'dynamic' or a shared model
                      colors: colors,
                      onTap: () => Get.to(
                        () => GroundDetailsScreen(groundId: ground.id.toString()),
                        transition: Transition.rightToLeft,
                        duration: const Duration(milliseconds: 300),
                      ),
                      onFavorite: () {
                        _showFavoriteSnackbar(
                          context,
                          ground.name ?? '',
                          colors,
                        );
                      },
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

  // List<dynamic> _getFilteredGrounds() {
  //   List<dynamic> grounds = [];

  //   switch (_selectedFilter) {
  //     case 'Popular':
  //       grounds = List.from(homeController.popularGroundsList);
  //       break;

  //     case 'Nearest':
  //       grounds = List.from(homeController.nearByGroundsList);
  //       break;

  //     case 'All':
  //       // Merge lists and remove duplicates safely
  //       final combined = <dynamic>[];
  //       // Add Popular grounds first
  //       combined.addAll(homeController.popularGroundsList);
  //       // Add Nearby grounds, avoiding duplicates by ID
  //       for (var ground in homeController.nearByGroundsList) {
  //         // Check if this ground ID is already in the combined list
  //         bool exists = combined.any((element) => element.id == ground.id);
  //         if (!exists) {
  //           combined.add(ground);
  //         }
  //       }
  //       grounds = combined;
  //       break;

  //     case 'Lowest Price':
  //       grounds = [
  //         ...homeController.popularGroundsList,
  //         // ...homeController.nearByGroundsList,
  //       ];
  //       grounds.sort((a, b) {
  //         double priceA = _getPrice(a);
  //         double priceB = _getPrice(b);
  //         return priceA.compareTo(priceB);
  //       });
  //       break;

  //     case 'Top Rated':
  //       grounds = [
  //         ...homeController.popularGroundsList,
  //         ...homeController.nearByGroundsList,
  //       ];
  //       // Sort using dynamic casting for rating
  //       grounds.sort(
  //         (a, b) => ((b as dynamic).rating ?? 0).compareTo(
  //           (a as dynamic).rating ?? 0,
  //         ),
  //       );
  //       break;

  //     default:
  //       grounds = List.from(homeController.popularGroundsList);
  //   }

  //   return grounds;
  // }

  void _showFavoriteSnackbar(
    BuildContext context,
    String name,
    AppThemeColors colors,
  ) {
    Get.snackbar(
      'Added to Favorites',
      '$name has been added to your favorites',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: colors.surface,
      colorText: colors.textPrimary,
      margin: EdgeInsets.all(16.w),
      borderRadius: 12.r,
      duration: const Duration(seconds: 2),
      icon: Icon(Icons.favorite, color: AppColors.error),
    );
  }

  Widget _buildAppBar(BuildContext context, AppThemeColors colors) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: colors.cardShadow,
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 20.sp,
                color: colors.iconPrimary,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('All Grounds', style: AppTextStyle.bold20(context)),
                Obx(() {
                  final count = widget.ground?.length ?? 0;
                  return Text(
                    '$count grounds available',
                    style: AppTextStyle.regularSecondary12(context),
                  );
                }),
              ],
            ),
          ),
          // filter and sort buttons
          // GestureDetector(
          //   onTap: () => _showSortBottomSheet(context, colors),
          //   child: Container(
          //     padding: EdgeInsets.all(10.r),
          //     decoration: BoxDecoration(
          //       color: colors.surface,
          //       borderRadius: BorderRadius.circular(12.r),
          //       boxShadow: colors.cardShadow,
          //     ),
          //     child: Icon(
          //       Icons.sort_rounded,
          //       size: 20.sp,
          //       color: colors.iconPrimary,
          //     ),
          //   ),
          // ),
          // SizedBox(width: 12.w),
          // GestureDetector(
          //   onTap: () => _showFilterBottomSheet(context, colors),
          //   child: Container(
          //     padding: EdgeInsets.all(10.r),
          //     decoration: BoxDecoration(
          //       color: AppColors.primary,
          //       borderRadius: BorderRadius.circular(12.r),
          //     ),
          //     child: Icon(
          //       Icons.tune_rounded,
          //       size: 20.sp,
          //       color: Colors.white,
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }

  // Widget _buildFilterChips(BuildContext context, AppThemeColors colors) {
  //   return Container(
  //     height: 44.h,
  //     margin: EdgeInsets.only(bottom: 8.h),
  //     child: ListView.separated(
  //       padding: EdgeInsets.symmetric(horizontal: 20.w),
  //       scrollDirection: Axis.horizontal,
  //       itemCount: _filters.length,
  //       separatorBuilder: (_, __) => SizedBox(width: 10.w),
  //       itemBuilder: (context, index) {
  //         final filter = _filters[index];
  //         final isSelected = _selectedFilter == filter;

  //         return GestureDetector(
  //           onTap: () {
  //             setState(() {
  //               _selectedFilter = filter;
  //             });
  //           },
  //           child: AnimatedContainer(
  //             duration: const Duration(milliseconds: 200),
  //             padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
  //             decoration: BoxDecoration(
  //               color: isSelected ? AppColors.primary : colors.surface,
  //               borderRadius: BorderRadius.circular(22.r),
  //               border: Border.all(
  //                 color: isSelected ? AppColors.primary : colors.divider,
  //               ),
  //               boxShadow: isSelected
  //                   ? [
  //                       BoxShadow(
  //                         color: AppColors.primary.withOpacity(0.3),
  //                         blurRadius: 8,
  //                         offset: const Offset(0, 4),
  //                       ),
  //                     ]
  //                   : colors.cardShadow,
  //             ),
  //             child: Text(
  //               filter,
  //               style: TextStyle(
  //                 fontSize: 14.sp,
  //                 fontWeight: FontWeight.w500,
  //                 color: isSelected ? Colors.white : colors.textPrimary,
  //               ),
  //             ),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }

  Widget _buildEmptyState(BuildContext context, AppThemeColors colors) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.sports_soccer_outlined,
            size: 80.sp,
            color: colors.iconSecondary,
          ),
          SizedBox(height: 16.h),
          Text('No grounds found', style: AppTextStyle.bold18(context)),
          SizedBox(height: 8.h),
          Text(
            'Try adjusting your filters',
            style: AppTextStyle.regularSecondary14(context),
          ),
        ],
      ),
    );
  }

  void _showSortBottomSheet(BuildContext context, AppThemeColors colors) {
    showModalBottomSheet(
      context: context,
      backgroundColor: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: colors.divider,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Text('Sort By', style: AppTextStyle.bold20(context)),
            SizedBox(height: 16.h),
            _buildSortOption(context, colors, 'Relevance', Icons.auto_awesome),
            _buildSortOption(
              context,
              colors,
              'Price: Low to High',
              Icons.arrow_upward,
            ),
            _buildSortOption(
              context,
              colors,
              'Price: High to Low',
              Icons.arrow_downward,
            ),
            _buildSortOption(context, colors, 'Rating', Icons.star_outline),
            _buildSortOption(
              context,
              colors,
              'Distance',
              Icons.location_on_outlined,
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildSortOption(
    BuildContext context,
    AppThemeColors colors,
    String title,
    IconData icon,
  ) {
    return ListTile(
      onTap: () => Navigator.pop(context),
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title, style: AppTextStyle.medium16(context)),
      trailing: Icon(Icons.chevron_right, color: colors.iconSecondary),
      contentPadding: EdgeInsets.zero,
    );
  }

  void _showFilterBottomSheet(BuildContext context, AppThemeColors colors) {
    showModalBottomSheet(
      context: context,
      backgroundColor: colors.surface,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) => Container(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: colors.divider,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Filters', style: AppTextStyle.bold20(context)),
                  TextButton(
                    onPressed: () {},
                    child: Text('Reset', style: AppTextStyle.mediumPrimary14),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              Text('Price Range', style: AppTextStyle.bold16(context)),
              SizedBox(height: 12.h),
              RangeSlider(
                values: const RangeValues(20, 80),
                min: 0,
                max: 100,
                divisions: 10,
                activeColor: AppColors.primary,
                inactiveColor: colors.divider,
                onChanged: (values) {},
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('\$0', style: AppTextStyle.regularSecondary14(context)),
                  Text(
                    '\$100',
                    style: AppTextStyle.regularSecondary14(context),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              Text('Sports', style: AppTextStyle.bold16(context)),
              SizedBox(height: 12.h),
              Wrap(
                spacing: 10.w,
                runSpacing: 10.h,
                children: homeController.categoriesList.take(6).map((category) {
                  return FilterChip(
                    label: Text('${category.id} ${category.name}'),
                    selected: false,
                    onSelected: (selected) {},
                    backgroundColor: colors.surface,
                    selectedColor: AppColors.primary.withOpacity(0.2),
                    checkmarkColor: AppColors.primary,
                    side: BorderSide(color: colors.divider),
                  );
                }).toList(),
              ),
              SizedBox(height: 24.h),
              Text('Facilities', style: AppTextStyle.bold16(context)),
              SizedBox(height: 12.h),
              Wrap(
                spacing: 10.w,
                runSpacing: 10.h,
                children:
                    ['Parking', 'Shower', 'Cafeteria', 'Floodlights', 'AC'].map(
                      (facility) {
                        return FilterChip(
                          label: Text(facility),
                          selected: false,
                          onSelected: (selected) {},
                          backgroundColor: colors.surface,
                          selectedColor: AppColors.primary.withOpacity(0.2),
                          checkmarkColor: AppColors.primary,
                          side: BorderSide(color: colors.divider),
                        );
                      },
                    ).toList(),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  child: Text('Apply Filters', style: AppTextStyle.boldWhite16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GroundCard extends StatelessWidget {
  final dynamic ground;
  final AppThemeColors colors;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  const _GroundCard({
    required this.ground,
    required this.colors,
    required this.onTap,
    required this.onFavorite,
  });
  // Safe way to get sports list regardless of the model type
  // Update these helpers in your View class
  // Safe way to get sports list
  List<String> _getSportsList(dynamic ground) {
    if (ground is PopularGroundsModel) return ground.sports;
    return [];
  }

  double _getPrice(dynamic ground) {
    if (ground is PopularGroundsModel) return     ground.pricePerHour;
    return 0.0;
  }

  String _getLocation(dynamic ground) {
    if (ground is PopularGroundsModel) return ground.location;
    return 'Unknown Location';
  }

  String _getImage(dynamic ground) {
    if (ground is PopularGroundsModel) return ground.imageUrl;
    return '';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: colors.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(16.r),
                  ),
                  child: Image.network(
                    ground is PopularGroundsModel ? ground.imageUrl : '',
                    height: 180.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 180.h,
                      width: double.infinity,
                      color: colors.shimmerBase,
                      child: Icon(Icons.sports_soccer, size: 48.sp, color: colors.iconSecondary),
                    ),
                  ),
                ),

                // Popular Badge
                if (ground is PopularGroundsModel && ground.isPopular == true)
                  Positioned(
                    top: 12.h,
                    left: 12.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [AppColors.primary, AppColors.primaryLight],
                        ),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.local_fire_department_rounded,
                            size: 14.sp,
                            color: Colors.white,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            'Popular',
                            style: AppTextStyle.medium12(context),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Rating Badge
                // Positioned(
                //   top: 12.h,
                //   right: 60.w,
                //   child: Container(
                //     padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                //     decoration: BoxDecoration(
                //       color: Colors.black.withOpacity(0.7),
                //       borderRadius: BorderRadius.circular(8.r),
                //     ),
                //     child: Row(
                //       mainAxisSize: MainAxisSize.min,
                //       children: [
                //         Icon(
                //           Icons.star_rounded,
                //           size: 14.sp,
                //           color: AppColors.warning,
                //         ),
                //         SizedBox(width: 4.w),
                //         Text(
                //           ground.rating.toString(),
                //           style: AppTextStyle.medium12(context),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
                // // Favorite Button
                // Positioned(
                //   top: 12.h,
                //   right: 12.w,
                //   child: GestureDetector(
                //     onTap: onFavorite,
                //     child: Container(
                //       padding: EdgeInsets.all(8.r),
                //       decoration: BoxDecoration(
                //         color: colors.surface.withOpacity(0.9),
                //         shape: BoxShape.circle,
                //       ),
                //       child: Icon(
                //         ground.isFavorite
                //             ? Icons.favorite
                //             : Icons.favorite_border,
                //         size: 20.sp,
                //         color: ground.isFavorite
                //             ? AppColors.error
                //             : colors.iconSecondary,
                //       ),
                //     ),
                //   ),
                // ),
                // Sports Icons
                Positioned(
                  bottom: 12.h,
                  left: 12.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surface.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children:
                          _getSportsList(ground) // Use a helper method
                              .take(3)
                              .map(
                                (icon) => Padding(
                                  padding: EdgeInsets.only(right: 4.w),
                                  child: Text(
                                    icon,
                                    style: TextStyle(fontSize: 14.sp),
                                  ),
                                ),
                              )
                              .toList(),
                    ),
                  ),
                ),
              ],
            ),
            // Details Section
           // Details Section
Padding(
  padding: EdgeInsets.all(16.w),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              ground.name ?? '',
              style: AppTextStyle.bold18(context),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          // Only show price if it's a Popular model
          Text(
            '\$${NumberFormat('#,###').format(ground.pricePerHour)}',

            // '\$${ground.pricePerHour.toStringAsFixed(0)}',
            style: AppTextStyle.boldPrimary18,
          ),
        ],
      ),
      SizedBox(height: 8.h),
      Row(
        children: [
          Icon(Icons.location_on_rounded, size: 16.sp, color: colors.iconSecondary),
          SizedBox(width: 4.w),
          Expanded(
            child: Text(
              // Handle location for both models
              // ground is PopularGroundsModel ? ground.location : (ground as NearByGroundModel).address ?? '',
              ground is PopularGroundsModel ? ground.location : '',
              style: AppTextStyle.regularSecondary14(context),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      
      // ONLY show this Row if it's a PopularGroundsModel
      
      SizedBox(height: 12.h),
      Row(
        children: [
          _buildInfoChip(
            context,
            Icons.access_time_rounded,
            '${ground.openTime} - ${ground.closeTime}',
          ),
          // SizedBox(width: 12.w),
          // _buildInfoChip(
          //   context,
          //   Icons.reviews_outlined,
          //   '${ground.totalReviews} reviews',
          // ),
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

  Widget _buildInfoChip(BuildContext context, IconData icon, String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: colors.bgColor,
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12.sp, color: colors.iconSecondary),
          SizedBox(width: 4.w),
          Text(
            text,
            style: TextStyle(fontSize: 11.sp, color: colors.textSecondary),
          ),
        ],
      ),
    );
  }
}
