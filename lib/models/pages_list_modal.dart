import 'dart:convert';

PagesListModal pagesListModalFromJson(String str) =>
    PagesListModal.fromJson(json.decode(str));

String pagesListModalToJson(PagesListModal data) => json.encode(data.toJson());

class PagesListModal {
  String? message;
  bool? success;
  List<Datum>? data;

  PagesListModal({
    this.message,
    this.success,
    this.data,
  });

  factory PagesListModal.fromJson(Map<String, dynamic> json) => PagesListModal(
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
  String? name;
  String? image;
  String? image1;
  String? image2;
  String? description;
  String? slug;
  String? dakshinaPrice;
  String? dakshinaSamagriPrice;
  String? deletedPrice;
  String? price;
  String? productImages;


  Datum({
    this.id,
    this.langId,
    this.categoryId,
    this.title,
    this.image,
    this.image1,
    this.name,
    this.image2,
    this.description,
    this.slug,
    this.dakshinaPrice,
    this.dakshinaSamagriPrice,
    this.deletedPrice,
    this.price,
            this.productImages,

  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        langId: json["lang_id"],
        categoryId: json["category_id"],
        title: json["title"],
        name: json["name"],
        image: json["image"],
        image1: json["image1"],
        image2: json["image2"],
        description: json["description"],
        slug: json["slug"],
        dakshinaPrice: json["dakshina_price"],
        dakshinaSamagriPrice: json["dakshina_samagri_price"],
        deletedPrice: json["deleted_price"],
        price: json["price"],
        productImages: json["product_images"],

      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "lang_id": langId,
        "category_id": categoryId,
        "title": title,
        "image": image,
        "name": name,
        "image1": image1,
        "image2": image2,
        "description": description,
        "slug": slug,
        "dakshina_price": dakshinaPrice,
        "dakshina_samagri_price": dakshinaSamagriPrice,
        "deleted_price": deletedPrice,
        "price": price,
        "product_images": productImages,

      };
}
