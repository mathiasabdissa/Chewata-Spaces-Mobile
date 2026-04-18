import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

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
        title: Text('Privacy policy', style: AppTextStyle.bold20(context)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              context: context,
              title: 'Types of data we collect',
              content:
              'Torem ipsum dolor sit amet, consectetur adipiscing elit. Etiam eu turpis molestie, dictum est a, mattis tellus. Sed dignissim, metus nec fringilla accumsan, risus sem sollicitudin lacus, ut interdum',
              colors: colors,
            ),
            SizedBox(height: 24.h),
            _buildSection(
              context: context,
              title: 'Use Of Your Personal Data',
              content:
              'Torem ipsum dolor sit amet, consectetur adipiscing elit. Etiam eu turpis molestie, dictum est a, mattis tellus. Sed dignissim, metus nec fringilla accumsan, risus sem sollicitudin lacus, ut interdum',
              colors: colors,
            ),
            SizedBox(height: 24.h),
            _buildSection(
              context: context,
              title: 'Disclosure Of Your Data',
              content:
              'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec ac odio tempor orci dapibus ultrices in iaculis nunc sed amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Donec ac odio tempor orci dapibus ultrices in iaculis Ac auctor augue mauris augue neque gravida. Velit ut tortor pretium viverra',
              colors: colors,
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
  Widget _buildSection({
    required BuildContext context,
    required String title,
    required String content,
    required AppThemeColors colors,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyle.bold18(context),
        ),
        SizedBox(height: 12.h),
        Text(
          content,
          style: AppTextStyle.regular14(context).copyWith(
            color: colors.textSecondary,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}