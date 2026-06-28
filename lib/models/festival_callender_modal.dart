// To parse this JSON data, do
//
//     final festivalCallenderModal = festivalCallenderModalFromJson(jsonString);

import 'dart:convert';

FestivalCallenderModal festivalCallenderModalFromJson(String str) => FestivalCallenderModal.fromJson(json.decode(str));

String festivalCallenderModalToJson(FestivalCallenderModal data) => json.encode(data.toJson());

class FestivalCallenderModal {
    String? message;
    bool? success;
    List<Datum>? data;

    FestivalCallenderModal({
        this.message,
        this.success,
        this.data,
    });

    factory FestivalCallenderModal.fromJson(Map<String, dynamic> json) => FestivalCallenderModal(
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
    int? langId;
    String? name;
    String? description;
    int? status;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.langId,
        this.name,
        this.description,
        this.status,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        langId: json["lang_id"],
        name: json["name"],
        description: json["description"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "lang_id": langId,
        "name": name,
        "description": description,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
