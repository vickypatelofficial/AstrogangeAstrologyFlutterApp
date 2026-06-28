// To parse this JSON data, do
//
//     final gallaryResponse = gallaryResponseFromJson(jsonString);

import 'dart:convert';

GallaryResponse gallaryResponseFromJson(String str) => GallaryResponse.fromJson(json.decode(str));

String gallaryResponseToJson(GallaryResponse data) => json.encode(data.toJson());

class GallaryResponse {
    String? message;
    bool? success;
    List<Datum>? data;

    GallaryResponse({
        this.message,
        this.success,
        this.data,
    });

    factory GallaryResponse.fromJson(Map<String, dynamic> json) => GallaryResponse(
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
     String? video;
    String? slug;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.langId,
        this.name,
        this.image,
        this.video,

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
                video: json["video"],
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
        "video": video,
        "status": status,
        "slug": slug,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
