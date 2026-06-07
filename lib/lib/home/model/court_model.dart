class CourtModel {
  int? id;
  String? name;
  String? image;
  List<String>? images;
  String? ratePerHour;
  String? openingTime;
  String? closingTime;
  String? currencySymbol;
  int? groundId;
  String? groundName;
  String? groundAddress;
  String? groundImage;
  int? categoryId;
  String? categoryName;
  String? categoryImage;

  CourtModel({
    this.id,
    this.name,
    this.image,
    this.images,
    this.ratePerHour,
    this.openingTime,
    this.closingTime,
    this.currencySymbol,
    this.groundId,
    this.groundName,
    this.groundAddress,
    this.groundImage,
    this.categoryId,
    this.categoryName,
    this.categoryImage,
  });

  CourtModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    if (json['images'] != null) {
      images = List<String>.from(json['images']);
    }
    ratePerHour = json['rate_per_hour'];
    openingTime = json['opening_time'];
    closingTime = json['closing_time'];
    currencySymbol = json['currency_symbol'];
    groundId = json['ground_id'];
    groundName = json['ground_name'];
    groundAddress = json['ground_address'];
    groundImage = json['ground_image'];
    categoryId = json['category_id'];
    categoryName = json['category_name'];
    categoryImage = json['category_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['image'] = image;
    data['images'] = images;
    data['rate_per_hour'] = ratePerHour;
    data['opening_time'] = openingTime;
    data['closing_time'] = closingTime;
    data['currency_symbol'] = currencySymbol;
    data['ground_id'] = groundId;
    data['ground_name'] = groundName;
    data['ground_address'] = groundAddress;
    data['ground_image'] = groundImage;
    data['category_id'] = categoryId;
    data['category_name'] = categoryName;
    data['category_image'] = categoryImage;
    return data;
  }
}
