// To parse this JSON data, do
//
//     final sellerProductResponse = sellerProductResponseFromJson(jsonString);

import 'dart:convert';

SellerProductResponse sellerProductResponseFromJson(String str) => SellerProductResponse.fromJson(json.decode(str));

String sellerProductResponseToJson(SellerProductResponse data) => json.encode(data.toJson());

class SellerProductResponse {
    String? message;
    bool? success;
    List<Datum>? data;

    SellerProductResponse({
        this.message,
        this.success,
        this.data,
    });

    factory SellerProductResponse.fromJson(Map<String, dynamic> json) => SellerProductResponse(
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
    int? sellerId;
    int? categoryId;
    String? title;
    String? image;
    String? productImages;
    String? description;
    String? deletedPrice;
    String? price;
    String? slug;
    int? status;
    int? isHome;
    String? metaTitle;
    String? metaKeyword;
    String? metaDesc;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.langId,
        this.sellerId,
        this.categoryId,
        this.title,
        this.image,
        this.productImages,
        this.description,
        this.deletedPrice,
        this.price,
        this.slug,
        this.status,
        this.isHome,
        this.metaTitle,
        this.metaKeyword,
        this.metaDesc,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        langId: json["lang_id"],
        sellerId: json["seller_id"],
        categoryId: json["category_id"],
        title: json["title"],
        image: json["image"],
        productImages: json["product_images"],
        description: json["description"],
        deletedPrice: json["deleted_price"],
        price: json["price"],
        slug: json["slug"],
        status: json["status"],
        isHome: json["is_home"],
        metaTitle: json["meta_title"],
        metaKeyword: json["meta_keyword"],
        metaDesc: json["meta_desc"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "lang_id": langId,
        "seller_id": sellerId,
        "category_id": categoryId,
        "title": title,
        "image": image,
        "product_images": productImages,
        "description": description,
        "deleted_price": deletedPrice,
        "price": price,
        "slug": slug,
        "status": status,
        "is_home": isHome,
        "meta_title": metaTitle,
        "meta_keyword": metaKeyword,
        "meta_desc": metaDesc,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
