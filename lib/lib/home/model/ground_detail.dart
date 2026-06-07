class GroundDetailModel {
  int? id;
  String? name;
  String? address;
  String? latitude;
  String? longitude;
  String? image;
  String? description;
  bool? parkingAvailable;
  bool? cameraAllowed;
  bool? waitingArea;
  bool? changingRoom;
  bool? securityLocker;
  List<Courts>? courts;

  GroundDetailModel(
      {this.id,
      this.name,
      this.address,
      this.latitude,
      this.longitude,
      this.image,
      this.description,
      this.parkingAvailable,
      this.cameraAllowed,
      this.waitingArea,
      this.changingRoom,
      this.securityLocker,
      this.courts});

  GroundDetailModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    address = json['address'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    image = json['image'];
    description = json['description'];
    parkingAvailable = json['parking_available'];
    cameraAllowed = json['camera_allowed'];
    waitingArea = json['waiting_area'];
    changingRoom = json['changing_room'];
    securityLocker = json['security_locker'];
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
    data['description'] = this.description;
    data['parking_available'] = this.parkingAvailable;
    data['camera_allowed'] = this.cameraAllowed;
    data['waiting_area'] = this.waitingArea;
    data['changing_room'] = this.changingRoom;
    data['security_locker'] = this.securityLocker;
    if (this.courts != null) {
      data['courts'] = this.courts!.map((v) => v.toJson()).toList();
    }
    return data;
  }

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
}

class Courts {
  int? id;
  String? name;
  String? image;
  List<String>? images;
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
      this.image,
      this.images,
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
    image = json['image'];
    if (json['images'] != null) {
      images = List<String>.from(json['images']);
    }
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
    data['image'] = this.image;
    data['images'] = this.images;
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
