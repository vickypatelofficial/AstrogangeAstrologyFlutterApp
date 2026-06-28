// To parse this JSON data, do
//
//     final cartModal = cartModalFromJson(jsonString);

import 'dart:convert';

CartModal cartModalFromJson(String str) => CartModal.fromJson(json.decode(str));

String cartModalToJson(CartModal data) => json.encode(data.toJson());

class CartModal {
    String? message;
    bool? success;
    List<Datum>? data;

    CartModal({
        this.message,
        this.success,
        this.data,
    });

    factory CartModal.fromJson(Map<String, dynamic> json) => CartModal(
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
    int? sellerId;
    int? userId;
    int? productId;
    int? amount;
    int? quantity;
    DateTime? createdAt;
    DateTime? updatedAt;
    String? title;
    String? image;

    Datum({
        this.id,
        this.sellerId,
        this.userId,
        this.productId,
        this.amount,
        this.quantity,
        this.createdAt,
        this.updatedAt,
        this.title,
        this.image,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        sellerId: json["seller_id"],
        userId: json["user_id"],
        productId: json["product_id"],
        amount: json["amount"],
        quantity: json["quantity"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        title: json["title"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "seller_id": sellerId,
        "user_id": userId,
        "product_id": productId,
        "amount": amount,
        "quantity": quantity,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "title": title,
        "image": image,
    };
}
