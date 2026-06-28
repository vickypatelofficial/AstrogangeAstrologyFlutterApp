// To parse this JSON data, do
//
//     final updateWalletRes = updateWalletResFromJson(jsonString);

import 'dart:convert';

UpdateWalletRes updateWalletResFromJson(String str) =>
    UpdateWalletRes.fromJson(json.decode(str));

String updateWalletResToJson(UpdateWalletRes data) =>
    json.encode(data.toJson());

class UpdateWalletRes {
  String? message;
  bool? success;
  Data? data;

  UpdateWalletRes({
    this.message,
    this.success,
    this.data,
  });

  factory UpdateWalletRes.fromJson(Map<String, dynamic> json) =>
      UpdateWalletRes(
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
  String? email;
  String? phone;
  String? gender;
  String? address;
  double? myBallence;
  int? status;
  String? fcmToken;
  String? token;
  dynamic emailVerifiedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? firstChat;
  int? firstCall;
  int? firstVideoCall;
  Data({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.gender,
    this.address,
    this.myBallence,
    this.status,
    this.fcmToken,
    this.token,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
    this.firstChat,
    this.firstCall,
    this.firstVideoCall,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        gender: json["gender"],
        address: json["address"],
        myBallence: json["my_ballence"]?.toDouble(),
        status: json["status"],
        fcmToken: json["fcm_token"],
        token: json["token"],
        firstChat: json["first_chat"],
        firstCall: json["first_call"],
        firstVideoCall: json["first_video_call"],
        emailVerifiedAt: json["email_verified_at"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "phone": phone,
        "gender": gender,
        "address": address,
        "my_ballence": myBallence,
        "status": status,
        "fcm_token": fcmToken,
        "token": token,
        "first_chat": firstChat,
        "first_call": firstCall,
        "first_video_call": firstVideoCall,
        "email_verified_at": emailVerifiedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
