// lib/models/review_model.dart
class ReviewModel {
  final String id;
  final String groundId;
  final String userId;
  final String userName;
  final String userImage;
  final double rating;
  final String comment;
  final DateTime createdAt;
  final List<String> images;

  ReviewModel({
    required this.id,
    required this.groundId,
    required this.userId,
    required this.userName,
    this.userImage = '',
    required this.rating,
    required this.comment,
    required this.createdAt,
    this.images = const [],
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'] ?? '',
      groundId: json['groundId'] ?? '',
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? '',
      userImage: json['userImage'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      comment: json['comment'] ?? '',
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      images: List<String>.from(json['images'] ?? []),
    );
  }
}