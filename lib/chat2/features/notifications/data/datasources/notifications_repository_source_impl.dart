import 'dart:convert';

import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/features/notifications/data/datasources/notifications_repository_source.dart';
import 'package:sjdvs/chat2/features/notifications/data/models/notifications_model.dart';
import 'package:sjdvs/chat2/features/notifications/domain/entities/notifications_entity.dart';
import 'package:dio/dio.dart';

class NotificationsRepositorySourceImpl extends NotificationsRepositorySource {
  final Dio dio;

  NotificationsRepositorySourceImpl({required this.dio});
  @override
  Future<NotificationsEntity> getNotifications() async {
  final response = await dio.get(Constants.getNotifciationsUrl);
  final notificationsModel = notificationsModelFromJson(jsonEncode(response.data));
  return convertToNotificationsEntity(notificationsModel);
}

NotificationsEntity convertToNotificationsEntity(NotificationsModel model) {
  return NotificationsEntity(
    message: model.message,
    code: 200,
    data: model.data != null
        ? model.data!.notifications != null
            ? model.data!.notifications!
                .map((element) => convertToNotificationDataEntity(element))
                .toList()
            : []:[]
  );
}


NotificationDataEntity convertToNotificationDataEntity(NotificationElement element) {
  return NotificationDataEntity(
    title: element.notification?.title,
    body: element.notification?.body,
    sender: element.userId.toString(),
    dateTime: element.data?.dateTime,
    id: element.id?.toString(),
  );
}


}