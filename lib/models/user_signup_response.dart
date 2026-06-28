// To parse this JSON data, do
//
//     final signupResponse = signupResponseFromJson(jsonString);

import 'dart:convert';

SignupResponse signupResponseFromJson(String str) => SignupResponse.fromJson(json.decode(str));

String signupResponseToJson(SignupResponse data) => json.encode(data.toJson());

class SignupResponse {
    String? message;
    bool? success;
    Data? data;

    SignupResponse({
        this.message,
        this.success,
        this.data,
    });

    factory SignupResponse.fromJson(Map<String, dynamic> json) => SignupResponse(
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
    dynamic id;
    String? name;
    String? email;
    String? phone;
    dynamic image;
    String? gender;
    dynamic otp;
    String? address;
    dynamic myBallence;
    dynamic status;
    String? fcmToken;
    String? token;
    dynamic emailVerifiedAt;
    dynamic firstChat;
    dynamic firstCall;
    DateTime? createdAt;
    DateTime? updatedAt;
    dynamic deletedAt;

    Data({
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
        this.firstChat,
        this.firstCall,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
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
        firstChat: json["first_chat"],
        firstCall: json["first_call"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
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
        "first_chat": firstChat,
        "first_call": firstCall,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt,
    };
}
