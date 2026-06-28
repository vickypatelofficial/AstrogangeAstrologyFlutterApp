// To parse this JSON data, do
//
//     final bussinessSettingResponse = bussinessSettingResponseFromJson(jsonString);

import 'dart:convert';

BussinessSettingResponse bussinessSettingResponseFromJson(String str) =>
    BussinessSettingResponse.fromJson(json.decode(str));

String bussinessSettingResponseToJson(BussinessSettingResponse data) =>
    json.encode(data.toJson());

class BussinessSettingResponse {
  String? message;
  bool? success;
  Data? data;

  BussinessSettingResponse({
    this.message,
    this.success,
    this.data,
  });

  factory BussinessSettingResponse.fromJson(Map<String, dynamic> json) =>
      BussinessSettingResponse(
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
  String? siteName;
  String? favIcon;
  String? headerLogo;
  String? footerLogo;
  String? emailId;
  String? phoneNo1;
  String? phoneNo2;
  String? emailId2;
  String? address;
  String? footerDescription;
  String? copyright;
  int? systemLang;
  String? facebook;
  String? instagram;
  String? linkedin;
  String? twitter;
  String? youtube;
  String? razorpayKeyId;
  String? razorpayKeySecret;
  String? jyotishamAstroApiKey;
  String? aboutUs;
  String? aboutImage;
  String? shortDescription;
  String? longDescription;
  String? imageBaner;
  String? termCondition;
  String? privacy;
  String? map;
  String? refund;
  String? youtubeLink;
  String? fcmKey;
  String? popupImage;
  String? popupLink;
  String? popupType;

  int? popupStatus;
  int? chatTimer;
  int? callTimer;
  int? videoCallTimer;
  String? shipRocketEmail;
  String? shipRocketPassword;
  String? shipRocketPickupLocation;
  String? shipRocketPickupPincode;
  dynamic autoShipRocketCourier;
  String? shipRocketToken;
  String? metaTitle;
  String? metaKeywords;
  String? metaDescription;
  DateTime? createdAt;
  DateTime? updatedAt;

  Data(
      {this.id,
      this.siteName,
      this.favIcon,
      this.headerLogo,
      this.footerLogo,
      this.emailId,
      this.phoneNo1,
      this.phoneNo2,
      this.emailId2,
      this.address,
      this.footerDescription,
      this.copyright,
      this.systemLang,
      this.facebook,
      this.instagram,
      this.linkedin,
      this.twitter,
      this.youtube,
      this.razorpayKeyId,
      this.razorpayKeySecret,
      this.jyotishamAstroApiKey,
      this.aboutUs,
      this.aboutImage,
      this.shortDescription,
      this.longDescription,
      this.imageBaner,
      this.termCondition,
      this.privacy,
      this.map,
      this.refund,
      this.youtubeLink,
      this.fcmKey,
      this.popupImage,
      this.popupLink,
      this.popupStatus,
      this.chatTimer,
      this.callTimer,
      this.videoCallTimer,
      this.shipRocketEmail,
      this.shipRocketPassword,
      this.shipRocketPickupLocation,
      this.shipRocketPickupPincode,
      this.autoShipRocketCourier,
      this.shipRocketToken,
      this.metaTitle,
      this.metaKeywords,
      this.metaDescription,
      this.createdAt,
      this.updatedAt,
      this.popupType});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        siteName: json["site_name"],
        favIcon: json["fav_icon"],
        headerLogo: json["header_logo"],
        footerLogo: json["footer_logo"],
        emailId: json["email_id"],
        phoneNo1: json["phone_no1"],
        phoneNo2: json["phone_no2"],
        emailId2: json["email_id2"],
        address: json["address"],
        footerDescription: json["footer_description"],
        copyright: json["copyright"],
        systemLang: json["system_lang"],
        facebook: json["facebook"],
        instagram: json["instagram"],
        linkedin: json["linkedin"],
        twitter: json["twitter"],
        youtube: json["youtube"],
        razorpayKeyId: json["razorpay_key_id"],
        razorpayKeySecret: json["razorpay_key_secret"],
        jyotishamAstroApiKey: json["jyotisham_astro_api_key"],
        aboutUs: json["about_us"],
        aboutImage: json["about_image"],
        shortDescription: json["short_description"],
        longDescription: json["long_description"],
        imageBaner: json["image_baner"],
        termCondition: json["term_condition"],
        privacy: json["privacy"],
        map: json["map"],
        refund: json["refund"],
        youtubeLink: json["youtube_link"],
        fcmKey: json["fcm_key"],
        popupImage: json["popup_image"],
        popupLink: json["popup_link"],
        popupType: json["popup_type"],
        popupStatus: json["popup_status"],
        chatTimer: json["chat_timer"],
        callTimer: json["call_timer"],
        videoCallTimer: json["video_call_timer"],
        shipRocketEmail: json["ship_rocket_email"],
        shipRocketPassword: json["ship_rocket_password"],
        shipRocketPickupLocation: json["ship_rocket_pickup_location"],
        shipRocketPickupPincode: json["ship_rocket_pickup_pincode"],
        autoShipRocketCourier: json["auto_ship_rocket_courier"],
        shipRocketToken: json["ship_rocket_token"],
        metaTitle: json["meta_title"],
        metaKeywords: json["meta_keywords"],
        metaDescription: json["meta_description"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "site_name": siteName,
        "fav_icon": favIcon,
        "header_logo": headerLogo,
        "footer_logo": footerLogo,
        "email_id": emailId,
        "phone_no1": phoneNo1,
        "phone_no2": phoneNo2,
        "email_id2": emailId2,
        "address": address,
        "footer_description": footerDescription,
        "copyright": copyright,
        "system_lang": systemLang,
        "facebook": facebook,
        "instagram": instagram,
        "linkedin": linkedin,
        "twitter": twitter,
        "youtube": youtube,
        "razorpay_key_id": razorpayKeyId,
        "razorpay_key_secret": razorpayKeySecret,
        "jyotisham_astro_api_key": jyotishamAstroApiKey,
        "about_us": aboutUs,
        "about_image": aboutImage,
        "short_description": shortDescription,
        "long_description": longDescription,
        "image_baner": imageBaner,
        "term_condition": termCondition,
        "privacy": privacy,
        "map": map,
        "refund": refund,
        "youtube_link": youtubeLink,
        "fcm_key": fcmKey,
        "popup_image": popupImage,
        "popup_link": popupLink,
        "popup_status": popupStatus,
        "chat_timer": chatTimer,
        "call_timer": callTimer,
        "video_call_timer": videoCallTimer,
        "ship_rocket_email": shipRocketEmail,
        "ship_rocket_password": shipRocketPassword,
        "ship_rocket_pickup_location": shipRocketPickupLocation,
        "ship_rocket_pickup_pincode": shipRocketPickupPincode,
        "auto_ship_rocket_courier": autoShipRocketCourier,
        "ship_rocket_token": shipRocketToken,
        "meta_title": metaTitle,
        "meta_keywords": metaKeywords,
        "meta_description": metaDescription,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
