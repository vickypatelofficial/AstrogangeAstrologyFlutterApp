// To parse this JSON data, do
//
//     final gallaryCategoryResponse = gallaryCategoryResponseFromJson(jsonString);

import 'dart:convert';

GallaryCategoryResponse gallaryCategoryResponseFromJson(String str) => GallaryCategoryResponse.fromJson(json.decode(str));

String gallaryCategoryResponseToJson(GallaryCategoryResponse data) => json.encode(data.toJson());

class GallaryCategoryResponse {
    String? message;
    bool? success;
    List<Datum>? data;

    GallaryCategoryResponse({
        this.message,
        this.success,
        this.data,
    });

    factory GallaryCategoryResponse.fromJson(Map<String, dynamic> json) => GallaryCategoryResponse(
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
    String? image;
    int? isHome;
    int? status;
    String? slug;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.langId,
        this.name,
        this.image,
        this.isHome,
        this.status,
        this.slug,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        langId: json["lang_id"],
        name: json["name"],
        image: json["image"],
        isHome: json["is_home"],
        status: json["status"],
        slug: json["slug"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "lang_id": langId,
        "name": name,
        "image": image,
        "is_home": isHome,
        "status": status,
        "slug": slug,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
