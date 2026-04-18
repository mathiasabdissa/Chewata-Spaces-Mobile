class CompletedBookingModel {
  int? id;
  Court? court;
  String? date;
  String? startTime;
  String? endTime;
  int? durationHours;
  User? user;
  int? paidAmount;
  int? totalAmount;
  int? balanceDue;
  String? status;
  String? notes;
  String? createdAt;
  String? updatedAt;

  String? currencySymbol;

  CompletedBookingModel(
      {this.id,
      this.court,
      this.date,
      this.startTime,
   
      this.endTime,
      this.durationHours,
      this.user,
      this.paidAmount,
      this.totalAmount,
      this.balanceDue,
      this.status,
      this.notes,
      this.createdAt,
      this.updatedAt,
      this.currencySymbol});

  CompletedBookingModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    court = json['court'] != null ? new Court.fromJson(json['court']) : null;
    date = json['date'];
    startTime = json['start_time'];
 
    endTime = json['end_time'];
    durationHours = json['duration_hours'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    paidAmount = json['paid_amount'];
    totalAmount = json['total_amount'];
    balanceDue = json['balance_due'];
    status = json['status'];
    notes = json['notes'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    currencySymbol = json['currency_symbol'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    if (this.court != null) {
      data['court'] = this.court!.toJson();
    }
    data['date'] = this.date;
    data['start_time'] = this.startTime;
    data['end_time'] = this.endTime;
    data['duration_hours'] = this.durationHours;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    data['paid_amount'] = this.paidAmount;
    
    data['total_amount'] = this.totalAmount;
    data['balance_due'] = this.balanceDue;
    data['status'] = this.status;
    data['notes'] = this.notes;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['currency_symbol'] = this.currencySymbol;
    return data;
  }
}

class Court {
  int? id;
  String? name;
  String? ground;
  String? groundAddress;
  double? groundLatitude;
  double? groundLongitude;
  String? category;
    String? groundImage;
  int? ratePerHour;

  Court(
      {this.id,
      this.name,
      this.ground,
      this.groundAddress,
      this.groundLatitude,
      this.groundImage,
      this.groundLongitude,
      this.category,
      this.ratePerHour});

  Court.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    ground = json['ground'];
    groundAddress = json['ground_address'];
    groundLatitude = json['ground_latitude'];
    groundLongitude = json['ground_longitude'];
       groundImage = json['ground_image'];
    category = json['category'];
    ratePerHour = json['rate_per_hour'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['ground'] = this.ground;
    data['ground_image'] = this.groundImage;
    data['ground_address'] = this.groundAddress;
    data['ground_latitude'] = this.groundLatitude;
    data['ground_longitude'] = this.groundLongitude;
    data['category'] = this.category;
    data['rate_per_hour'] = this.ratePerHour;
    return data;
  }
}

class User {
  int? id;
  String? name;
  String? email;
  String? contactNo;

  User({this.id, this.name, this.email, this.contactNo});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    contactNo = json['contact_no'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['contact_no'] = this.contactNo;
    return data;
  }
}
