import 'package:sjdvs/chat2/features/notifications/domain/entities/notifications_entity.dart';

abstract class NotificationsRepositorySource {
  Future<NotificationsEntity> getNotifications();
}
