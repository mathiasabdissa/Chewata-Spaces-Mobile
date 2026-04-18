// lib/data/dummy_data.dart

import 'package:play_ora/lib/home/model/review_model.dart';

import 'category_model.dart';
import 'ground_model.dart';

class DummyData {
  static List<CategoryModel> categories = [
    CategoryModel(id: '1', name: 'Football', icon: '⚽', color: '#FFF4E6'),
    CategoryModel(id: '2', name: 'Tennis', icon: '🎾', color: '#E8F5E9'),
    CategoryModel(id: '3', name: 'Basketball', icon: '🏀', color: '#FFE8E0'),
    CategoryModel(id: '4', name: 'Volleyball', icon: '🏐', color: '#E3F2FD'),
    CategoryModel(id: '5', name: 'Cricket', icon: '🏏', color: '#FFF3E0'),
    CategoryModel(id: '6', name: 'Badminton', icon: '🏸', color: '#F3E5F5'),
    CategoryModel(id: '7', name: 'Swimming', icon: '🏊', color: '#E0F7FA'),
    CategoryModel(id: '8', name: 'Golf', icon: '⛳', color: '#E8F5E9'),
  ];

  static List<GroundModel> grounds = [
    GroundModel(
      id: '1',
      name: 'Hover Ground',
      description: 'Premium football ground with FIFA-standard turf. Perfect for professional matches and training sessions. The ground is well-maintained with proper drainage system and night lighting facilities.',
      imageUrl: 'https://images.unsplash.com/photo-1459865264687-595d652de67e?w=800',
      galleryImages: [
        'https://images.unsplash.com/photo-1459865264687-595d652de67e?w=800',
        'https://images.unsplash.com/photo-1529900748604-07564a03e7a6?w=800',
        'https://images.unsplash.com/photo-1551958219-acbc608c6377?w=800',
      ],
      location: 'Fairfield',
      address: '123 Sports Avenue, Fairfield, CA 94533',
      pricePerHour: 50.0,
      rating: 4.8,
      totalReviews: 128,
      sports: ['⚽', '🏐'],
      sportTypes: ['Football', 'Volleyball'],
      facilities: ['Parking', 'Changing Room', 'Shower', 'Floodlights', 'First Aid', 'Drinking Water', 'Cafeteria'],
      popularFeatures: ['Night Matches', 'Online Booking', 'Equipment Rental', 'Coaching Available'],
      isPopular: true,
    ),
    GroundModel(
      id: '2',
      name: 'Sport Bar Arena',
      description: 'Multi-sport complex with state-of-the-art facilities. Host your next tournament here with our professional-grade courts and grounds.',
      imageUrl: 'https://images.unsplash.com/photo-1529900748604-07564a03e7a6?w=800',
      galleryImages: [
        'https://images.unsplash.com/photo-1529900748604-07564a03e7a6?w=800',
        'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=800',
      ],
      location: 'Downtown',
      address: '456 Arena Street, Downtown, CA 94102',
      pricePerHour: 75.0,
      rating: 4.6,
      totalReviews: 95,
      sports: ['⚽', '🏀', '🎾'],
      sportTypes: ['Football', 'Basketball', 'Tennis'],
      facilities: ['Parking', 'Locker Room', 'Pro Shop', 'Restaurant', 'VIP Lounge'],
      popularFeatures: ['Tournament Hosting', 'Live Streaming', 'Instant Booking'],
      isPopular: true,
    ),
    GroundModel(
      id: '3',
      name: 'Green Valley Tennis Club',
      description: 'Premium tennis courts with clay and hard court options. Coaching available for all skill levels.',
      imageUrl: 'https://images.unsplash.com/photo-1551958219-acbc608c6377?w=800',
      galleryImages: [
        'https://images.unsplash.com/photo-1551958219-acbc608c6377?w=800',
      ],
      location: 'Green Valley',
      address: '789 Tennis Lane, Green Valley, CA 94520',
      pricePerHour: 40.0,
      rating: 4.9,
      totalReviews: 210,
      sports: ['🎾'],
      sportTypes: ['Tennis'],
      facilities: ['Parking', 'Pro Shop', 'Ball Machine', 'Coaching'],
      popularFeatures: ['Clay Courts', 'Night Play', 'Membership Plans'],
      isPopular: true,
    ),
    GroundModel(
      id: '4',
      name: 'City Basketball Court',
      description: 'Indoor basketball court with professional-grade flooring and equipment.',
      imageUrl: 'https://images.unsplash.com/photo-1546519638-68e109498ffc?w=800',
      galleryImages: [],
      location: 'City Center',
      address: '321 Court Street, City Center, CA 94103',
      pricePerHour: 60.0,
      rating: 4.5,
      totalReviews: 78,
      sports: ['🏀'],
      sportTypes: ['Basketball'],
      facilities: ['AC', 'Scoreboard', 'Seating', 'Locker Room'],
      popularFeatures: ['Indoor Court', '3v3 Games', 'League Matches'],
      isPopular: false,
    ),
    GroundModel(
      id: '5',
      name: 'Sunset Volleyball Beach',
      description: 'Beach volleyball courts with ocean view. Perfect for recreational and competitive play.',
      imageUrl: 'https://images.unsplash.com/photo-1612872087720-bb876e2e67d1?w=800',
      galleryImages: [],
      location: 'Sunset Beach',
      address: '555 Beach Road, Sunset Beach, CA 94066',
      pricePerHour: 35.0,
      rating: 4.7,
      totalReviews: 156,
      sports: ['🏐'],
      sportTypes: ['Volleyball'],
      facilities: ['Beach Access', 'Shower', 'Parking', 'Equipment Rental'],
      popularFeatures: ['Beach Volleyball', 'Sunset Games', 'Tournaments'],
      isPopular: true,
    ),
  ];

  static List<ReviewModel> getReviewsForGround(dynamic groundId) {
    return [
      ReviewModel(
        id: '1',
        groundId: groundId,
        userId: 'u1',
        userName: 'John Smith',
        userImage: 'https://i.pravatar.cc/150?img=1',
        rating: 5.0,
        comment: 'Amazing ground! The turf quality is exceptional and the facilities are top-notch. Definitely coming back!',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      ReviewModel(
        id: '2',
        groundId: groundId,
        userId: 'u2',
        userName: 'Sarah Johnson',
        userImage: 'https://i.pravatar.cc/150?img=5',
        rating: 4.5,
        comment: 'Great experience overall. The booking process was smooth and the staff was very helpful.',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      ReviewModel(
        id: '3',
        groundId: groundId,
        userId: 'u3',
        userName: 'Mike Davis',
        userImage: 'https://i.pravatar.cc/150?img=8',
        rating: 4.0,
        comment: 'Good facilities but parking can be challenging during peak hours. Otherwise, excellent venue.',
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
      ReviewModel(
        id: '4',
        groundId: groundId,
        userId: 'u4',
        userName: 'Emily Brown',
        userImage: 'https://i.pravatar.cc/150?img=9',
        rating: 5.0,
        comment: 'Best sports ground in the area! Love the night lighting and the cafeteria options.',
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
      ),
      ReviewModel(
        id: '5',
        groundId: groundId,
        userId: 'u5',
        userName: 'David Wilson',
        userImage: 'https://i.pravatar.cc/150?img=12',
        rating: 4.5,
        comment: 'Organized my team practice here. Everything was perfect from booking to playing.',
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
      ),
    ];
  }

  static List<GroundModel> getGroundsByCategory(String categoryName) {
    return grounds.where((ground) =>
        ground.sportTypes.any((sport) =>
        sport.toLowerCase() == categoryName.toLowerCase()
        )
    ).toList();
  }

  static List<GroundModel> getPopularGrounds() {
    return grounds.where((ground) => ground.isPopular).toList();
  }
}