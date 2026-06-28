import 'dart:io';

import 'package:sjdvs/chat2/features/chat/data/datasources/chat_remote_data_source.dart';
import 'package:sjdvs/chat2/features/chat/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource source;

  ChatRepositoryImpl(this.source);
  @override
  Future<void> sendNotification(
      {String? token,
      String? title,
      String? message,
      String? body,
      Map<String, dynamic>? param}) async {
    return await source.sendNotification(
        token: token, title: title, message: message, body: body, param: param);
  }

  @override
  Future<void> sendMessageToPanel(
      {required String chatid,
      required String text,
      File? image,
      required String loginType,
      String? userid,
      required String astroId}) async {
    return await source.sendMessageToPanel(
        chatid: chatid,
        text: text,
        loginType: loginType,
        astroId: astroId,
        userid: userid);
  }
}
