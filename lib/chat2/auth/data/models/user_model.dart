// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);

import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  String? message;
  bool? success;
  Data? data;

  UserModel({
    this.message,
    this.success,
    this.data,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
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
  dynamic email;
  String? phone;
  dynamic image;
  dynamic gender;
  dynamic otp;
  dynamic address;
  int? myBallence;
  int? status;
  dynamic fcmToken;
  String? token;
  dynamic emailVerifiedAt;
  int? firstChat;
  int? firstCall;
  int? firstVideoCall;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;
  dynamic pincode;

  Data(
      {this.id,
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
      this.firstVideoCall,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.pincode});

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
        firstVideoCall: json["first_video_call"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
        pincode: json["pincode"],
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
        "first_video_call": firstVideoCall,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt,
        'pincode': pincode
      };
}
