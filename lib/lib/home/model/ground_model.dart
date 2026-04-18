// lib/models/ground_model.dart
class GroundModel {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final List<String> galleryImages;
  final String location;
  final String address;
  final double latitude;
  final double longitude;
  final double pricePerHour;
  final double rating;
  final int totalReviews;
  final List<String> sports; // emoji icons
  final List<String> sportTypes; // actual sport names
  final List<String> facilities;
  final List<String> popularFeatures;
  final String openTime;
  final String closeTime;
  final bool isPopular;
  final bool isFavorite;

  GroundModel({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    this.galleryImages = const [],
    required this.location,
    required this.address,
    this.latitude = 0.0,
    this.longitude = 0.0,
    required this.pricePerHour,
    this.rating = 0.0,
    this.totalReviews = 0,
    required this.sports,
    required this.sportTypes,
    this.facilities = const [],
    this.popularFeatures = const [],
    this.openTime = '06:00 AM',
    this.closeTime = '10:00 PM',
    this.isPopular = false,
    this.isFavorite = false,
  });

  factory GroundModel.fromJson(Map<String, dynamic> json) {
    return GroundModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      galleryImages: List<String>.from(json['galleryImages'] ?? []),
      location: json['location'] ?? '',
      address: json['address'] ?? '',
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
      pricePerHour: (json['pricePerHour'] ?? 0.0).toDouble(),
      rating: (json['rating'] ?? 0.0).toDouble(),
      totalReviews: json['totalReviews'] ?? 0,
      sports: List<String>.from(json['sports'] ?? []),
      sportTypes: List<String>.from(json['sportTypes'] ?? []),
      facilities: List<String>.from(json['facilities'] ?? []),
      popularFeatures: List<String>.from(json['popularFeatures'] ?? []),
      openTime: json['openTime'] ?? '06:00 AM',
      closeTime: json['closeTime'] ?? '10:00 PM',
      isPopular: json['isPopular'] ?? false,
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'galleryImages': galleryImages,
      'location': location,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'pricePerHour': pricePerHour,
      'rating': rating,
      'totalReviews': totalReviews,
      'sports': sports,
      'sportTypes': sportTypes,
      'facilities': facilities,
      'popularFeatures': popularFeatures,
      'openTime': openTime,
      'closeTime': closeTime,
      'isPopular': isPopular,
      'isFavorite': isFavorite,
    };
  }
}