// KundliMatchData class with JSON serialization
import 'package:sjdvs/utils/common_mehtods.dart';

class KundliMatchData {
  final String? boyName;
  final String? boyDob;
  final String? boyTob;
  final String? boyTz;
  final String? boyLat;
  final String? boyLong;
  final String? boyPlace;
  final String? girlName;
  final String? girlDob;
  final String? girlTob;
  final String? girlTz;
  final String? girlLat;
  final String? girlLong;
  final String? girlPlace;
  final String? language;

  KundliMatchData({
    this.boyName,
    this.boyDob,
    this.boyTob,
    this.boyTz,
    this.boyLat,
    this.boyLong,
    this.boyPlace,
    this.girlName,
    this.girlDob,
    this.girlTob,
    this.girlTz,
    this.girlLat,
    this.girlLong,
    this.girlPlace,
    this.language,
  });

  // Convert a KundliMatchData object into a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'boyName': boyName,
      'boyDob': boyDob,
      'boyTob': boyTob,
      'boyTz': boyTz,
      'boyLat': boyLat,
      'boyLong': boyLong,
      'boyPlace': boyPlace,
      'girlName': girlName,
      'girlDob': girlDob,
      'girlTob': girlTob,
      'girlTz': girlTz,
      'girlLat': girlLat,
      'girlLong': girlLong,
      'girlPlace': girlPlace,
      'language': language,
    };
  }

  // Convert a JSON map into a KundliMatchData object.
  factory KundliMatchData.fromJson(Map<String, dynamic> json) {
    return KundliMatchData(
      boyName: json['boyName'],
      boyDob: json['boyDob'],
      boyTob: json['boyTob'],
      boyTz: json['boyTz'],
      boyLat: json['boyLat'],
      boyLong: json['boyLong'],
      boyPlace: json['boyPlace'],
      girlName: json['girlName'],
      girlDob: json['girlDob'],
      girlTob: json['girlTob'],
      girlTz: json['girlTz'],
      girlLat: json['girlLat'],
      girlLong: json['girlLong'],
      girlPlace: json['girlPlace'],
      language: json['language'],
    );
  }
}




class KundliData {
  final String name;
  final String dob;
  final String tob;
  final String timeZone;
  final String latitude;
  final String longitude;
  final String place;
  final String language;

  KundliData(this.name, this.dob, this.tob, this.timeZone, this.latitude,
      this.longitude, this.place, this.language);

  // Convert a KundliData object into a JSON map
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'dob': dob,
      'tob': tob,
      'timeZone': timeZone,
      'latitude': latitude,
      'longitude': longitude,
      'place': place,
      'language': language,
    };
  }

  // Create a KundliData object from a JSON map
  factory KundliData.fromJson(Map<String, dynamic> json) {
    return KundliData(
      json['name'],
      json['dob'],
      json['tob'],
      json['timeZone'],
      json['latitude'],
      json['longitude'],
      json['place'],
      json['language'],
    );
  }
}
