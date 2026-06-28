import 'dart:io';

import 'package:sjdvs/chat2/features/chat/domain/repositories/chat_repository.dart';

class SendMessageToPanelUseCase {
  final ChatRepository repository;

  SendMessageToPanelUseCase(this.repository);
  Future<void> call(
      {required String chatid,
      required String text,
      required String loginType,
      String? userid,
      File? image,
      required String astroId}) async {
    return await repository.sendMessageToPanel(
        chatid: chatid,
        text: text,
        image: image,
        loginType: loginType,
        astroId: astroId,
        userid: userid);
  }
}
