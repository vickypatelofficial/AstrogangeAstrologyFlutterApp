class AstrologerEntity {
  dynamic id;
  List<String>? languages;
  List<String>? categories;
  List<String>? skills;
  String? name;
  String? image;
  String? email;
  dynamic otp;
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
  dynamic status;
  String? videoCallPrice;
  dynamic videoCallStatus;
  dynamic isVideoCall;
  dynamic isOnline;
  dynamic isChat;
  dynamic isCall;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;

  AstrologerEntity({
    this.id,
    this.languages,
    this.categories,
    this.skills,
    this.name,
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
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory AstrologerEntity.fromJson(Map<String, dynamic> json) {
    return AstrologerEntity(
      id: json["id"],
      languages: json["languages"] == null
          ? []
          : List<String>.from(json["languages"]!.map((x) => x)),
      categories: json["categories"] == null
          ? []
          : List<String>.from(json["categories"]!.map((x) => x)),
      skills: json["skills"] == null
          ? []
          : List<String>.from(json["skills"]!.map((x) => x)),
      name: json["name"],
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
      createdAt: json["created_at"] == null
          ? null
          : DateTime.parse(json["created_at"]),
      updatedAt: json["updated_at"] == null
          ? null
          : DateTime.parse(json["updated_at"]),
      deletedAt: json["deleted_at"],
    );
  }
}
