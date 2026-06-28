class HoroscopeWeeklyModel {
  HoroscopeWeeklyModel({
      this.status, 
      this.response, 
      this.callsRemaining,});

  HoroscopeWeeklyModel.fromJson(dynamic json) {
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
    this.week,
    this.horoscopeData,});

  Response.fromJson(dynamic json) {
    week = json['week'];
    horoscopeData = json['horoscope_data'];
  }
  String? week;
  String? horoscopeData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['week'] = week;
    map['horoscope_data'] = horoscopeData;
    return map;
  }

}