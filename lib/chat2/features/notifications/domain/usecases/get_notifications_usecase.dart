import 'package:sjdvs/chat2/features/notifications/domain/entities/notifications_entity.dart';
import 'package:sjdvs/chat2/features/notifications/domain/repositories/notifications_repository.dart';

class GetNotifications {
  final NotificationsRepository notificationsRepository;

  GetNotifications({required this.notificationsRepository});

  Future<NotificationsEntity> call() async {
    return notificationsRepository.getNotifications();
  }
}
