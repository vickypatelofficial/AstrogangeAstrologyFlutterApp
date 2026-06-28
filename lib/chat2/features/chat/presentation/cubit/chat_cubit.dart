import 'dart:io';

import 'package:sjdvs/chat2/features/chat/domain/usecases/send_msg_to_panel.dart';
import 'package:sjdvs/chat2/features/chat/domain/usecases/send_notification_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final SendNotificationUseCase sendNotificationUseCase;
  final SendMessageToPanelUseCase sendMessageToPanelUseCase;
  ChatCubit({
    required this.sendNotificationUseCase,
    required this.sendMessageToPanelUseCase,
  }) : super(ChatInitial());

  Future<void> sendNotifiation(
      {String? token,
      String? title,
      String? body,
      String? message,
      Map<String, dynamic>? param}) async {
    try {
      emit(ChatInitial());
      await sendNotificationUseCase.call(
          token: token,
          title: title,
          body: body,
          message: message,
          param: param);
    } catch (e) {
      emit(ChatError());
    }
  }

  Future<void> sendMessageToPanel(
      {required String chatid,
      required String text,
      required String loginType,
      String? userid,
      File? image,
      required String astroId}) async {
    try {
      await sendMessageToPanelUseCase.call(
          chatid: chatid,
          text: text,
          image: image,
          loginType: loginType,
          astroId: astroId,
          userid: userid);
    } catch (e) {}
  }
}
