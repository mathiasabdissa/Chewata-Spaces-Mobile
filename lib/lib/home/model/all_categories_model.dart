import 'package:flutter/material.dart';
import 'package:play_ora/utils/color_palate.dart';

class AllCategoryModel {
  final int id;
  final String name;
  final String image;
  final Color color;

  AllCategoryModel({
    required this.id,
    required this.name,
    required this.image,
    required this.color,
  });

  /// Factory to assign color automatically based on index
  factory AllCategoryModel.fromJson(Map<String, dynamic> json, int index) {
    // Repeat colors if items > palette length
    final Color assignedColor = categoryColors[index % categoryColors.length];

    return AllCategoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      color: assignedColor,
    );
  }
}
