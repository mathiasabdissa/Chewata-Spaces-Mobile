// lib/lib/home/views/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:play_ora/lib/dashboard/controller/booking_controller.dart';
import 'package:play_ora/lib/home/controller/home_controller.dart';
import 'package:play_ora/lib/home/model/all_categories_model.dart';
import 'package:play_ora/lib/home/model/nearBy_ground_model.dart';
import 'package:play_ora/lib/home/model/popular_ground_model.dart'
    show PopularGroundsModel;
import 'package:play_ora/lib/home/views/near_by_ground.dart';
import 'package:play_ora/lib/home/views/popular_groud.dart';
import 'package:play_ora/lib/home/model/court_model.dart';
import 'package:play_ora/lib/home/views/courts_view_all_screen.dart';
import 'package:play_ora/lib/home/views/search_screen.dart';
import 'package:play_ora/lib/profile/controller/profile_controller.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';

import '../model/dummy_data.dart';

import 'categories_view_all_screen.dart';
import 'category_ground_screen.dart';
import 'filter_bottom_sheet.dart';
import 'ground_deatils_screen.dart';
import 'court_details_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  HomeController homeController = Get.put(HomeController());
  ProfileController profileController = Get.put(ProfileController());
  BookingController bookingController = Get.put(BookingController());
  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    // final categories = DummyData.categories.take(4).toList();
    final popularGrounds = DummyData.getPopularGrounds();

    return RefreshIndicator(
      onRefresh: () async {
        homeController.getAllCategories();
        homeController.getAllPopularGrounds();
        homeController.getNearByGrounds();
        homeController.getAllCourts();
        profileController.getProfile();
        bookingController.getUpcomingBookings();
        bookingController.getCompletedBookings();
      },
      child: Scaffold(
        backgroundColor: colors.bgColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),

                  // Header
                  _buildHeader(context, colors),

                  SizedBox(height: 24.h),

                  // // Search and Filter
                  // _buildSearchBar(context, colors),

                  // SizedBox(height: 32.h),

                  // Courts Section
                  _buildSectionHeader(
                    context: context,
                    title: 'Courts',
                    onViewAll: () => Get.to(
                      () => CourtsViewAllScreen(),
                      transition: Transition.rightToLeft,
                    ),
                  ),

                  SizedBox(height: 2.h),

                  // Category Filters under Courts
                  _buildCategoryFilters(context, colors),

                  SizedBox(height: 0.h),

                  // Courts List
                  Obx(() {
                    final filteredCourts = homeController.selectedHomeCategory.value == null
                        ? homeController.courtsList
                        : homeController.courtsList
                            .where((c) => c.categoryName?.toLowerCase() == homeController.selectedHomeCategory.value!.name.toLowerCase())
                            .toList();

                    return _buildCourtsList(
                      context,
                      filteredCourts,
                      colors,
                    );
                  }),

                  SizedBox(height: 32.h),

                  // Popular Ground Section
                  _buildSectionHeader(
                    context: context,
                    title: 'Popular Grounds',
                    onViewAll: () => Get.to(
                      () => PopularGroundsViewAllScreen(
                        ground: homeController.popularGroundsList,
                      ),
                      transition: Transition.rightToLeft,
                    ),
                  ),

                  SizedBox(height: 20.h),

                  // Popular Grounds List
                  Obx(() {
                    return _buildPopularGroundsList(
                      context,
                      homeController.popularGroundsList,
                      colors,
                    );
                  }),

                  // Near by Grounds Section
                  SizedBox(height: 32.h),

                  // Popular Ground Section
                  _buildSectionHeader(
                    context: context,
                    title:  'Nearby Grounds',
                    showViewAll:  homeController.nearByGroundsList.length > 0,
                    onViewAll: () => Get.to(
                      () => NearByGroundsViewAllScreen(
                        ground: homeController.nearByGroundsList,
                      ),
                      transition: Transition.rightToLeft,
                      
                    ),
                  ),

                  SizedBox(height: 20.h),
homeController.nearByGroundsList.isEmpty? Container(
                    height: 100.h,
                    child: Center(
                      child: Text(
                        'No nearby grounds available',
                        style: AppTextStyle.regularSecondary16(context),
                      ),
                    ),
                  )
                  :
                  // Popular Grounds List
                  Obx(() {
                    return _buildNearByGroundsList(
                      context,
                      homeController.nearByGroundsList,
                      colors,
                    );
                  }),

                  SizedBox(height: 100.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppThemeColors colors) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              return Text(
                'Hello, ${profileController.firstName.value} ${profileController.lastName.value}',
                style: AppTextStyle.regularSecondary14(context),
              );
            }),
            SizedBox(height: 4.h),
            Text(_getGreeting(), style: AppTextStyle.bold24(context)),
          ],
        ),
        // GestureDetector(
        //   onTap: () {
        //     // Navigate to notifications
        //   },
        //   child: Container(
        //     padding: EdgeInsets.all(12.w),
        //     decoration: BoxDecoration(
        //       color: colors.surface,
        //       shape: BoxShape.circle,
        //       boxShadow: colors.cardShadow,
        //     ),
        //     child: Stack(
        //       children: [
        //         Icon(
        //           Icons.notifications_none_rounded,
        //           color: colors.iconPrimary,
        //           size: 24.sp,
        //         ),
        //         Positioned(
        //           right: 0,
        //           top: 0,
        //           child: Container(
        //             width: 8.w,
        //             height: 8.w,
        //             decoration: const BoxDecoration(
        //               color: AppColors.error,
        //               shape: BoxShape.circle,
        //             ),
        //           ),
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
      ],
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good morning ☀️';
    } else if (hour < 17) {
      return 'Good afternoon 🌤️';
    } else {
      return 'Good evening 🌙';
    }
  }

  Widget _buildSearchBar(BuildContext context, AppThemeColors colors) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              Get.to(() => SearchScreen());
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: colors.cardShadow,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search_rounded,
                    color: colors.iconSecondary,
                    size: 20.sp,
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    'Search grounds...',
                    style: AppTextStyle.regularSecondary16(context),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        GestureDetector(
          onTap: () {
            // Show filter bottom sheet
            _showFilterBottomSheet(context, colors);
          },
          child: Container(
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(Icons.tune_rounded, color: Colors.white, size: 24.sp),
          ),
        ),
      ],
    );
  }

  void _showFilterBottomSheet(BuildContext context, AppThemeColors colors) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => const FilterBottomSheet(),
    ).then((filters) {
      if (filters != null) {
        // Handle the applied filters
        print('Selected Categories: ${filters['categories']}');
        print('Selected Price Range: ${filters['priceRange']}');
        print('Selected Ground Type: ${filters['groundType']}');
        // TODO: Apply filters to your grounds list
      }
    });
  }

  Widget _buildSectionHeader({
    required BuildContext context,
    required String title,
    required VoidCallback onViewAll,
    bool showViewAll = true,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyle.bold20(context)),
        showViewAll
            ?   
        GestureDetector(
          onTap: onViewAll,
          child: Row(
            children: [
              Text(
                'View all',
                style: AppTextStyle.regularSecondary14(
                  context,
                ).copyWith(color: Colors.grey),
              ),
              SizedBox(width: 4.w),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 12.sp,
                color: Colors.grey,
              ),
            ],
          ),
        ): SizedBox(),
      ],
    );
  }

  Widget _buildCategoriesGrid(
    BuildContext context,
    List<AllCategoryModel> categories,
    AppThemeColors colors,
  ) {
    if (categories.isEmpty) {
      return const SizedBox.shrink();
    }
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: categories.map((category) {
          return Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: _CategoryItem(
              category: category,
              colors: colors,
              onTap: () => Get.to(
                () => CategoryGroundsScreen(category: category),
                transition: Transition.rightToLeft,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPopularGroundsList(
    BuildContext context,
    List<PopularGroundsModel> grounds,
    AppThemeColors colors,
  ) {
    return SizedBox(
      height: 240.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: grounds.length,
        separatorBuilder: (_, __) => SizedBox(width: 16.w),
        itemBuilder: (context, index) {
          final ground = grounds[index];
          return 
          grounds.isEmpty
              ? Center(
                  child: Text(
                    'No grounds available',
                    style: AppTextStyle.regularSecondary16(context),
                  ),
                )
              :
          _PopularGroundCard(
            ground: ground,
            colors: colors,
            onTap: () => Get.to(
              () => GroundDetailsScreen(groundId: ground.id.toString()),
              transition: Transition.rightToLeft,
            ),
          );
        },
      ),
    );
  }

  Widget _buildCourtsList(
    BuildContext context,
    List<CourtModel> courts,
    AppThemeColors colors,
  ) {
    return SizedBox(
      height: 240.h,
      child: courts.isEmpty
          ? Center(
              child: Text(
                'No courts available',
                style: AppTextStyle.regularSecondary16(context),
              ),
            )
          : ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: courts.length,
              separatorBuilder: (_, __) => SizedBox(width: 16.w),
              itemBuilder: (context, index) {
                final court = courts[index];
                return _CourtCard(
                  court: court,
                  colors: colors,
                  onTap: () => Get.to(
                    () => CourtDetailsScreen(
                      groundId: court.groundId.toString(),
                      courtId: court.id.toString(),
                    ),
                    transition: Transition.rightToLeft,
                  ),
                );
              },
            ),
    );
  }


  Widget _buildNearByGroundsList(
    BuildContext context,
    List<NearbyGroundModel> grounds,
    AppThemeColors colors,
  ) {
    return SizedBox(
      height: 240.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: grounds.length,
        separatorBuilder: (_, __) => SizedBox(width: 16.w),
        itemBuilder: (context, index) {
          final ground = grounds[index];
          return 
          grounds.isEmpty
              ? Center(
                  child: Text(
                    'No grounds available',
                    style: AppTextStyle.regularSecondary16(context),
                  ),
                )
              :
          _NearByGroundCard(
            ground: ground,
            colors: colors,
            onTap: () => Get.to(
              () => GroundDetailsScreen(groundId: ground.id.toString()),
              transition: Transition.rightToLeft,
            ),
          );
        },
      ),
    );
  }
  Widget _buildCategoryFilters(BuildContext context, AppThemeColors colors) {
    return Obx(() {
      final categories = homeController.categoriesList;
      final activeCategory = homeController.selectedHomeCategory.value;
      if (categories.isEmpty) return const SizedBox.shrink();

      return Container(
        height: 75.h,
        margin: EdgeInsets.only(bottom: 12.h),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          itemCount: categories.length + 1,
          itemBuilder: (context, index) {
            final isAll = index == 0;
            final category = isAll ? null : categories[index - 1];
            final isSelected = isAll 
                ? activeCategory == null 
                : activeCategory?.id == category?.id;

            return Padding(
              padding: EdgeInsets.only(right: 16.w),
              child: GestureDetector(
                onTap: () {
                  homeController.selectedHomeCategory.value = category;
                },
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 60.w,
                      height: 60.w,
                      decoration: BoxDecoration(
                        color: isSelected 
                            ? AppColors.primary 
                            : (context.isDark ? colors.surface : (category?.color ?? Colors.grey[200]!)),
                        shape: BoxShape.circle,
                        boxShadow: colors.cardShadow,
                        border: (isAll && isSelected) 
                            ? Border.all(color: Colors.white, width: 2) 
                            : null,
                      ),
                      child: Center(
                        child: isAll
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(30.r),
                                child: Image.asset(
                                  'assets/images/app_icon.png',
                                  width: 32.w,
                                  height: 32.w,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Image.network(
                                category!.image,
                                width: 26.w,
                                height: 26.h,
                                errorBuilder: (context, error, stackTrace) {
                                  return Icon(
                                    Icons.category_rounded,
                                    size: 24.sp,
                                    color: colors.iconSecondary,
                                  );
                                },
                              ),
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      isAll ? 'All' : category!.name,
                      style: AppTextStyle.medium12(context).copyWith(
                        color: isSelected 
                            ? AppColors.primary 
                            : colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }

}

class _CategoryItem extends StatelessWidget {
  final AllCategoryModel category;
  final AppThemeColors colors;
  final VoidCallback onTap;

  const _CategoryItem({
    required this.category,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final categoryColor = category.color;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 70.w,
            height: 70.w,
            decoration: BoxDecoration(
              color: context.isDark ? colors.surface : categoryColor,
              shape: BoxShape.circle,
              boxShadow: colors.cardShadow,
            ),
            child: Center(
              child: Image.network(
                category.image,
                width: 32.w,
                height: 32.h,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.category_rounded,
                    size: 32.sp,
                    color: Colors.white,
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Text(category.name, style: AppTextStyle.regular12(context)),
        ],
      ),
    );
  }
}

class _PopularGroundCard extends StatelessWidget {
  final PopularGroundsModel ground;
  final AppThemeColors colors;
  final VoidCallback onTap;

  const _PopularGroundCard({
    required this.ground,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 280.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25.r),
          color: colors.surface,
          boxShadow: colors.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with favorite button
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(16.r),
                  ),
                  child: Image.network(
                    ground.image ?? '',
                    height: 120.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 120.h,
                        width: double.infinity,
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
                // Favorite button
                // Positioned(
                //   top: 12.h,
                //   right: 12.w,
                //   child: Container(
                //     padding: EdgeInsets.all(8.r),
                //     decoration: BoxDecoration(
                //       color: colors.surface.withOpacity(0.9),
                //       shape: BoxShape.circle,
                //     ),
                //     child: Icon(
                //       ground.isFavorite
                //           ? Icons.favorite
                //           : Icons.favorite_border,
                //       size: 20.sp,
                //       color: ground.isFavorite
                //           ? AppColors.error
                //           : colors.iconSecondary,
                //     ),
                //   ),
                // ),
                // Rating badge
                // Positioned(
                //   bottom: 12.h,
                //   left: 12.w,
                //   child: Container(
                //     padding: EdgeInsets.symmetric(
                //       horizontal: 8.w,
                //       vertical: 4.h,
                //     ),
                //     decoration: BoxDecoration(
                //       color: AppColors.primary,
                //       borderRadius: BorderRadius.circular(8.r),
                //     ),
                //     child: Row(
                //       mainAxisSize: MainAxisSize.min,
                //       children: [
                //         Icon(
                //           Icons.star_rounded,
                //           size: 14.sp,
                //           color: Colors.white,
                //         ),
                //         SizedBox(width: 4.w),
                //         Text(
                //           ground.rating.toString(),
                //           style: AppTextStyle.mediumWhite14,
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
              ],
            ),
            // Details
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ground.name ?? '',
                    style: AppTextStyle.bold16(context),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        size: 14.sp,
                        color: colors.iconSecondary,
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          ground.location,
                          style: AppTextStyle.regularSecondary12(context),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Row(
                        children: ground.sports
                            .take(3)
                            .map(
                              (icon) => Padding(
                                padding: EdgeInsets.only(left: 4.w),
                                child: Text(
                                  icon,
                                  style: TextStyle(fontSize: 16.sp),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Text(
                        '${NumberFormat('#,###').format(ground.pricePerHour)} ${ground.currencySymbol}',

                        style: AppTextStyle.boldPrimary16,
                      ),
                      Text(
                        '/hour',
                        style: AppTextStyle.regularSecondary12(context),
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



class _NearByGroundCard extends StatelessWidget {
  final NearbyGroundModel ground;
  final AppThemeColors colors;
  final VoidCallback onTap;

  const _NearByGroundCard({
    required this.ground,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 280.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25.r),
          color: colors.surface,
          boxShadow: colors.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with favorite button
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(16.r),
                  ),
                  child: Image.network(
                    ground.image ?? '',
                    height: 120.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 120.h,
                        width: double.infinity,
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
                // Favorite button
                // Positioned(
                //   top: 12.h,
                //   right: 12.w,
                //   child: Container(
                //     padding: EdgeInsets.all(8.r),
                //     decoration: BoxDecoration(
                //       color: colors.surface.withOpacity(0.9),
                //       shape: BoxShape.circle,
                //     ),
                //     child: Icon(
                //       ground.isFavorite
                //           ? Icons.favorite
                //           : Icons.favorite_border,
                //       size: 20.sp,
                //       color: ground.isFavorite
                //           ? AppColors.error
                //           : colors.iconSecondary,
                //     ),
                //   ),
                // ),
                // Rating badge
                // Positioned(
                //   bottom: 12.h,
                //   left: 12.w,
                //   child: Container(
                //     padding: EdgeInsets.symmetric(
                //       horizontal: 8.w,
                //       vertical: 4.h,
                //     ),
                //     decoration: BoxDecoration(
                //       color: AppColors.primary,
                //       borderRadius: BorderRadius.circular(8.r),
                //     ),
                //     child: Row(
                //       mainAxisSize: MainAxisSize.min,
                //       children: [
                //         Icon(
                //           Icons.star_rounded,
                //           size: 14.sp,
                //           color: Colors.white,
                //         ),
                //         SizedBox(width: 4.w),
                //         Text(
                //           ground.rating.toString(),
                //           style: AppTextStyle.mediumWhite14,
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
              ],
            ),
            // Details
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ground.name ?? '',
                    style: AppTextStyle.bold16(context),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        size: 14.sp,
                        color: colors.iconSecondary,
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          ground.location,
                          style: AppTextStyle.regularSecondary12(context),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Row(
                        children: ground.sports
                            .take(3)
                            .map(
                              (icon) => Padding(
                                padding: EdgeInsets.only(left: 4.w),
                                child: Text(
                                  icon,
                                  style: TextStyle(fontSize: 16.sp),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Text(
                        '${NumberFormat('#,###').format(ground.pricePerHour)} ${ground.currencySymbol}',

                        style: AppTextStyle.boldPrimary16,
                      ),
                      Text(
                        '/hour',
                        style: AppTextStyle.regularSecondary12(context),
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

class _CourtCard extends StatelessWidget {
  final CourtModel court;
  final AppThemeColors colors;
  final VoidCallback onTap;

  const _CourtCard({
    required this.court,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 280.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25.r),
          color: colors.surface,
          border: Border.all(
            color: colors.divider,
            width: 0.3.w,
          ),
          boxShadow: colors.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(16.r),
              ),
              child: Image.network(
                court.image ?? court.groundImage ?? '',
                height: 120.h,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 120.h,
                    width: double.infinity,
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
            // Details
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    court.groundName ?? '',
                    style: AppTextStyle.bold16(context),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    court.name ?? '',
                    style: AppTextStyle.medium12(context).copyWith(color: AppColors.primary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        size: 14.sp,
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
                    children: [
                      Text(
                        '${NumberFormat('#,###').format(double.tryParse(court.ratePerHour ?? '0') ?? 0)} ${court.currencySymbol ?? '\$'}',
                        style: AppTextStyle.boldPrimary16,
                      ),
                      Text(
                        '/hour',
                        style: AppTextStyle.regularSecondary12(context),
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
