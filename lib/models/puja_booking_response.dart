// To parse this JSON data, do
//
//     final pujaBookingResponse = pujaBookingResponseFromJson(jsonString);

import 'dart:convert';

PujaBookingResponse pujaBookingResponseFromJson(String str) => PujaBookingResponse.fromJson(json.decode(str));

String pujaBookingResponseToJson(PujaBookingResponse data) => json.encode(data.toJson());

class PujaBookingResponse {
    String? message;
    bool? success;
    List<Datum>? data;

    PujaBookingResponse({
        this.message,
        this.success,
        this.data,
    });

    factory PujaBookingResponse.fromJson(Map<String, dynamic> json) => PujaBookingResponse(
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
    String? metaTitle;
    String? metaKeyword;
    String? metaDesc;
    int? isHome;
    int? status;
    String? slug;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.langId,
        this.title,
        this.image,
        this.description,
        this.metaTitle,
        this.metaKeyword,
        this.metaDesc,
        this.isHome,
        this.status,
        this.slug,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        langId: json["lang_id"],
        title: json["title"],
        image: json["image"],
        description: json["description"],
        metaTitle: json["meta_title"],
        metaKeyword: json["meta_keyword"],
        metaDesc: json["meta_desc"],
        isHome: json["is_home"],
        status: json["status"],
        slug: json["slug"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "lang_id": langId,
        "title": title,
        "image": image,
        "description": description,
        "meta_title": metaTitle,
        "meta_keyword": metaKeyword,
        "meta_desc": metaDesc,
        "is_home": isHome,
        "status": status,
        "slug": slug,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
