// To parse this JSON data, do
//
//     final pujaSamagriSearchResponse = pujaSamagriSearchResponseFromJson(jsonString);

import 'dart:convert';

PujaSamagriSearchResponse pujaSamagriSearchResponseFromJson(String str) => PujaSamagriSearchResponse.fromJson(json.decode(str));

String pujaSamagriSearchResponseToJson(PujaSamagriSearchResponse data) => json.encode(data.toJson());

class PujaSamagriSearchResponse {
    String? message;
    bool? success;
    Data? data;

    PujaSamagriSearchResponse({
        this.message,
        this.success,
        this.data,
    });

    factory PujaSamagriSearchResponse.fromJson(Map<String, dynamic> json) => PujaSamagriSearchResponse(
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
    List<Product>? productCategories;
    List<Product>? products;

    Data({
        this.productCategories,
        this.products,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        productCategories: json["product_categories"] == null ? [] : List<Product>.from(json["product_categories"]!.map((x) => Product.fromJson(x))),
        products: json["products"] == null ? [] : List<Product>.from(json["products"]!.map((x) => Product.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "product_categories": productCategories == null ? [] : List<dynamic>.from(productCategories!.map((x) => x.toJson())),
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
    };
}

class Product {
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
    int? sellerId;
    int? categoryId;
    String? deletedPrice;
    String? price;

    Product({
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
        this.sellerId,
        this.categoryId,
        this.deletedPrice,
        this.price,
    });

    factory Product.fromJson(Map<String, dynamic> json) => Product(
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
        sellerId: json["seller_id"],
        categoryId: json["category_id"],
        deletedPrice: json["deleted_price"],
        price: json["price"],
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
        "seller_id": sellerId,
        "category_id": categoryId,
        "deleted_price": deletedPrice,
        "price": price,
    };
}
