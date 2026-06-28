import 'dart:io';

abstract class ChatRemoteDataSource {
  Future<void> sendNotification(
      {String? token,
      String? title,
      String? message,
      String? body,
      Map<String, dynamic>? param});
  Future<void> sendMessageToPanel(
      {required String chatid,
      required String text,
      required String loginType,
      String? userid,
      File? image,
      required String astroId});
}
