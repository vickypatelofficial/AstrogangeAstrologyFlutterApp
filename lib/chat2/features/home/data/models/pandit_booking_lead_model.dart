import 'dart:convert';

PanditBookingLeadModel panditBookingLeadModelFromJson(String str) =>
    PanditBookingLeadModel.fromJson(json.decode(str));

String panditBookingLeadModelToJson(PanditBookingLeadModel data) =>
    json.encode(data.toJson());

class PanditBookingLeadModel {
  String? message;
  bool? success;
  List<PanditLeadDatum>? data;

  PanditBookingLeadModel({
    this.message,
    this.success,
    this.data,
  });

  factory PanditBookingLeadModel.fromJson(Map<String, dynamic> json) =>
      PanditBookingLeadModel(
        message: json["message"],
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<PanditLeadDatum>.from(
                json["data"]!.map((x) => PanditLeadDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class PanditLeadDatum {
  dynamic id;
  String? pujaType;
  String? pujaMode;
  String? name;
  String? location;
  String? phone;
  String? email;
  String? isPujaSamagri;
  String? date;
  String? time;
  String? pincode;
  DateTime? createdAt;
  DateTime? updatedAt;

  PanditLeadDatum({
    this.id,
    this.pujaType,
    this.pujaMode,
    this.name,
    this.location,
    this.phone,
    this.email,
    this.isPujaSamagri,
    this.date,
    this.time,
    this.pincode,
    this.createdAt,
    this.updatedAt,
  });

  factory PanditLeadDatum.fromJson(Map<String, dynamic> json) =>
      PanditLeadDatum(
        id: json["id"],
        pujaType: json["puja_type"],
        pujaMode: json["puja_mode"],
        name: json["name"],
        location: json["location"],
        phone: json["phone"],
        email: json["email"],
        isPujaSamagri: json["is_puja_samagri"],
        date: json["date"],
        time: json["time"],
        pincode: json["pincode"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "puja_type": pujaType,
        "puja_mode": pujaMode,
        "name": name,
        "location": location,
        "phone": phone,
        "email": email,
        "is_puja_samagri": isPujaSamagri,
        "date": date,
        "time": time,
        "pincode": pincode,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
