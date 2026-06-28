// class AstrologerLiveEntity {
//   final int id;
//   final String name;
//   final String profileImage;
//   final String experience;
//   final String city;
//   final bool isLive;

//   AstrologerLiveEntity({
//     required this.id,
//     required this.name,
//     required this.profileImage,
//     required this.experience,
//     required this.city,
//     required this.isLive,
//   });

//   factory AstrologerLiveEntity.fromJson(Map<String, dynamic> json) {
//     bool liveStatus = false;

//     // ✅ Safely handle nested list
//     if (json['live_streams'] != null &&
//         json['live_streams'] is List &&
//         (json['live_streams'] as List).isNotEmpty) {
//       final firstStream = (json['live_streams'] as List).first;
//       final status = firstStream['status']?.toString();
//       liveStatus = status == '1';
//     }

//     return AstrologerLiveEntity(
//       id: json['id'] ?? 0,
//       name: json['name'] ?? '',
//       profileImage: json['image'] ?? '',
//       experience: json['experience']?.toString() ?? '',
//       city: json['city'] ?? '',
//       isLive: liveStatus,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'profile_image': profileImage,
//       'experience': experience,
//       'city': city,
//       'is_live': isLive,
//     };
//   }
// }

// The top-level Astrologer entity
// To parse this JSON data, do
//
//     final astrologerLiveEntity = astrologerLiveEntityFromJson(jsonString);

import 'dart:convert';

AstrologerLiveEntity astrologerLiveEntityFromJson(String str) => AstrologerLiveEntity.fromJson(json.decode(str));

String astrologerLiveEntityToJson(AstrologerLiveEntity data) => json.encode(data.toJson());

class AstrologerLiveEntity {
    int? id;
    List<String>? languages;
    List<String>? categories;
    List<String>? skills;
    String? name;
    String? originalName;
    String? image;
    String? email;
    int? otp;
    String? token;
    String? description;
    String? city;
    String? callPrice;
    String? callStatus;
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
    String? videoCallPrice;
    dynamic videoCallStatus;
    int? isVideoCall;
    int? isOnline;
    int? isChat;
    int? isCall;
    int? liveStreamsStatus;
    DateTime? createdAt;
    DateTime? updatedAt;
    dynamic deletedAt;
    List<LiveStream>? liveStreams;

    AstrologerLiveEntity({
        this.id,
        this.languages,
        this.categories,
        this.skills,
        this.name,
        this.originalName,
        this.image,
        this.email,
        this.otp,
        this.token,
        this.description,
        this.city,
        this.callPrice,
        this.callStatus,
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
        this.videoCallPrice,
        this.videoCallStatus,
        this.isVideoCall,
        this.isOnline,
        this.isChat,
        this.isCall,
        this.liveStreamsStatus,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.liveStreams,
    });

    factory AstrologerLiveEntity.fromJson(Map<String, dynamic> json) => AstrologerLiveEntity(
        id: json["id"],
        languages: json["languages"] == null ? [] : List<String>.from(json["languages"]!.map((x) => x)),
        categories: json["categories"] == null ? [] : List<String>.from(json["categories"]!.map((x) => x)),
        skills: json["skills"] == null ? [] : List<String>.from(json["skills"]!.map((x) => x)),
        name: json["name"],
        originalName: json["original_name"],
        image: json["image"],
        email: json["email"],
        otp: json["otp"],
        token: json["token"],
        description: json["description"],
        city: json["city"],
        callPrice: json["call_price"],
        callStatus: json["call_status"],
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
        videoCallPrice: json["video_call_price"],
        videoCallStatus: json["video_call_status"],
        isVideoCall: json["is_video_call"],
        isOnline: json["is_online"],
        isChat: json["is_chat"],
        isCall: json["is_call"],
        liveStreamsStatus: json["live_streams_status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
        liveStreams: json["live_streams"] == null ? [] : List<LiveStream>.from(json["live_streams"]!.map((x) => LiveStream.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "languages": languages == null ? [] : List<dynamic>.from(languages!.map((x) => x)),
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x)),
        "skills": skills == null ? [] : List<dynamic>.from(skills!.map((x) => x)),
        "name": name,
        "original_name": originalName,
        "image": image,
        "email": email,
        "otp": otp,
        "token": token,
        "description": description,
        "city": city,
        "call_price": callPrice,
        "call_status": callStatus,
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
        "video_call_price": videoCallPrice,
        "video_call_status": videoCallStatus,
        "is_video_call": isVideoCall,
        "is_online": isOnline,
        "is_chat": isChat,
        "is_call": isCall,
        "live_streams_status": liveStreamsStatus,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt,
        "live_streams": liveStreams == null ? [] : List<dynamic>.from(liveStreams!.map((x) => x.toJson())),
    };
}

class LiveStream {
    int? id;
    int? astrologerId;
    String? title;
    String? description;
    int? userCounts;
    int? userCommetsCount;
    int? status;
    DateTime? createdAt;
    DateTime? updatedAt;

    LiveStream({
        this.id,
        this.astrologerId,
        this.title,
        this.description,
        this.userCounts,
        this.userCommetsCount,
        this.status,
        this.createdAt,
        this.updatedAt,
    });

    factory LiveStream.fromJson(Map<String, dynamic> json) => LiveStream(
        id: json["id"],
        astrologerId: json["astrologer_id"],
        title: json["title"],
        description: json["description"],
        userCounts: json["user_counts"],
        userCommetsCount: json["user_commets_count"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "astrologer_id": astrologerId,
        "title": title,
        "description": description,
        "user_counts": userCounts,
        "user_commets_count": userCommetsCount,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
