// To parse this JSON data, do
//
//     final pujasResponse = pujasResponseFromJson(jsonString);

import 'dart:convert';

PujasResponse pujasResponseFromJson(String str) => PujasResponse.fromJson(json.decode(str));

String pujasResponseToJson(PujasResponse data) => json.encode(data.toJson());

class PujasResponse {
    String? message;
    bool? success;
    List<Datum>? data;

    PujasResponse({
        this.message,
        this.success,
        this.data,
    });

    factory PujasResponse.fromJson(Map<String, dynamic> json) => PujasResponse(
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
    String? image;
    String? description;
    String? dakshinaPrice;
    String? dakshinaSamagriPrice;
    String? slug;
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
        this.image,
        this.description,
        this.dakshinaPrice,
        this.dakshinaSamagriPrice,
        this.slug,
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
        image: json["image"],
        description: json["description"],
        dakshinaPrice: json["dakshina_price"],
        dakshinaSamagriPrice: json["dakshina_samagri_price"],
        slug: json["slug"],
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
        "image": image,
        "description": description,
        "dakshina_price": dakshinaPrice,
        "dakshina_samagri_price": dakshinaSamagriPrice,
        "slug": slug,
        "status": status,
        "meta_title": metaTitle,
        "meta_keyword": metaKeyword,
        "meta_desc": metaDesc,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
