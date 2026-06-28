// To parse this JSON data, do
//
//     final bhaktiSangrahDetailModal = bhaktiSangrahDetailModalFromJson(jsonString);

import 'dart:convert';

BhaktiSangrahDetailModal bhaktiSangrahDetailModalFromJson(String str) => BhaktiSangrahDetailModal.fromJson(json.decode(str));

String bhaktiSangrahDetailModalToJson(BhaktiSangrahDetailModal data) => json.encode(data.toJson());

class BhaktiSangrahDetailModal {
    String? message;
    bool? success;
    Data? data;

    BhaktiSangrahDetailModal({
        this.message,
        this.success,
        this.data,
    });

    factory BhaktiSangrahDetailModal.fromJson(Map<String, dynamic> json) => BhaktiSangrahDetailModal(
        message: json["message"],
        success: json["success"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "success": success,
        "data": data?.toJson(),
    };
}

class Data {
    int? id;
    int? langId;
    int? categoryId;
    String? title;
    String? image;
    dynamic pdf;
    List<String>? tabs;
    List<String>? description;
    String? slug;
    int? status;
    String? metaTitle;
    String? metaKeyword;
    String? metaDesc;
    DateTime? createdAt;
    DateTime? updatedAt;

    Data({
        this.id,
        this.langId,
        this.categoryId,
        this.title,
        this.image,
        this.pdf,
        this.tabs,
        this.description,
        this.slug,
        this.status,
        this.metaTitle,
        this.metaKeyword,
        this.metaDesc,
        this.createdAt,
        this.updatedAt,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        langId: json["lang_id"],
        categoryId: json["category_id"],
        title: json["title"],
        image: json["image"],
        pdf: json["pdf"],
        tabs: json["tabs"] == null ? [] : List<String>.from(json["tabs"]!.map((x) => x)),
        description: json["description"] == null ? [] : List<String>.from(json["description"]!.map((x) => x)),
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
        "pdf": pdf,
        "tabs": tabs == null ? [] : List<dynamic>.from(tabs!.map((x) => x)),
        "description": description == null ? [] : List<dynamic>.from(description!.map((x) => x)),
        "slug": slug,
        "status": status,
        "meta_title": metaTitle,
        "meta_keyword": metaKeyword,
        "meta_desc": metaDesc,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
