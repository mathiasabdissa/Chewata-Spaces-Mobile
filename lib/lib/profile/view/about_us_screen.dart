// lib/lib/about/views/about_us_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/app_text_style.dart';
import '../../../utils/app_theme_colors.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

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
        title: Text('About us', style: AppTextStyle.bold20(context)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Company Intro
            _buildSection(
              context: context,
              title: 'Who We Are',
              content:
              'DEVSBETA is a passionate software solutions company dedicated to building innovative and reliable digital products. We specialize in delivering high-quality mobile and web applications that solve real-world problems and drive business growth.',
              colors: colors,
            ),
            SizedBox(height: 24.h),

            // Our Mission
            _buildSection(
              context: context,
              title: 'Our Mission',
              content:
              'Our mission is to empower businesses and individuals with cutting-edge technology. We strive to create user-friendly, scalable, and secure solutions that exceed expectations and help our clients succeed in the digital world.',
              colors: colors,
            ),
            SizedBox(height: 24.h),

            // Our Vision
            _buildSection(
              context: context,
              title: 'Our Vision',
              content:
              'We envision a world where technology seamlessly enhances everyday life. By combining creativity, technical excellence, and a customer-first approach, we aim to become the trusted partner for digital transformation across industries.',
              colors: colors,
            ),
            SizedBox(height: 24.h),

            // What We Do
            _buildSection(
              context: context,
              title: 'What We Do',
              content:
              '• Custom Mobile & Web Applications\n'
                  '• Flutter & React Native Development\n'
                  '• Backend & Cloud Solutions\n'
                  '• UI/UX Design\n'
                  '• Product Strategy & Consulting\n\n'
                  'We work with startups, enterprises, and everything in between to turn ideas into successful digital products.',
              colors: colors,
            ),
            SizedBox(height: 24.h),

            // Our Values
            _buildSection(
              context: context,
              title: 'Our Values',
              content:
              '• Innovation – We embrace new ideas and technologies\n'
                  '• Quality – We deliver excellence in every project\n'
                  '• Integrity – We are honest, transparent, and reliable\n'
                  '• Collaboration – We work closely with our clients and teams\n'
                  '• Customer Success – Your success is our success',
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