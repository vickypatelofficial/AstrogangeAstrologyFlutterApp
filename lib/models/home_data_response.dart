// To parse this JSON data, do
//
//     final homeDataResponse = homeDataResponseFromJson(jsonString);

import 'dart:convert';

HomeDataResponse homeDataResponseFromJson(String str) => HomeDataResponse.fromJson(json.decode(str));

String homeDataResponseToJson(HomeDataResponse data) => json.encode(data.toJson());

class HomeDataResponse {
    String? message;
    bool? success;
    Data? data;

    HomeDataResponse({
        this.message,
        this.success,
        this.data,
    });

    factory HomeDataResponse.fromJson(Map<String, dynamic> json) => HomeDataResponse(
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
    List<Page>? sliders;
    List<Page>? pages;
    List<Page>? pujaCategories;
    List<Page>? productCategories;
    List<Category>? bhaktiSangrahCategories;
    List<Category>? pageCategories;

    Data({
        this.sliders,
        this.pages,
        this.pujaCategories,
        this.productCategories,
        this.bhaktiSangrahCategories,
        this.pageCategories,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        sliders: json["sliders"] == null ? [] : List<Page>.from(json["sliders"]!.map((x) => Page.fromJson(x))),
        pages: json["pages"] == null ? [] : List<Page>.from(json["pages"]!.map((x) => Page.fromJson(x))),
        pujaCategories: json["puja_categories"] == null ? [] : List<Page>.from(json["puja_categories"]!.map((x) => Page.fromJson(x))),
        productCategories: json["product_categories"] == null ? [] : List<Page>.from(json["product_categories"]!.map((x) => Page.fromJson(x))),
        bhaktiSangrahCategories: json["bhakti_sangrah_categories"] == null ? [] : List<Category>.from(json["bhakti_sangrah_categories"]!.map((x) => Category.fromJson(x))),
        pageCategories: json["page_categories"] == null ? [] : List<Category>.from(json["page_categories"]!.map((x) => Category.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "sliders": sliders == null ? [] : List<dynamic>.from(sliders!.map((x) => x.toJson())),
        "pages": pages == null ? [] : List<dynamic>.from(pages!.map((x) => x.toJson())),
        "puja_categories": pujaCategories == null ? [] : List<dynamic>.from(pujaCategories!.map((x) => x.toJson())),
        "product_categories": productCategories == null ? [] : List<dynamic>.from(productCategories!.map((x) => x.toJson())),
        "bhakti_sangrah_categories": bhaktiSangrahCategories == null ? [] : List<dynamic>.from(bhaktiSangrahCategories!.map((x) => x.toJson())),
        "page_categories": pageCategories == null ? [] : List<dynamic>.from(pageCategories!.map((x) => x.toJson())),
    };
}

class Category {
    int? id;
    String? name;
    String? slug;
    String? image;

    Category({
        this.id,
        this.name,
        this.slug,
        this.image,
    });

    factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json["id"],
        name: json["name"],
        slug: json["slug"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "slug": slug,
        "image": image,
    };
}

class Page {
    int? id;
    String? title;
    String? image1;
    String? slug;
    String? image;
    String? link;
     String? type;

    Page({
        this.id,
        this.title,
        this.image1,
        this.slug,
        this.image,
        this.link,
        this.type
    });

    factory Page.fromJson(Map<String, dynamic> json) => Page(
        id: json["id"],
        title: json["title"],
        image1: json["image1"],
        slug: json["slug"],
        image: json["image"],
        link: json["link"],
        type: json['type']
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "image1": image1,
        "slug": slug,
        "image": image,
        "link": link,
        "type":type
    };
}
