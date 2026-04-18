class ProfileModel {
  int? id;
  String? name;
  String? email;
  String? contactNo;
  String? picture;

  ProfileModel({this.id, this.name, this.email, this.contactNo, this.picture});

  ProfileModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    contactNo = json['contact_no'];
    picture = json['picture'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['contact_no'] = this.contactNo;
    data['picture'] = this.picture;
    return data;
  }
}
