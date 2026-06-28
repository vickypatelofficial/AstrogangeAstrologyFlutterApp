// To parse this JSON data, do
//
//     final astroSkillsModal = astroSkillsModalFromJson(jsonString);

import 'dart:convert';

AstroSkillsModal astroSkillsModalFromJson(String str) => AstroSkillsModal.fromJson(json.decode(str));

String astroSkillsModalToJson(AstroSkillsModal data) => json.encode(data.toJson());

class AstroSkillsModal {
    String? message;
    bool? success;
    List<Datum>? data;

    AstroSkillsModal({
        this.message,
        this.success,
        this.data,
    });

    factory AstroSkillsModal.fromJson(Map<String, dynamic> json) => AstroSkillsModal(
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
    int? status;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.name,
        this.status,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
