class PopularGroundsModel {
  int? id;
  String? name;
  String? address;
  String? latitude;
  String? longitude;
  String? image;
  bool? isPopular;
  List<Courts>? courts;

  PopularGroundsModel(
      {this.id,
      this.name,
      this.address,
      this.latitude,
      this.longitude,
      this.image,
      this.isPopular = true,
      this.courts});

  PopularGroundsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    address = json['address'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    image = json['image'];
    if (json['courts'] != null) {
      courts = <Courts>[];
      json['courts'].forEach((v) {
        courts!.add(new Courts.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['address'] = this.address;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['image'] = this.image;
    if (this.courts != null) {
      data['courts'] = this.courts!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  // Helper getters for UI compatibility
  String get location => address ?? 'Unknown Location';
  String get imageUrl => image ?? '';
  
  double get pricePerHour {
    if (courts != null && courts!.isNotEmpty) {
      return double.tryParse(courts![0].ratePerHour ?? '0') ?? 0.0;
    }
    return 0.0;
  }

  String get currencySymbol {
    if (courts != null && courts!.isNotEmpty) {
      return courts![0].currencySymbol ?? '\$';
    }
    return '\$';
  }

  String get openTime => (courts != null && courts!.isNotEmpty) ? courts![0].openingTime ?? '09:00 AM' : '09:00 AM';
  String get closeTime => (courts != null && courts!.isNotEmpty) ? courts![0].closingTime ?? '10:00 PM' : '10:00 PM';
  
  List<String> get sports {
    if (courts != null) {
      // Return unique category icons (or names if icons are unavailable)
      return courts!.map((c) => _getEmojiForCategory(c.categoryName)).toSet().toList();
    }
    return ['⚽'];
  }

  List<String> get sportTypes {
     if (courts != null) {
      return courts!.map((c) => c.categoryName ?? '').where((name) => name.isNotEmpty).toSet().toList();
    }
    return [];
  }

  // Mock data for missing API fields
  double get rating => 4.5;
  int get totalReviews => 120;
  bool get isFavorite => false;
  String get description => "Experience top-tier sporting facilities at $name. Our grounds are equipped with modern amenities and maintain high standards for an exceptional playing experience.";
  List<String> get galleryImages => image != null ? [image!] : [];
  List<String> get facilities => ['Parking', 'Drinking Water', 'Floodlights', 'Changing Room'];
  List<String> get popularFeatures => ['Professional Turf', 'Prime Location'];

  String _getEmojiForCategory(String? category) {
    switch (category?.toLowerCase()) {
      case 'cricket': return '🏏';
      case 'football': return '⚽';
      case 'basketball': return '🏀';
      case 'volleyball': return '🏐';
      case 'tennis': return '🎾';
      case 'badminton': return '🏸';
      case 'padel': return '🎾';
      default: return '⚽';
    }
  }
}

class Courts {
  int? id;
  String? name;
  int? categoryId;
  String? categoryName;
  String? categoryImage;
  String? ratePerHour;
  String? openingTime;
  String? closingTime;
  String? currencySymbol;

  Courts(
      {this.id,
      this.name,
      this.categoryId,
      this.categoryName,
      this.categoryImage,
      this.ratePerHour,
      this.openingTime,
      this.closingTime,
      this.currencySymbol});

  Courts.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    categoryId = json['category_id'];
    categoryName = json['category_name'];
    categoryImage = json['category_image'];
    ratePerHour = json['rate_per_hour'];
    openingTime = json['opening_time'];
    closingTime = json['closing_time'];
    currencySymbol = json['currency_symbol'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['category_id'] = this.categoryId;
    data['category_name'] = this.categoryName;
    data['category_image'] = this.categoryImage;
    data['rate_per_hour'] = this.ratePerHour;
    data['opening_time'] = this.openingTime;
    data['closing_time'] = this.closingTime;
    data['currency_symbol'] = this.currencySymbol;
    return data;
  }
}
