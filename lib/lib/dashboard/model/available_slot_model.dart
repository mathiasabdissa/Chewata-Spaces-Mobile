class AvailableSlotModel {
  Court? court;
  String? date;
  List<Slot>? slots;

  AvailableSlotModel({this.court, this.date, this.slots});

  AvailableSlotModel.fromJson(Map<String, dynamic> json) {
    court = json['court'] != null ? Court.fromJson(json['court']) : null;
    date = json['date'];
    if (json['slots'] != null) {
      slots = <Slot>[];
      json['slots'].forEach((v) {
        slots!.add(Slot.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (court != null) {
      data['court'] = court!.toJson();
    }
    data['date'] = date;
    if (slots != null) {
      data['slots'] = slots!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Court {
  int? id;
  String? name;
  int? ratePerHour;
  String? openingTime;
  String? closingTime;

  Court(
      {this.id,
      this.name,
      this.ratePerHour,
      this.openingTime,
      this.closingTime});

  Court.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    ratePerHour = json['rate_per_hour'];
    openingTime = json['opening_time'];
    closingTime = json['closing_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['rate_per_hour'] = ratePerHour;
    data['opening_time'] = openingTime;
    data['closing_time'] = closingTime;
    return data;
  }
}

class Slot {
  String? startTime;
  String? endTime;
  bool? available;

  Slot({this.startTime, this.endTime, this.available});

  Slot.fromJson(Map<String, dynamic> json) {
    startTime = json['start_time'];
    endTime = json['end_time'];
    available = json['available'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['start_time'] = startTime;
    data['end_time'] = endTime;
    data['available'] = available;
    return data;
  }
}
