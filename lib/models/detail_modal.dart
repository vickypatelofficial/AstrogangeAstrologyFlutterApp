// To parse this JSON data, do
//
//     final detailDataResponse = detailDataResponseFromJson(jsonString);

import 'dart:convert';

DetailDataResponse detailDataResponseFromJson(String str) =>
    DetailDataResponse.fromJson(json.decode(str));

String detailDataResponseToJson(DetailDataResponse data) =>
    json.encode(data.toJson());

class DetailDataResponse {
  String? message;
  bool? success;
  Data? data;

  DetailDataResponse({
    this.message,
    this.success,
    this.data,
  });

  factory DetailDataResponse.fromJson(Map<String, dynamic> json) =>
      DetailDataResponse(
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
  String? image1;
  String? image2;
  String? image;
  String? video;
  String? description;
  String? dakshinaPrice;
  String? dakshinaSamagriPrice;
  String? deletedPrice;
  String? price;

  String? slug;
  int? isHome;
  int? status;
  String? metaTitle;
  String? metaKeyword;
  String? metaDesc;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? productImages;

  Data(
      {this.id,
      this.productImages,
      this.langId,
      this.categoryId,
      this.title,
      this.image1,
      this.image2,
      this.image,
      this.description,
      this.dakshinaPrice,
      this.dakshinaSamagriPrice,
      this.slug,
      this.isHome,
      this.status,
      this.metaTitle,
      this.metaKeyword,
      this.metaDesc,
      this.createdAt,
      this.updatedAt,
      this.deletedPrice,
      this.price,
      this.video});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        productImages: json["product_images"],
        langId: json["lang_id"],
        categoryId: json["category_id"],
        title: json["title"],
        image1: json["image1"],
        video: json["video"],
        image2: json["image2"],
        deletedPrice: json["deleted_price"],
        price: json["price"],
        image: json["image"],
        description: json["description"],
        dakshinaPrice: json["dakshina_price"],
        dakshinaSamagriPrice: json["dakshina_samagri_price"],
        slug: json["slug"],
        isHome: json["is_home"],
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
        "image1": image1,
        "image2": image2,
        "video": video,
        "deleted_price": deletedPrice,
        "price": price,
        "description": description,
        "slug": slug,
        "is_home": isHome,
        "product_images": productImages,
        "status": status,
        "meta_title": metaTitle,
        "meta_keyword": metaKeyword,
        "meta_desc": metaDesc,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
