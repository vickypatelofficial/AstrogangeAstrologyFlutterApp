import 'package:sjdvs/chat2/features/notifications/domain/entities/notifications_entity.dart';

abstract class NotificationsRepository {
  Future<NotificationsEntity> getNotifications();
}
