// To parse this JSON data, do
//
//     final pujaSamagriCategoryResponse = pujaSamagriCategoryResponseFromJson(jsonString);

import 'dart:convert';

PujaSamagriCategoryResponse pujaSamagriCategoryResponseFromJson(String str) => PujaSamagriCategoryResponse.fromJson(json.decode(str));

String pujaSamagriCategoryResponseToJson(PujaSamagriCategoryResponse data) => json.encode(data.toJson());

class PujaSamagriCategoryResponse {
    String? message;
    bool? success;
    List<Datum>? data;

    PujaSamagriCategoryResponse({
        this.message,
        this.success,
        this.data,
    });

    factory PujaSamagriCategoryResponse.fromJson(Map<String, dynamic> json) => PujaSamagriCategoryResponse(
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
    String? title;
    String? image;
    String? description;
    int? status;
    int? isHome;
    String? slug;
    String? metaTitle;
    String? metaKeyword;
    String? metaDesc;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.langId,
        this.title,
        this.image,
        this.description,
        this.status,
        this.isHome,
        this.slug,
        this.metaTitle,
        this.metaKeyword,
        this.metaDesc,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        langId: json["lang_id"],
        title: json["title"],
        image: json["image"],
        description: json["description"],
        status: json["status"],
        isHome: json["is_home"],
        slug: json["slug"],
        metaTitle: json["meta_title"],
        metaKeyword: json["meta_keyword"],
        metaDesc: json["meta_desc"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "lang_id": langId,
        "title": title,
        "image": image,
        "description": description,
        "status": status,
        "is_home": isHome,
        "slug": slug,
        "meta_title": metaTitle,
        "meta_keyword": metaKeyword,
        "meta_desc": metaDesc,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
