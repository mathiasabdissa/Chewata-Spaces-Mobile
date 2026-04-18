
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_colors.dart';
snackBar(
    String title,
    String description, {
      IconData? icon,
      Color? color,
      int? duration,
      SnackPosition? position,
      Function(GetSnackBar)? onTap,
    }) {
  return Get.snackbar(
    title,
    description,
    icon: Icon(icon ?? Icons.warning, color: color ?? AppColors.white),
    backgroundColor: AppColors.primary.withOpacity(0.7),
    colorText: color ?? AppColors.white,
    duration: Duration(seconds: duration ?? 4),
    snackPosition: position,
    onTap: onTap,
  );
}

String formatDate(String? dateString) {
  if (dateString == null || dateString.isEmpty) return '';

  try {
    // Try normal parsing first (ISO format)
    return DateTime.parse(dateString).toString().split(' ').first;
  } catch (e) {
    try {
      // If the format is dd-MM-yyyy, manually parse it
      final parts = dateString.split('-');
      if (parts.length == 3) {
        final day = int.parse(parts[0]);
        final month = int.parse(parts[1]);
        final year = int.parse(parts[2]);
        final date = DateTime(year, month, day);
        return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
      }
    } catch (e) {
      return dateString; // fallback if even parsing fails
    }
  }

  return dateString;
}

class CustomScrollBehavior extends MaterialScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context,
      Widget child,
      ScrollableDetails details,
      ) {
    return child;
  }
}