// To parse this JSON data, do
//
//     final registerResponse = registerResponseFromJson(jsonString);

import 'dart:convert';

RegisterResponse registerResponseFromJson(String str) => RegisterResponse.fromJson(json.decode(str));

String registerResponseToJson(RegisterResponse data) => json.encode(data.toJson());

class RegisterResponse {
    String? message;
    bool? success;
    Data? data;

    RegisterResponse({
        this.message,
        this.success,
        this.data,
    });

    factory RegisterResponse.fromJson(Map<String, dynamic> json) => RegisterResponse(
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
    String? name;
    String? phone;
    String? email;
    dynamic emailVerifiedAt;
    int? status;
    String? storeName;
    String? storeAddress;
    String? gstNumber;
    dynamic storeBanner;
    String? storeLogo;
    String? fcmToken;
    DateTime? createdAt;
    DateTime? updatedAt;
    String? token;
    dynamic otp;

    Data({
        this.id,
        this.name,
        this.phone,
        this.email,
        this.emailVerifiedAt,
        this.status,
        this.storeName,
        this.storeAddress,
        this.gstNumber,
        this.storeBanner,
        this.storeLogo,
        this.fcmToken,
        this.createdAt,
        this.updatedAt,
        this.token,
        this.otp,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        name: json["name"],
        phone: json["phone"],
        email: json["email"],
        emailVerifiedAt: json["email_verified_at"],
        status: json["status"],
        storeName: json["store_name"],
        storeAddress: json["store_address"],
        gstNumber: json["gst_number"],
        storeBanner: json["store_banner"],
        storeLogo: json["store_logo"],
        fcmToken: json["fcm_token"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        token: json["token"],
        otp: json["otp"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "phone": phone,
        "email": email,
        "email_verified_at": emailVerifiedAt,
        "status": status,
        "store_name": storeName,
        "store_address": storeAddress,
        "gst_number": gstNumber,
        "store_banner": storeBanner,
        "store_logo": storeLogo,
        "fcm_token": fcmToken,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "token": token,
        "otp": otp,
    };
}
