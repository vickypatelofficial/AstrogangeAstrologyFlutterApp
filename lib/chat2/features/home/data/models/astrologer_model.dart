// To parse this JSON data, do
//
//     final astrologerModel = astrologerModelFromJson(jsonString);

import 'dart:convert';

AstrologerModel astrologerModelFromJson(String str) => AstrologerModel.fromJson(json.decode(str));

String astrologerModelToJson(AstrologerModel data) => json.encode(data.toJson());

class AstrologerModel {
    String? message;
    bool? success;
    List<Datum>? data;

    AstrologerModel({
        this.message,
        this.success,
        this.data,
    });

    factory AstrologerModel.fromJson(Map<String, dynamic> json) => AstrologerModel(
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
    List<String>? languages;
    List<String>? categories;
    List<String>? skills;
    String? name;
    String? image;
    String? email;
    String? password;
    String? token;
    String? description;
    String? city;
    String? callPrice;
    String? chatPrice;
    String? timeSlotType;
    String? startingTime1;
    String? closingTime1;
    String? startingTime2;
    String? closingTime2;
    String? phone;
    String? rating;
    String? experience;
    String? consultation;
    String? educations;
    int? status;
    int? isOnline;
    int? isChat;
    int? isCall;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.languages,
        this.categories,
        this.skills,
        this.name,
        this.image,
        this.email,
        this.password,
        this.token,
        this.description,
        this.city,
        this.callPrice,
        this.chatPrice,
        this.timeSlotType,
        this.startingTime1,
        this.closingTime1,
        this.startingTime2,
        this.closingTime2,
        this.phone,
        this.rating,
        this.experience,
        this.consultation,
        this.educations,
        this.status,
        this.isOnline,
        this.isChat,
        this.isCall,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        languages: json["languages"] == null ? [] : List<String>.from(json["languages"]!.map((x) => x)),
        categories: json["categories"] == null ? [] : List<String>.from(json["categories"]!.map((x) => x)),
        skills: json["skills"] == null ? [] : List<String>.from(json["skills"]!.map((x) => x)),
        name: json["name"],
        image: json["image"],
        email: json["email"],
        password: json["password"],
        token: json["token"],
        description: json["description"],
        city: json["city"],
        callPrice: json["call_price"],
        chatPrice: json["chat_price"],
        timeSlotType: json["time_slot_type"],
        startingTime1: json["starting_time1"],
        closingTime1: json["closing_time1"],
        startingTime2: json["starting_time2"],
        closingTime2: json["closing_time2"],
        phone: json["phone"],
        rating: json["rating"],
        experience: json["experience"],
        consultation: json["consultation"],
        educations: json["educations"],
        status: json["status"],
        isOnline: json["is_online"],
        isChat: json["is_chat"],
        isCall: json["is_call"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "languages": languages == null ? [] : List<dynamic>.from(languages!.map((x) => x)),
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x)),
        "skills": skills == null ? [] : List<dynamic>.from(skills!.map((x) => x)),
        "name": name,
        "image": image,
        "email": email,
        "password": password,
        "token": token,
        "description": description,
        "city": city,
        "call_price": callPrice,
        "chat_price": chatPrice,
        "time_slot_type": timeSlotType,
        "starting_time1": startingTime1,
        "closing_time1": closingTime1,
        "starting_time2": startingTime2,
        "closing_time2": closingTime2,
        "phone": phone,
        "rating": rating,
        "experience": experience,
        "consultation": consultation,
        "educations": educations,
        "status": status,
        "is_online": isOnline,
        "is_chat": isChat,
        "is_call": isCall,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
