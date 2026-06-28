// To parse this JSON data, do
//
//     final astroCategoriesModel = astroCategoriesModelFromJson(jsonString);

import 'dart:convert';

AstroCategoriesModel astroCategoriesModelFromJson(String str) => AstroCategoriesModel.fromJson(json.decode(str));

String astroCategoriesModelToJson(AstroCategoriesModel data) => json.encode(data.toJson());

class AstroCategoriesModel {
    String? message;
    bool? success;
    List<Datum>? data;

    AstroCategoriesModel({
        this.message,
        this.success,
        this.data,
    });

    factory AstroCategoriesModel.fromJson(Map<String, dynamic> json) => AstroCategoriesModel(
        message: json["message"],
        success: json["success"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "success": success,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class Datum {
    int? id;
    String? name;
    String? icon;
    int? status;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.name,
        this.icon,
        this.status,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        icon: json["icon"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "icon": icon,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
