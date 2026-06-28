

import 'package:sjdvs/chat2/features/videocall/domain/repositories/video_call_repository.dart';

class SaveMissedCallUseCase {
  final VideoCallRepository repository;

  SaveMissedCallUseCase({required this.repository});

  Future<void> call(
      {required String callerid,
      required String receiverid,
      required String callerName,
      required String receiverName,
      required String type,
      required int callerNumber,
      required int receiverNumber}) async {
    return await repository.saveMissedCall(
        callerid: callerid,
        receiverid: receiverid,
        callerName: callerName,
        receiverName: receiverName,
        callerNumber: callerNumber,
        receiverNumber: receiverNumber,
        type: type);
  }
}
