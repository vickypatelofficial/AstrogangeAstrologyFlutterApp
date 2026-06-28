class NotificationsEntity {
  final String? message;
  final int? code;
  final List<NotificationDataEntity>? data;

  NotificationsEntity({
    this.message,
    this.code,
    this.data,
  });

  factory NotificationsEntity.fromJson(Map<String, dynamic> json) =>
      NotificationsEntity(
        message: json["message"],
        code: json["code"],
        data: json["data"] == null
            ? []
            : List<NotificationDataEntity>.from(
                json["data"]!.map((x) => NotificationDataEntity.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "code": code,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class NotificationDataEntity {
  final String? title;
  final String? body;
  final String? sender;
  final DateTime? dateTime;
  final String? id;

  NotificationDataEntity({
    this.title,
    this.body,
    this.sender,
    this.dateTime,
    this.id,
  });

  factory NotificationDataEntity.fromJson(Map<String, dynamic> json) =>
      NotificationDataEntity(
        title: json["Title"],
        body: json["Body"],
        sender: json["Sender"],
        dateTime:
            json["DateTime"] == null ? null : DateTime.parse(json["DateTime"]),
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "Title": title,
        "Body": body,
        "Sender": sender,
        "DateTime": dateTime?.toIso8601String(),
        "id": id,
      };
}
