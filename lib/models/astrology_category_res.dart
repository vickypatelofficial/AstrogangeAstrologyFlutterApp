// To parse this JSON data, do
//
//     final astrologyCategoryResponse = astrologyCategoryResponseFromJson(jsonString);

import 'dart:convert';

AstrologyCategoryResponse astrologyCategoryResponseFromJson(String str) => AstrologyCategoryResponse.fromJson(json.decode(str));

String astrologyCategoryResponseToJson(AstrologyCategoryResponse data) => json.encode(data.toJson());

class AstrologyCategoryResponse {
    String? message;
    bool? success;
    List<Datum>? data;

    AstrologyCategoryResponse({
        this.message,
        this.success,
        this.data,
    });

    factory AstrologyCategoryResponse.fromJson(Map<String, dynamic> json) => AstrologyCategoryResponse(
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
    String? description;
    int? isHome;
    int? status;
    String? metaTitle;
    String? metaKeyword;
    String? metaDesc;
    String? slug;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.langId,
        this.name,
        this.image,
        this.description,
        this.isHome,
        this.status,
        this.metaTitle,
        this.metaKeyword,
        this.metaDesc,
        this.slug,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        langId: json["lang_id"],
        name: json["name"],
        image: json["image"],
        description: json["description"],
        isHome: json["is_home"],
        status: json["status"],
        metaTitle: json["meta_title"],
        metaKeyword: json["meta_keyword"],
        metaDesc: json["meta_desc"],
        slug: json["slug"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "lang_id": langId,
        "name": name,
        "image": image,
        "description": description,
        "is_home": isHome,
        "status": status,
        "meta_title": metaTitle,
        "meta_keyword": metaKeyword,
        "meta_desc": metaDesc,
        "slug": slug,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
