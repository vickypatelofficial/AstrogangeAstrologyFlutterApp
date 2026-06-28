// To parse this JSON data, do
//
//     final astrologyListResponse = astrologyListResponseFromJson(jsonString);

import 'dart:convert';

AstrologyListResponse astrologyListResponseFromJson(String str) => AstrologyListResponse.fromJson(json.decode(str));

String astrologyListResponseToJson(AstrologyListResponse data) => json.encode(data.toJson());

class AstrologyListResponse {
    String? message;
    bool? success;
    List<Datum>? data;

    AstrologyListResponse({
        this.message,
        this.success,
        this.data,
    });

    factory AstrologyListResponse.fromJson(Map<String, dynamic> json) => AstrologyListResponse(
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
    int? categoryId;
    String? title;
    String? image1;
    String? image2;
    String? description;
    String? slug;
    int? isHome;
    int? status;
    String? metaTitle;
    String? metaKeyword;
    String? metaDesc;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.langId,
        this.categoryId,
        this.title,
        this.image1,
        this.image2,
        this.description,
        this.slug,
        this.isHome,
        this.status,
        this.metaTitle,
        this.metaKeyword,
        this.metaDesc,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        langId: json["lang_id"],
        categoryId: json["category_id"],
        title: json["title"],
        image1: json["image1"],
        image2: json["image2"],
        description: json["description"],
        slug: json["slug"],
        isHome: json["is_home"],
        status: json["status"],
        metaTitle: json["meta_title"],
        metaKeyword: json["meta_keyword"],
        metaDesc: json["meta_desc"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "lang_id": langId,
        "category_id": categoryId,
        "title": title,
        "image1": image1,
        "image2": image2,
        "description": description,
        "slug": slug,
        "is_home": isHome,
        "status": status,
        "meta_title": metaTitle,
        "meta_keyword": metaKeyword,
        "meta_desc": metaDesc,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
