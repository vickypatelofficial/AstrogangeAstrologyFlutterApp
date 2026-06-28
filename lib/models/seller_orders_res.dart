// To parse this JSON data, do
//
//     final sellerOrdersResponse = sellerOrdersResponseFromJson(jsonString);

import 'dart:convert';

SellerOrdersResponse sellerOrdersResponseFromJson(String str) => SellerOrdersResponse.fromJson(json.decode(str));

String sellerOrdersResponseToJson(SellerOrdersResponse data) => json.encode(data.toJson());

class SellerOrdersResponse {
    String? message;
    bool? success;
    List<Datum>? data;

    SellerOrdersResponse({
        this.message,
        this.success,
        this.data,
    });

    factory SellerOrdersResponse.fromJson(Map<String, dynamic> json) => SellerOrdersResponse(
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
    int? userId;
    int? addressId;
    String? orderCode;
    dynamic sellerNote;
    int? sellerId;
    String? paymentMethod;
    String? paymentStatus;
    String? transactionId;
    String? status;
    DateTime? createdAt;
    DateTime? updatedAt;
    List<OrderDetail>? orderDetail;
    UserDetail? userDetail;
    AddressDetail? addressDetail;

    Datum({
        this.id,
        this.userId,
        this.addressId,
        this.orderCode,
        this.sellerNote,
        this.sellerId,
        this.paymentMethod,
        this.paymentStatus,
        this.transactionId,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.orderDetail,
        this.userDetail,
        this.addressDetail,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        userId: json["user_id"],
        addressId: json["address_id"],
        orderCode: json["order_code"],
        sellerNote: json["seller_note"],
        sellerId: json["seller_id"],
        paymentMethod: json["payment_method"],
        paymentStatus: json["payment_status"],
        transactionId: json["transaction_id"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        orderDetail: json["order_detail"] == null ? [] : List<OrderDetail>.from(json["order_detail"]!.map((x) => OrderDetail.fromJson(x))),
        userDetail: json["user_detail"] == null ? null : UserDetail.fromJson(json["user_detail"]),
        addressDetail: json["address_detail"] == null ? null : AddressDetail.fromJson(json["address_detail"]),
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
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "order_detail": orderDetail == null ? [] : List<dynamic>.from(orderDetail!.map((x) => x.toJson())),
        "user_detail": userDetail?.toJson(),
        "address_detail": addressDetail?.toJson(),
    };
}

class AddressDetail {
    int? id;
    int? userId;
    String? name;
    String? phone;
    String? address;
    String? pincode;
    DateTime? createdAt;
    DateTime? updatedAt;

    AddressDetail({
        this.id,
        this.userId,
        this.name,
        this.phone,
        this.address,
        this.pincode,
        this.createdAt,
        this.updatedAt,
    });

    factory AddressDetail.fromJson(Map<String, dynamic> json) => AddressDetail(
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
    ProductDetail? productDetail;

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
        this.productDetail,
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
        productDetail: json["product_detail"] == null ? null : ProductDetail.fromJson(json["product_detail"]),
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
        "product_detail": productDetail?.toJson(),
    };
}

class ProductDetail {
    int? id;
    int? langId;
    int? sellerId;
    int? categoryId;
    String? title;
    String? image;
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

    ProductDetail({
        this.id,
        this.langId,
        this.sellerId,
        this.categoryId,
        this.title,
        this.image,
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

    factory ProductDetail.fromJson(Map<String, dynamic> json) => ProductDetail(
        id: json["id"],
        langId: json["lang_id"],
        sellerId: json["seller_id"],
        categoryId: json["category_id"],
        title: json["title"],
        image: json["image"],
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

class UserDetail {
    int? id;
    String? name;
    String? email;
    String? phone;
    dynamic image;
    String? gender;
    int? otp;
    String? address;
    int? myBallence;
    int? status;
    String? fcmToken;
    String? token;
    dynamic emailVerifiedAt;
    DateTime? createdAt;
    DateTime? updatedAt;

    UserDetail({
        this.id,
        this.name,
        this.email,
        this.phone,
        this.image,
        this.gender,
        this.otp,
        this.address,
        this.myBallence,
        this.status,
        this.fcmToken,
        this.token,
        this.emailVerifiedAt,
        this.createdAt,
        this.updatedAt,
    });

    factory UserDetail.fromJson(Map<String, dynamic> json) => UserDetail(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        image: json["image"],
        gender: json["gender"],
        otp: json["otp"],
        address: json["address"],
        myBallence: json["my_ballence"],
        status: json["status"],
        fcmToken: json["fcm_token"],
        token: json["token"],
        emailVerifiedAt: json["email_verified_at"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "phone": phone,
        "image": image,
        "gender": gender,
        "otp": otp,
        "address": address,
        "my_ballence": myBallence,
        "status": status,
        "fcm_token": fcmToken,
        "token": token,
        "email_verified_at": emailVerifiedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
