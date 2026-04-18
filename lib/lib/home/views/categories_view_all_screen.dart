// lib/lib/home/views/categories_view_all_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:play_ora/lib/home/controller/home_controller.dart';
import 'package:play_ora/lib/home/model/all_categories_model.dart';
import 'package:play_ora/utils/app_theme_colors.dart';
import '../../../utils/app_text_style.dart';
import '../model/category_model.dart';
import '../model/dummy_data.dart';
import 'category_ground_screen.dart';

class CategoriesViewAllScreen extends StatelessWidget {
  const CategoriesViewAllScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final HomeController homeController = Get.find<HomeController>();
    final categories = homeController.categoriesList;

    return Scaffold(
      backgroundColor: colors.bgColor,
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar
            _buildAppBar(context, colors),

            // Search Bar
            // _buildSearchBar(context, colors),

            // Categories Grid
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.all(20.w),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 16.w,
                  mainAxisSpacing: 20.h,
                  childAspectRatio: 0.85,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final groundsCount = DummyData.getGroundsByCategory(category.name).length;

                  return _CategoryCard(
                    category: category,
                    groundsCount: groundsCount,
                    colors: colors,
                    onTap: () => Get.to(
                          () => CategoryGroundsScreen(category: category),
                      transition: Transition.rightToLeft,
                      duration: const Duration(milliseconds: 300),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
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
                Text(
                  'All Categories',
                  style: AppTextStyle.bold20(context),
                ),
                Text(
                  '${DummyData.categories.length +1} sports available',
                  style: AppTextStyle.regularSecondary12(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context, AppThemeColors colors) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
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
            Expanded(
              child: Text(
                'Search categories...',
                style: AppTextStyle.regularSecondary14(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final AllCategoryModel category;
  final int groundsCount;
  final AppThemeColors colors;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.category,
    required this.groundsCount,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final categoryColor = category.color;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: colors.cardShadow,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 70.w,
              height: 70.w,
              decoration: BoxDecoration(
                color: context.isDark
                    ? categoryColor.withOpacity(0.2)
                    : categoryColor,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: 
                Image.network(    
                  category.image,
                  width: 32.w,
                  height: 32.w,
                  fit: BoxFit.contain,
                ),
                //
              //   Text(
              //     category.icon,
              //     style: TextStyle(fontSize: 32.sp),
              //   ),
              // ),
              )),
            SizedBox(height: 10.h),
            Text(
              category.name,
              style: AppTextStyle.medium14(context),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 4.h),

          ],
        ),
      ),
    );
  }
}