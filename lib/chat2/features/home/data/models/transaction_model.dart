// To parse this JSON data, do
//
//     final transactionModel = transactionModelFromJson(jsonString);

import 'dart:convert';

TransactionModel transactionModelFromJson(String str) => TransactionModel.fromJson(json.decode(str));

String transactionModelToJson(TransactionModel data) => json.encode(data.toJson());

class TransactionModel {
    String? message;
    bool? success;
    double? availabelballence;
    List<Datum>? data;

    TransactionModel({
        this.message,
        this.success,
        this.availabelballence,
        this.data,
    });

    factory TransactionModel.fromJson(Map<String, dynamic> json) => TransactionModel(
        message: json["message"],
        success: json["success"],
        availabelballence: json["availabelballence"]?.toDouble(),
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "success": success,
        "availabelballence": availabelballence,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class Datum {
    dynamic id;
    dynamic userId;
    dynamic astrologerId;
    dynamic communicationType;
    dynamic communicationTime;
    dynamic communicationAmount;
    String? astroAmount;
    String? adminAmount;
    dynamic isPaid;
    DateTime? createdAt;
    DateTime? updatedAt;
    User? user;

    Datum({
        this.id,
        this.userId,
        this.astrologerId,
        this.communicationType,
        this.communicationTime,
        this.communicationAmount,
        this.astroAmount,
        this.adminAmount,
        this.isPaid,
        this.createdAt,
        this.updatedAt,
        this.user,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        userId: json["user_id"],
        astrologerId: json["astrologer_id"],
        communicationType: json["communication_type"]!,
        communicationTime: json["communication_time"],
        communicationAmount: json["communication_amount"],
        astroAmount: json["astro_amount"],
        adminAmount: json["admin_amount"],
        isPaid: json["is_paid"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        user: json["user"] == null ? null : User.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "astrologer_id": astrologerId,
        "communication_type": communicationType,
        "communication_time": communicationTime,
        "communication_amount": communicationAmount,
        "astro_amount": astroAmount,
        "admin_amount": adminAmount,
        "is_paid": isPaid,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "user": user?.toJson(),
    };
}

enum CommunicationType {
    CALL,
    CHAT,
    VIDEO_CALL
}



class User {
    dynamic id;
    String? name;
    String? email;
    String? phone;

    User({
        this.id,
        this.name,
        this.email,
        this.phone,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "phone": phone,
    };
}


