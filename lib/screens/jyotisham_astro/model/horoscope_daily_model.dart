class HoroscopeDailyModel {
  HoroscopeDailyModel({
      this.status, 
      this.response, 
      this.callsRemaining,});

  HoroscopeDailyModel.fromJson(dynamic json) {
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
      this.date, 
      this.horoscopeData,});

  Response.fromJson(dynamic json) {
    date = json['date'];
    horoscopeData = json['horoscope_data'];
  }
  String? date;
  String? horoscopeData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['date'] = date;
    map['horoscope_data'] = horoscopeData;
    return map;
  }

}