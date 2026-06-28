import 'package:sjdvs/chat2/features/voicecall/domain/repositories/voicecall_repository.dart';

class SendCallerNotificationUseCase {
  final VoiceCallRepository repository;

  SendCallerNotificationUseCase({required this.repository});
  Future<void> call(
      {String? token,
      String? title,
      String? message,
      String? body,
      Map<String, dynamic>? param}) async {
    return await repository.sendCallerNotification(
        token: token, title: title, message: message, body: body, param: param);
  }
}
