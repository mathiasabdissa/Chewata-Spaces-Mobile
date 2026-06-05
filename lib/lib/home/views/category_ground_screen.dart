// lib/lib/home/views/category_grounds_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:play_ora/lib/home/model/all_categories_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';
import '../model/popular_ground_model.dart';
import '../controller/home_controller.dart';
import 'ground_deatils_screen.dart';

class CategoryGroundsScreen extends StatefulWidget {
  final AllCategoryModel category;

  const CategoryGroundsScreen({
    super.key,
    required this.category,
  });

  @override
  State<CategoryGroundsScreen> createState() => _CategoryGroundsScreenState();
}

class _CategoryGroundsScreenState extends State<CategoryGroundsScreen> {
  final HomeController homeController = Get.find<HomeController>();
  bool _isGridView = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    
    return Scaffold(
      backgroundColor: colors.bgColor,
      body: SafeArea(
        child: Column(
          children: [
            // App Bar
            Obx(() {
               final grounds = homeController.popularGroundsList.where((g) => 
                g.sportTypes.contains(widget.category.name)
              ).toList();
              
              return _buildAppBar(context, colors, grounds.length);
            }),

            // Content
            Expanded(
              child: Obx(() {
                final grounds = homeController.popularGroundsList.where((g) => 
                  g.sportTypes.contains(widget.category.name)
                ).toList();

                if (grounds.isEmpty) {
                  return _buildEmptyState(context, colors);
                }

                return _isGridView
                    ? _buildGridView(context, grounds, colors)
                    : _buildListView(context, grounds, colors);
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, AppThemeColors colors, int count) {
    final categoryColor = widget.category.color;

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
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: context.isDark
                  ? categoryColor.withOpacity(0.2)
                  : categoryColor,
              shape: BoxShape.circle,
            ),
            child:
            Image.network(
              widget.category.image,
              width: 24.w,
              height: 24.h,
              errorBuilder: (context, error, stackTrace) {
                return Icon(
                  Icons.category_rounded,
                  size: 24.sp,
                  color: Colors.white,
                );
              },
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.category.name,
                  style: AppTextStyle.bold20(context),
                ),
                Text(
                  '$count grounds available',
                  style: AppTextStyle.regularSecondary12(context),
                ),
              ],
            ),
          ),
          // View Toggle
          GestureDetector(
            onTap: () {
              setState(() {
                _isGridView = !_isGridView;
              });
            },
            child: Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: colors.cardShadow,
              ),
              child: Icon(
                _isGridView ? Icons.view_list_rounded : Icons.grid_view_rounded,
                size: 20.sp,
                color: colors.iconPrimary,
              ),
            ),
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
          Container(
            padding: EdgeInsets.all(32.r),
            decoration: BoxDecoration(
              color: colors.surface,
              shape: BoxShape.circle,
              boxShadow: colors.cardShadow,
            ),
            child:
            
            Image.network(
              widget.category.image,
              width: 64.w,
              height: 64.h,
              errorBuilder: (context, error, stackTrace) {
                return Icon(
                  Icons.category_rounded,
                  size: 64.sp,
                  color: Colors.white,
                );
              },
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'No ${widget.category.name} grounds found',
            style: AppTextStyle.bold18(context),
          ),
          SizedBox(height: 8.h),
          Text(
            'We couldn\'t find any grounds in your area',
            style: AppTextStyle.regularSecondary14(context),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24.h),
          ElevatedButton.icon(
            onPressed: () => Get.back(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            icon: const Icon(Icons.explore, color: Colors.white),
            label: Text('Explore Other Categories', style: AppTextStyle.mediumWhite14),
          ),
        ],
      ),
    );
  }

  Widget _buildListView(
      BuildContext context,
      List<PopularGroundsModel> grounds,
      AppThemeColors colors,
      ) {
    return ListView.separated(
      padding: EdgeInsets.all(20.w),
      itemCount: grounds.length,
      separatorBuilder: (_, __) => SizedBox(height: 16.h),
      itemBuilder: (context, index) {
        final ground = grounds[index];
        return _GroundListCard(
          ground: ground,
          colors: colors,
          onTap: () => Get.to(
                () => GroundDetailsScreen(groundId: ground.id.toString()),
            transition: Transition.rightToLeft,
          ),
        );
      },
    );
  }

  Widget _buildGridView(
      BuildContext context,
      List<PopularGroundsModel> grounds,
      AppThemeColors colors,
      ) {
    return GridView.builder(
      padding: EdgeInsets.all(20.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 0.75,
      ),
      itemCount: grounds.length,
      itemBuilder: (context, index) {
        final ground = grounds[index];
        return _GroundGridCard(
          ground: ground,
          colors: colors,
          onTap: () => Get.to(
                () => GroundDetailsScreen(groundId: ground.id.toString()),
            transition: Transition.rightToLeft,
          ),
        );
      },
    );
  }
}

class _GroundListCard extends StatelessWidget {
  final PopularGroundsModel ground;
  final AppThemeColors colors;
  final VoidCallback onTap;

  const _GroundListCard({
    required this.ground,
    required this.colors,
    required this.onTap,
  });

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
        child: Row(
          children: [
            // Image
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.horizontal(left: Radius.circular(16.r)),
                  child: Image.network(
                    ground.imageUrl,
                    width: 120.w,
                    height: 130.h,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 120.w,
                        height: 130.h,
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
                // Rating
                // Positioned(
                //   top: 8.h,
                //   left: 8.w,
                //   child: Container(
                //     padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                //     decoration: BoxDecoration(
                //       color: Colors.black.withOpacity(0.7),
                //       borderRadius: BorderRadius.circular(6.r),
                //     ),
                //     child: Row(
                //       mainAxisSize: MainAxisSize.min,
                //       children: [
                //         Icon(Icons.star_rounded, size: 12.sp, color: AppColors.warning),
                //         SizedBox(width: 2.w),
                //         Text(
                //           ground.rating.toString(),
                //           style: TextStyle(
                //             fontSize: 10.sp,
                //             color: Colors.white,
                //             fontWeight: FontWeight.bold,
                //           ),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
              ],
            ),
            // Details
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ground.name ?? '',
                          style: AppTextStyle.bold16(context),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4.h),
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
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          size: 14.sp,
                          color: colors.iconSecondary,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          '${ground.openTime} - ${ground.closeTime}',
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(
                             '\$${NumberFormat('#,###').format(ground.pricePerHour)}',
 
                              // '\$${ground.pricePerHour.toStringAsFixed(0)}',
                              style: AppTextStyle.boldPrimary16,
                            ),
                            Text(
                              '/hr',
                              style: AppTextStyle.regularSecondary12(context),
                            ),
                          ],
                        ),
                        Row(
                          children: ground.sports
                              .take(2)
                              .map((icon) => Padding(
                            padding: EdgeInsets.only(left: 4.w),
                            child: Text(icon, style: TextStyle(fontSize: 14.sp)),
                          ))
                              .toList(),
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

class _GroundGridCard extends StatelessWidget {
  final PopularGroundsModel ground;
  final AppThemeColors colors;
  final VoidCallback onTap;

  const _GroundGridCard({
    required this.ground,
    required this.colors,
    required this.onTap,
  });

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
            // Image
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                    child: Image.network(
                      ground.imageUrl,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: double.infinity,
                          height: double.infinity,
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
                  // Rating
                  Positioned(
                    top: 8.h,
                    right: 8.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star_rounded, size: 12.sp, color: AppColors.warning),
                          SizedBox(width: 2.w),
                          Text(
                            ground.rating.toString(),
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Details
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.all(10.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      ground.name ?? '',
                      style: AppTextStyle.bold14(context),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          size: 12.sp,
                          color: colors.iconSecondary,
                        ),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            ground.location,
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: colors.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '\$${ground.pricePerHour.toStringAsFixed(0)}/hr',
                          style: AppTextStyle.boldPrimary14,
                        ),
                        Row(
                          children: ground.sports
                              .take(2)
                              .map((icon) => Text(icon, style: TextStyle(fontSize: 12.sp)))
                              .toList(),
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