// To parse this JSON data, do
//
//     final notificationsModel = notificationsModelFromJson(jsonString);

import 'dart:convert';

NotificationsModel notificationsModelFromJson(String str) => NotificationsModel.fromJson(json.decode(str));

String notificationsModelToJson(NotificationsModel data) => json.encode(data.toJson());

class NotificationsModel {
    dynamic message;
    bool? success;
    NotificationsModelData? data;

    NotificationsModel({
        this.message,
        this.success,
        this.data,
    });

    factory NotificationsModel.fromJson(Map<String, dynamic> json) => NotificationsModel(
        message: json["message"],
        success: json["success"],
        data: json["data"] == null ? null : NotificationsModelData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "success": success,
        "data": data?.toJson(),
    };
}

class NotificationsModelData {
    List<NotificationElement>? notifications;
    int? unread;

    NotificationsModelData({
        this.notifications,
        this.unread,
    });

    factory NotificationsModelData.fromJson(Map<String, dynamic> json) => NotificationsModelData(
        notifications: json["notifications"] == null ? [] : List<NotificationElement>.from(json["notifications"]!.map((x) => NotificationElement.fromJson(x))),
        unread: json["unread"],
    );

    Map<String, dynamic> toJson() => {
        "notifications": notifications == null ? [] : List<dynamic>.from(notifications!.map((x) => x.toJson())),
        "unread": unread,
    };
}

class NotificationElement {
    int? id;
    int? userId;
    NotificationNotification? notification;
    NotificationData? data;
    int? read;
    String? type;
    DateTime? createdAt;
    DateTime? updatedAt;

    NotificationElement({
        this.id,
        this.userId,
        this.notification,
        this.data,
        this.read,
        this.type,
        this.createdAt,
        this.updatedAt,
    });

    factory NotificationElement.fromJson(Map<String, dynamic> json) => NotificationElement(
        id: json["id"],
        userId: json["user_id"],
        notification: json["notification"] == null ? null : NotificationNotification.fromJson(json["notification"]),
        data: json["data"] == null ? null : NotificationData.fromJson(json["data"]),
        read: json["read"],
        type: json["type"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "notification": notification?.toJson(),
        "data": data?.toJson(),
        "read": read,
        "type": type,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}

class NotificationData {
    String? type;
    DateTime? dateTime;

    NotificationData({
        this.type,
        this.dateTime,
    });

    factory NotificationData.fromJson(Map<String, dynamic> json) => NotificationData(
        type: json["type"],
        dateTime: json["date_time"] == null ? null : DateTime.parse(json["date_time"]),
    );

    Map<String, dynamic> toJson() => {
        "type": type,
        "date_time": dateTime?.toIso8601String(),
    };
}

class NotificationNotification {
    String? title;
    String? body;
    String? image;

    NotificationNotification({
        this.title,
        this.body,
        this.image,
    });

    factory NotificationNotification.fromJson(Map<String, dynamic> json) => NotificationNotification(
        title: json["title"],
        body: json["body"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "title": title,
        "body": body,
        "image": image,
    };
}
