// To parse this JSON data, do
//
//     final orderDetailModel = orderDetailModelFromJson(jsonString);

import 'dart:convert';

OrderDetailModel orderDetailModelFromJson(String str) => OrderDetailModel.fromJson(json.decode(str));

String orderDetailModelToJson(OrderDetailModel data) => json.encode(data.toJson());

class OrderDetailModel {
    String? message;
    bool? success;
    Data? data;

    OrderDetailModel({
        this.message,
        this.success,
        this.data,
    });

    factory OrderDetailModel.fromJson(Map<String, dynamic> json) => OrderDetailModel(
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
    int? userId;
    int? addressId;
    String? orderCode;
    dynamic sellerNote;
    int? sellerId;
    String? paymentMethod;
    String? paymentStatus;
    String? transactionId;
    int? checked;
    String? status;
    dynamic srShipmentId;
    dynamic srOrderId;
    dynamic srStatus;
    DateTime? createdAt;
    DateTime? updatedAt;
    Address? address;
    List<OrderDetail>? orderDetail;

    Data({
        this.id,
        this.userId,
        this.addressId,
        this.orderCode,
        this.sellerNote,
        this.sellerId,
        this.paymentMethod,
        this.paymentStatus,
        this.transactionId,
        this.checked,
        this.status,
        this.srShipmentId,
        this.srOrderId,
        this.srStatus,
        this.createdAt,
        this.updatedAt,
        this.address,
        this.orderDetail,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        userId: json["user_id"],
        addressId: json["address_id"],
        orderCode: json["order_code"],
        sellerNote: json["seller_note"],
        sellerId: json["seller_id"],
        paymentMethod: json["payment_method"],
        paymentStatus: json["payment_status"],
        transactionId: json["transaction_id"],
        checked: json["checked"],
        status: json["status"],
        srShipmentId: json["sr_shipment_id"],
        srOrderId: json["sr_order_id"],
        srStatus: json["sr_status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        address: json["address"] == null ? null : Address.fromJson(json["address"]),
        orderDetail: json["order_detail"] == null ? [] : List<OrderDetail>.from(json["order_detail"]!.map((x) => OrderDetail.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "address_id": addressId,
        "order_code": orderCode,
        "seller_note": sellerNote,
        "seller_id": sellerId,
        "payment_method": paymentMethod,
        "payment_status": paymentStatus,
        "transaction_id": transactionId,
        "checked": checked,
        "status": status,
        "sr_shipment_id": srShipmentId,
        "sr_order_id": srOrderId,
        "sr_status": srStatus,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "address": address?.toJson(),
        "order_detail": orderDetail == null ? [] : List<dynamic>.from(orderDetail!.map((x) => x.toJson())),
    };
}

class Address {
    int? id;
    int? userId;
    String? name;
    String? phone;
    String? address;
    String? pincode;
    DateTime? createdAt;
    DateTime? updatedAt;

    Address({
        this.id,
        this.userId,
        this.name,
        this.phone,
        this.address,
        this.pincode,
        this.createdAt,
        this.updatedAt,
    });

    factory Address.fromJson(Map<String, dynamic> json) => Address(
        id: json["id"],
        userId: json["user_id"],
        name: json["name"],
        phone: json["phone"],
        address: json["address"],
        pincode: json["pincode"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "name": name,
        "phone": phone,
        "address": address,
        "pincode": pincode,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}

class OrderDetail {
    int? id;
    int? orderId;
    int? sellerId;
    int? userId;
    int? amount;
    int? productId;
    int? quantity;
    String? status;
    DateTime? createdAt;
    DateTime? updatedAt;
    Product? product;

    OrderDetail({
        this.id,
        this.orderId,
        this.sellerId,
        this.userId,
        this.amount,
        this.productId,
        this.quantity,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.product,
    });

    factory OrderDetail.fromJson(Map<String, dynamic> json) => OrderDetail(
        id: json["id"],
        orderId: json["order_id"],
        sellerId: json["seller_id"],
        userId: json["user_id"],
        amount: json["amount"],
        productId: json["product_id"],
        quantity: json["quantity"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        product: json["product"] == null ? null : Product.fromJson(json["product"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "order_id": orderId,
        "seller_id": sellerId,
        "user_id": userId,
        "amount": amount,
        "product_id": productId,
        "quantity": quantity,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "product": product?.toJson(),
    };
}

class Product {
    int? id;
    String? title;
    String? image;
    String? description;
    String? deletedPrice;
    String? price;

    Product({
        this.id,
        this.title,
        this.image,
        this.description,
        this.deletedPrice,
        this.price,
    });

    factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        title: json["title"],
        image: json["image"],
        description: json["description"],
        deletedPrice: json["deleted_price"],
        price: json["price"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "image": image,
        "description": description,
        "deleted_price": deletedPrice,
        "price": price,
    };
}
