// To parse this JSON data, do
//
//     final searchPujaResponse = searchPujaResponseFromJson(jsonString);

import 'dart:convert';

SearchPujaResponse searchPujaResponseFromJson(String str) => SearchPujaResponse.fromJson(json.decode(str));

String searchPujaResponseToJson(SearchPujaResponse data) => json.encode(data.toJson());

class SearchPujaResponse {
    String? message;
    bool? success;
    Data? data;

    SearchPujaResponse({
        this.message,
        this.success,
        this.data,
    });

    factory SearchPujaResponse.fromJson(Map<String, dynamic> json) => SearchPujaResponse(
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
    List<Puja>? pujaCategories;
    List<Puja>? pujas;

    Data({
        this.pujaCategories,
        this.pujas,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        pujaCategories: json["puja_categories"] == null ? [] : List<Puja>.from(json["puja_categories"]!.map((x) => Puja.fromJson(x))),
        pujas: json["pujas"] == null ? [] : List<Puja>.from(json["pujas"]!.map((x) => Puja.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "puja_categories": pujaCategories == null ? [] : List<dynamic>.from(pujaCategories!.map((x) => x.toJson())),
        "pujas": pujas == null ? [] : List<dynamic>.from(pujas!.map((x) => x.toJson())),
    };
}

class Puja {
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
    int? categoryId;
    String? dakshinaPrice;
    String? dakshinaSamagriPrice;

    Puja({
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
        this.categoryId,
        this.dakshinaPrice,
        this.dakshinaSamagriPrice,
    });

    factory Puja.fromJson(Map<String, dynamic> json) => Puja(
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
        categoryId: json["category_id"],
        dakshinaPrice: json["dakshina_price"],
        dakshinaSamagriPrice: json["dakshina_samagri_price"],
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
        "category_id": categoryId,
        "dakshina_price": dakshinaPrice,
        "dakshina_samagri_price": dakshinaSamagriPrice,
    };
}
