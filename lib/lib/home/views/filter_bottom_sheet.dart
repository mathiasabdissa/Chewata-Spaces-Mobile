import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';
import '../model/category_model.dart';
import '../model/dummy_data.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  List<String> selectedCategories = [];
  String? selectedPriceRange;
  String selectedGroundType = 'All';
  bool showAllCategories = false;

  final List<Map<String, String>> priceRanges = [
    {'label': '\$20.00 To \$50.00', 'value': '20-50'},
    {'label': '\$50.00 To \$100.00', 'value': '50-100'},
    {'label': '\$100.00 To \$150.00', 'value': '100-150'},
    {'label': '\$150.00 To \$200.00', 'value': '150-200'},
    {'label': '\$200.00 To \$250.00', 'value': '200-250'},
    {'label': '\$250.00 To \$300.00', 'value': '250-300'},
  ];

  final List<String> groundTypes = ['All', '5A', '7A'];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final allCategories = DummyData.categories;
    final displayCategories = showAllCategories
        ? allCategories
        : allCategories.take(4).toList();

    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        children: [
          // Handle bar
          Padding(
            padding: EdgeInsets.only(top: 12.h),
            child: Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: colors.divider,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),

          // Header with back button
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(
                    Icons.arrow_back_ios_rounded,
                    size: 20.sp,
                    color: colors.iconPrimary,
                  ),
                ),
                SizedBox(width: 12.w),
                Text('Filter', style: AppTextStyle.bold20(context)),
              ],
            ),
          ),

          Divider(height: 1, color: colors.divider),

          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Categories Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Categories', style: AppTextStyle.bold20(context)),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            showAllCategories = !showAllCategories;
                          });
                        },
                        child: Text(
                          'View all',
                          style: AppTextStyle.regularSecondary14(context).copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),

                  // Categories Grid
                  Wrap(
                    spacing: 16.w,
                    runSpacing: 20.h,
                    children: displayCategories.map((category) {
                      final isSelected = selectedCategories.contains(category.id);
                      return _buildCategoryItem(
                        context,
                        category,
                        colors,
                        isSelected,
                            () {
                          setState(() {
                            if (isSelected) {
                              selectedCategories.remove(category.id);
                            } else {
                              selectedCategories.add(category.id);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 32.h),

                  // Price Range Section
                  Text('Price range', style: AppTextStyle.bold20(context)),

                  SizedBox(height: 20.h),

                  // Price Range Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 2.5,
                      crossAxisSpacing: 12.w,
                      mainAxisSpacing: 12.h,
                    ),
                    itemCount: priceRanges.length,
                    itemBuilder: (context, index) {
                      final priceRange = priceRanges[index];
                      final isSelected = selectedPriceRange == priceRange['value'];
                      return _buildPriceRangeItem(
                        context,
                        priceRange['label']!,
                        colors,
                        isSelected,
                            () {
                          setState(() {
                            selectedPriceRange = isSelected ? null : priceRange['value'];
                          });
                        },
                      );
                    },
                  ),

                  SizedBox(height: 32.h),

                  // Ground Type Section
                  Text('Ground type', style: AppTextStyle.bold20(context)),

                  SizedBox(height: 20.h),

                  // Ground Type Options
                  Row(
                    children: groundTypes.map((type) {
                      final isSelected = selectedGroundType == type;
                      return Padding(
                        padding: EdgeInsets.only(right: 12.w),
                        child: _buildGroundTypeItem(
                          context,
                          type,
                          colors,
                          isSelected,
                              () {
                            setState(() {
                              selectedGroundType = type;
                            });
                          },
                        ),
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ),

          // Bottom Buttons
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
            child: Row(
              children: [
                // Reset Button
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategories.clear();
                        selectedPriceRange = null;
                        selectedGroundType = 'All';
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: AppColors.primary,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Reset',
                          style: AppTextStyle.bold16(context).copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 12.w),

                // Apply Button
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      // Apply filters and close bottom sheet
                      Navigator.pop(context, {
                        'categories': selectedCategories,
                        'priceRange': selectedPriceRange,
                        'groundType': selectedGroundType,
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Center(
                        child: Text(
                          'Apply',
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
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(
      BuildContext context,
      CategoryModel category,
      AppThemeColors colors,
      bool isSelected,
      VoidCallback onTap,
      ) {
    final categoryColor = Color(
      int.parse(category.color.replaceFirst('#', '0xFF')),
    );

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 70.w,
        child: Column(
          children: [
            Container(
              width: 70.w,
              height: 70.w,
              decoration: BoxDecoration(
                color: context.isDark
                    ? colors.surface
                    : categoryColor.withOpacity(isSelected ? 1.0 : 0.5),
                shape: BoxShape.circle,
                border: isSelected
                    ? Border.all(
                  color: AppColors.primary,
                  width: 3,
                )
                    : null,
                boxShadow: isSelected ? colors.cardShadow : null,
              ),
              child: Center(
                child: Text(
                  category.icon,
                  style: TextStyle(fontSize: 32.sp),
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              category.name,
              style: AppTextStyle.regular12(context).copyWith(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRangeItem(
      BuildContext context,
      String label,
      AppThemeColors colors,
      bool isSelected,
      VoidCallback onTap,
      ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : colors.bgColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : colors.divider,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: AppTextStyle.regular14(context).copyWith(
              color: isSelected ? AppColors.primary : colors.textPrimary,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _buildGroundTypeItem(
      BuildContext context,
      String type,
      AppThemeColors colors,
      bool isSelected,
      VoidCallback onTap,
      ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : colors.bgColor,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : colors.divider,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primary : colors.iconSecondary,
                  width: 2,
                ),
                color: isSelected ? AppColors.primary : Colors.transparent,
              ),
              child: isSelected
                  ? Center(
                child: Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                ),
              )
                  : null,
            ),
            SizedBox(width: 8.w),
            Text(
              type,
              style: AppTextStyle.regular14(context).copyWith(
                color: isSelected ? AppColors.primary : colors.textPrimary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}