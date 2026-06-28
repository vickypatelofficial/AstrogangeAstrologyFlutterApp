class HoroscopeMonthlyModel {
  HoroscopeMonthlyModel({
      this.status, 
      this.response, 
      this.callsRemaining,});

  HoroscopeMonthlyModel.fromJson(dynamic json) {
    status = json['status'];
    response = json['response'] != null ? Response.fromJson(json['response']) : null;
    callsRemaining = json['callsRemaining'];
  }
  num? status;
  Response? response;
  num? callsRemaining;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    if (response != null) {
      map['response'] = response?.toJson();
    }
    map['callsRemaining'] = callsRemaining;
    return map;
  }

}

class Response {
  Response({
      this.challengingDays, 
      this.horoscopeData,
      this.month, 
      this.standoutDays,});

  Response.fromJson(dynamic json) {
    challengingDays = json['challenging_days'];
    horoscopeData = json['horoscope_data'];
    month = json['month'];
    standoutDays = json['standout_days'];
  }
  String? challengingDays;
  String? horoscopeData;
  String? month;
  String? standoutDays;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['challenging_days'] = challengingDays;
    map['horoscope_data'] = horoscopeData;
    map['month'] = month;
    map['standout_days'] = standoutDays;
    return map;
  }

}