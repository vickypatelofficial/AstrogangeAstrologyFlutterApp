// To parse this JSON data, do
//
//     final deductedBalanceModel = deductedBalanceModelFromJson(jsonString);

import 'dart:convert';

DeductedBalanceModel deductedBalanceModelFromJson(String str) => DeductedBalanceModel.fromJson(json.decode(str));

String deductedBalanceModelToJson(DeductedBalanceModel data) => json.encode(data.toJson());

class DeductedBalanceModel {
    String? message;
    bool? success;
    Data? data;

    DeductedBalanceModel({
        this.message,
        this.success,
        this.data,
    });

    factory DeductedBalanceModel.fromJson(Map<String, dynamic> json) => DeductedBalanceModel(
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
    String? userId;
    String? astrologerId;
    String? communicationType;
    String? communicationTime;
    String? communicationAmount;
    double? astroAmount;
    double? adminAmount;
    DateTime? updatedAt;
    DateTime? createdAt;
    int? id;
    User? user;
    Transaction? transaction;

    Data({
        this.userId,
        this.astrologerId,
        this.communicationType,
        this.communicationTime,
        this.communicationAmount,
        this.astroAmount,
        this.adminAmount,
        this.updatedAt,
        this.createdAt,
        this.id,
        this.user,
        this.transaction,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        userId: json["user_id"],
        astrologerId: json["astrologer_id"],
        communicationType: json["communication_type"],
        communicationTime: json["communication_time"],
        communicationAmount: json["communication_amount"],
        astroAmount: json["astro_amount"]?.toDouble(),
        adminAmount: json["admin_amount"]?.toDouble(),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        id: json["id"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        transaction: json["transaction"] == null ? null : Transaction.fromJson(json["transaction"]),
    );

    Map<String, dynamic> toJson() => {
        "user_id": userId,
        "astrologer_id": astrologerId,
        "communication_type": communicationType,
        "communication_time": communicationTime,
        "communication_amount": communicationAmount,
        "astro_amount": astroAmount,
        "admin_amount": adminAmount,
        "updated_at": updatedAt?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        "id": id,
        "user": user?.toJson(),
        "transaction": transaction?.toJson(),
    };
}

class Transaction {
    String? userId;
    String? paymentType;
    double? amount;
    int? transactionId;
    String? note;
    DateTime? updatedAt;
    DateTime? createdAt;
    int? id;

    Transaction({
        this.userId,
        this.paymentType,
        this.amount,
        this.transactionId,
        this.note,
        this.updatedAt,
        this.createdAt,
        this.id,
    });

    factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
        userId: json["user_id"],
        paymentType: json["payment_type"],
        amount: json["amount"]?.toDouble(),
        transactionId: json["transaction_id"],
        note: json["note"],
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        id: json["id"],
    );

    Map<String, dynamic> toJson() => {
        "user_id": userId,
        "payment_type": paymentType,
        "amount": amount,
        "transaction_id": transactionId,
        "note": note,
        "updated_at": updatedAt?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        "id": id,
    };
}

class User {
    int? id;
    String? name;
    String? email;
    String? phone;
    String? gender;
    int? otp;
    String? address;
    double? myBallence;
    int? status;
    String? fcmToken;
    String? token;
    dynamic emailVerifiedAt;
    DateTime? createdAt;
    DateTime? updatedAt;

    User({
        this.id,
        this.name,
        this.email,
        this.phone,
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

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        gender: json["gender"],
        otp: json["otp"],
        address: json["address"],
        myBallence: json["my_ballence"]?.toDouble(),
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