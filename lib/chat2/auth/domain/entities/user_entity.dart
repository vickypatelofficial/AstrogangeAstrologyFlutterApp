import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'user_entity.g.dart';

@HiveType(typeId: 0)
class UserEntity extends Equatable {
  @HiveField(0)
  final String? userName;
  @HiveField(1)
  final String? userMobileNo;
  @HiveField(2)
  final String? userId;
  @HiveField(3)
  final String? userIdFirebase;
  @HiveField(4)
  final String? deviceToken;
  @HiveField(5)
  final String? profileImage;
  @HiveField(6)
  final String? walletBalace;

  @HiveField(6)
  final String? gender;
  @HiveField(6)
  final String? address;
  @HiveField(7)
  final String? userType;
  @HiveField(8)
  final Timestamp? createdAt;
  @HiveField(9)
  final Map<String, dynamic>? metadata;
  @HiveField(10)
  final bool isOnline;
  @HiveField(11)
  final bool isTyping;

  @HiveField(10)
  final int? firstChat;
  @HiveField(10)
  final int? firstCall;
  @HiveField(10)
  final int? firstVideo;
  @HiveField(10)
  final String? pincode;
  const UserEntity(
      {this.userName,
      this.isOnline = true,
      this.isTyping = false,
      this.userMobileNo,
      this.userIdFirebase,
      this.userId,
      this.deviceToken,
      this.profileImage,
      this.walletBalace,
      this.createdAt,
      this.userType,
      this.metadata,
      this.address,
      this.firstChat,
      this.firstCall,
      this.firstVideo,this.pincode,
      this.gender});

  @override
  List<Object?> get props => [
        userName,
        userMobileNo,
        userIdFirebase,
        userId,
        deviceToken,
        profileImage,
        walletBalace,
        userType,
        createdAt,
        metadata,
        isOnline,
        isTyping,
        address,
        gender,
        firstChat,
        firstCall,
        firstVideo,
        pincode
      ];

  UserEntity copyWith({
    String? userName,
    String? userMobileNo,
    String? userId,
    String? userIdFirebase,
    String? deviceToken,
    String? profileImage,
    String? gender,
    String? address,
    String? walletBalace,
    String? userType,
    Timestamp? createdAt,
    bool? isOnline,
    bool? isTyping,
    int? firstChat,
    int? firstCall,
    int? firstVideo,
    String? pincode,
    Map<String, dynamic>? metadata,
  }) {
    return UserEntity(
        userId: userId ?? this.userId,
        userName: userName ?? this.userName,
        userMobileNo: userMobileNo ?? this.userMobileNo,
        userIdFirebase: userIdFirebase ?? this.userIdFirebase,
        deviceToken: deviceToken ?? this.deviceToken,
        profileImage: profileImage ?? this.profileImage,
        walletBalace: walletBalace ?? this.walletBalace,
        gender: gender ?? this.gender,
        address: address ?? this.address,
        userType: userType ?? this.userType,
        createdAt: createdAt ?? this.createdAt,
        isOnline: isOnline ?? this.isOnline,
        isTyping: isTyping ?? this.isTyping,
        metadata: metadata ?? this.metadata,
        firstCall: firstChat ?? this.firstCall,
        firstVideo: firstVideo ?? this.firstVideo,
        pincode: pincode?? this.pincode,
        firstChat: firstChat ?? this.firstChat);
  }

  factory UserEntity.fromApi(Map<String, dynamic> json, String userType) {
    return UserEntity(
      userIdFirebase: json['phone'],
      userName: json['name'],
      userMobileNo: json['phone'],
      firstVideo: json['first_video_call'] ?? 0,
      firstChat: json["first_chat"] ?? 0, // Set a default value if null
      firstCall: json["first_call"] ?? 0, // Set a default value if null
      userId: json['id'].toString(),
      profileImage: json['image'],
      walletBalace: json['my_ballence'].toString(),
      pincode: json['pincode'].toString(),
      userType: userType,
      createdAt: json['created_at'] != null
          ? Timestamp.fromMillisecondsSinceEpoch(
              DateTime.parse(json['created_at']).millisecondsSinceEpoch,
            )
          : null,
      metadata: {
        "first_chat":
            json["first_chat"] ?? 0, // Ensure metadata is set consistently
        "first_call": json["first_call"] ?? 0,
        "first_video_call": json["first_video_call"] ?? 0,
        'pincode': json['pincode']??'',
        'gender': json['gender'],
        'address': json['address'],
        'status': json['status'],
        'fcm_token': json['fcm_token'],
        'email_verified_at': json['email_verified_at'],
        'updated_at': json['updated_at'],
      },
    );
  }

  factory UserEntity.fromFirebaseUser(User user) {
    return UserEntity(
      userIdFirebase: user.uid,
      userName: user.displayName,
      userMobileNo: user.phoneNumber,
      createdAt: user.metadata.creationTime != null
          ? Timestamp.fromDate(user.metadata.creationTime!)
          : null,
    );
  }

  Future<UserEntity> fetchMetaData() async {
    DocumentSnapshot snapshot = await FirebaseFirestore.instance
        .collection('users')
        .doc(userMobileNo)
        .get();
    final metadata = snapshot.exists ? snapshot.get('metadata') : null;

    return copyWith(metadata: metadata);
  }

  UserEntity copyWithUpdatedMetadataField(String field, dynamic value) {
    final updatedMetadata = {
      ...(metadata ?? {}),
      field: value,
    };

    final updatedEntity = copyWith(metadata: updatedMetadata);

    // Preserve existing metadata fields
    final mergedMetadata = {
      ...(updatedEntity.metadata ?? {}),
      ...updatedMetadata,
    };

    return updatedEntity.copyWith(metadata: mergedMetadata);
  }

  Map<String, dynamic> toDocument() {
    final document = {
      "userId": userId,
      "isOnline": isOnline,
      "isTyping": isTyping,
      "firstName": userName,
      "mobileno": userMobileNo,
      "id": userIdFirebase,
      "imageUrl": profileImage,
      "userType": userType,
      "device_token": deviceToken,
      "createdAt": FieldValue.serverTimestamp(),
      "metadata": metadata
    };

    document.removeWhere((key, value) => value == null);
    return document;
  }
}
