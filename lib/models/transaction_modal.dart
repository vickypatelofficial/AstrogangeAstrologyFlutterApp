// To parse this JSON data, do
//
//     final transactionModal = transactionModalFromJson(jsonString);

import 'dart:convert';

TransactionModal transactionModalFromJson(String str) =>
    TransactionModal.fromJson(json.decode(str));

String transactionModalToJson(TransactionModal data) =>
    json.encode(data.toJson());

class TransactionModal {
  String? message;
  bool? success;
  List<Datum>? data;

  TransactionModal({
    this.message,
    this.success,
    this.data,
  });

  factory TransactionModal.fromJson(Map<String, dynamic> json) =>
      TransactionModal(
        message: json["message"],
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  int? id;
  int? userId;
  String? amount;
  String? paymentType;
  String? transactionId;
  String? note;
  DateTime? createdAt;
  DateTime? updatedAt;

  Datum({
    this.id,
    this.userId,
    this.amount,
    this.paymentType,
    this.transactionId,
    this.note,
    this.createdAt,
    this.updatedAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        userId: json["user_id"],
        amount: json["amount"],
        paymentType: json["payment_type"]!,
        transactionId: json["transaction_id"],
        note: json["note"]!,
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "amount": amount,
        "payment_type": paymentTypeValues.reverse[paymentType],
        "transaction_id": transactionId,
        "note": noteValues.reverse[note],
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

enum Note { CREDIT_AMOUNT_TO_WALLET }

final noteValues =
    EnumValues({"Credit amount to Wallet": Note.CREDIT_AMOUNT_TO_WALLET});

enum PaymentType { CREDIT }

final paymentTypeValues = EnumValues({"credit": PaymentType.CREDIT});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
