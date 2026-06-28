// To parse this JSON data, do
//
//     final baktiSangrahDetailResponse = baktiSangrahDetailResponseFromJson(jsonString);

import 'dart:convert';

BaktiSangrahDetailResponse baktiSangrahDetailResponseFromJson(String str) =>
    BaktiSangrahDetailResponse.fromJson(json.decode(str));

String baktiSangrahDetailResponseToJson(BaktiSangrahDetailResponse data) =>
    json.encode(data.toJson());

class BaktiSangrahDetailResponse {
  String? message;
  bool? success;
  List<Datum>? data;

  BaktiSangrahDetailResponse({
    this.message,
    this.success,
    this.data,
  });

  factory BaktiSangrahDetailResponse.fromJson(Map<String, dynamic> json) =>
      BaktiSangrahDetailResponse(
        message: json["message"],
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  int? id;
  int? langId;
  int? categoryId;
  String? title;
  String? image;
  String? pdf;
  String? description;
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
    this.pdf,
    this.description,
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
        pdf: json["pdf"],
        image: json["image"],
        description: json["description"],
        slug: json["slug"],
        status: json["status"],
        metaTitle: json["meta_title"],
        metaKeyword: json["meta_keyword"],
        metaDesc: json["meta_desc"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "lang_id": langId,
        "category_id": categoryId,
        "title": title,
        "pdf": pdf,
        "image": image,
        "description": description,
        "slug": slug,
        "status": status,
        "meta_title": metaTitle,
        "meta_keyword": metaKeyword,
        "meta_desc": metaDesc,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
