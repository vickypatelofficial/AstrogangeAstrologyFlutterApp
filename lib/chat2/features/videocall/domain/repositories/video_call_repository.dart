abstract class VideoCallRepository {
  Future<void> sendCallerNotification(
      {String? token,
      String? title,
      String? message,
      String? body,
      Map<String, dynamic>? param});
  Future<void> saveMissedCall(
      {required String callerid,
      required String receiverid,
      required String callerName,
      required String receiverName,
      required String type,
      required int callerNumber,
      required int receiverNumber});
}
