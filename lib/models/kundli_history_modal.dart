// To parse this JSON data, do
//
//     final kundliHistoryModal = kundliHistoryModalFromJson(jsonString);

import 'dart:convert';

KundliHistoryModal kundliHistoryModalFromJson(String str) => KundliHistoryModal.fromJson(json.decode(str));

String kundliHistoryModalToJson(KundliHistoryModal data) => json.encode(data.toJson());

class KundliHistoryModal {
    String? message;
    bool? success;
    List<Datum>? data;

    KundliHistoryModal({
        this.message,
        this.success,
        this.data,
    });

    factory KundliHistoryModal.fromJson(Map<String, dynamic> json) => KundliHistoryModal(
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
    int? userId;
    String? apiName;
    String? description;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.userId,
        this.apiName,
        this.description,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        userId: json["user_id"],
        apiName: json["api_name"],
        description: json["description"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "api_name": apiName,
        "description": description,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
