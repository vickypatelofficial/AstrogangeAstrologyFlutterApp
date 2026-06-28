import 'package:sjdvs/chat2/features/chat/domain/repositories/chat_repository.dart';

class SendNotificationUseCase {
  final ChatRepository repository;

  SendNotificationUseCase({required this.repository});

  Future<void> call(
      {String? token,
      String? title,
      String? message,
      String? body,
      Map<String, dynamic>? param}) async {
    return await repository.sendNotification(
        token: token, title: title, message: message, body: body, param: param);
  }
}
