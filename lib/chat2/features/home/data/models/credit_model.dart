// To parse this JSON data, do
//
//     final creditModel = creditModelFromJson(jsonString);

import 'dart:convert';

CreditModel creditModelFromJson(String str) => CreditModel.fromJson(json.decode(str));

String creditModelToJson(CreditModel data) => json.encode(data.toJson());

class CreditModel {
    String? message;
    bool? success;
    double? totalearn;
    List<Datum>? data;

    CreditModel({
        this.message,
        this.success,
        this.totalearn,
        this.data,
    });

    factory CreditModel.fromJson(Map<String, dynamic> json) => CreditModel(
        message: json["message"],
        success: json["success"],
        totalearn: json["totalearn"]?.toDouble(),
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "success": success,
        "totalearn": totalearn,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class Datum {
    int? id;
    int? astrologerId;
    String? amount;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.astrologerId,
        this.amount,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        astrologerId: json["astrologer_id"],
        amount: json["amount"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "astrologer_id": astrologerId,
        "amount": amount,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
