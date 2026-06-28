// To parse this JSON data, do
//
//     final languageModel = languageModelFromJson(jsonString);

import 'dart:convert';

LanguageModel languageModelFromJson(String str) => LanguageModel.fromJson(json.decode(str));

String languageModelToJson(LanguageModel data) => json.encode(data.toJson());

class LanguageModel {
    String? message;
    bool? success;
    List<Datum>? data;

    LanguageModel({
        this.message,
        this.success,
        this.data,
    });

    factory LanguageModel.fromJson(Map<String, dynamic> json) => LanguageModel(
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
    String? languageCode;
    String? languageName;
    int? status;

    Datum({
        this.id,
        this.languageCode,
        this.languageName,
        this.status,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        languageCode: json["language_code"],
        languageName: json["language_name"],
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "language_code": languageCode,
        "language_name": languageName,
        "status": status,
    };
}
