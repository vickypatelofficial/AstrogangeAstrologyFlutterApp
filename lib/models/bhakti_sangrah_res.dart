// To parse this JSON data, do
//
//     final baktiSangrahResponse = baktiSangrahResponseFromJson(jsonString);

import 'dart:convert';

BaktiSangrahResponse baktiSangrahResponseFromJson(String str) => BaktiSangrahResponse.fromJson(json.decode(str));

String baktiSangrahResponseToJson(BaktiSangrahResponse data) => json.encode(data.toJson());

class BaktiSangrahResponse {
    String? message;
    bool? success;
    List<Datum>? data;

    BaktiSangrahResponse({
        this.message,
        this.success,
        this.data,
    });

    factory BaktiSangrahResponse.fromJson(Map<String, dynamic> json) => BaktiSangrahResponse(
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
    String? slug;
    String? metaTitle;
    String? metaKeyword;
    String? metaDesc;
    int? isHome;
    int? status;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.langId,
        this.name,
        this.slug,
        this.metaTitle,
        this.metaKeyword,
        this.metaDesc,
        this.isHome,
        this.status,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        langId: json["lang_id"],
        name: json["name"],
        slug: json["slug"],
        metaTitle: json["meta_title"],
        metaKeyword: json["meta_keyword"],
        metaDesc: json["meta_desc"],
        isHome: json["is_home"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "lang_id": langId,
        "name": name,
        "slug": slug,
        "meta_title": metaTitle,
        "meta_keyword": metaKeyword,
        "meta_desc": metaDesc,
        "is_home": isHome,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
