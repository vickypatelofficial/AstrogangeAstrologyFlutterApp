import 'dart:convert';
import 'dart:io';

import 'package:sjdvs/chat2/config/services/api_client.dart';
import 'package:sjdvs/chat2/config/services/dio_exceptions.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/features/chat/data/datasources/chat_remote_data_source.dart';
import 'package:dio/dio.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sjdvs/utils/common_mehtods.dart';
import 'package:sjdvs/utils/constents.dart' as cons;

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final API api;

  ChatRemoteDataSourceImpl(this.api);
  @override
Future<void> sendNotification({
  String? token,
  String? title,
  String? message,
  String? body,
  Map<String, dynamic>? param,
}) async {
  try {
    String? accessToken = await CommonMethods.getAccessToken();
    final _dio = Dio();

    _dio.options.headers = <String, String>{
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $accessToken',
    };

    var data = {
      "message": {
        'token': token,
        'data': <String, dynamic>{
          'title': title,
          'message': body,
          'body': body,
          'channelId': 'astrosane',
          'channelName': 'astrosane',
          'sound': 'notification_chat',
          'roomId': param?['roomId'] ?? "", // 🆕 Send chat room ID
          'isHistory': 'false', // 🆕 any extra param
          'maxDuration': '${param?['maxDuration'] ?? 0}',
        },
        'notification': <String, dynamic>{
          'title': title,
          'body': body,
        },
        "android": {
          "priority": "high",
          "notification": {
            "sound": "notification_chat",
            "channel_id": "astrosane",
          }
        },
        "apns": {
          "payload": {
            "aps": {
              "sound": "notification_chat",
            }
          }
        }
      }
    };

    await _dio.post(
      'https://fcm.googleapis.com/v1/projects/sjdvs-279be/messages:send',
      data: jsonEncode(data),
    );
  } on DioError catch (e) {
    final error = DioExceptions.fromDioError(e).toString();
    Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
    rethrow;
  }
}


  @override
  Future<void> sendMessageToPanel(
      {required String chatid,
      required String text,
      required String loginType,
      String? userid,
      File? image,
      required String astroId}) async {
    try {
      FormData data = FormData.fromMap({
        "chatid": chatid,
        "msg_text": text,
        "user_type": loginType,
        "user_id": userid,
        "imagepath":
            image != null ? await MultipartFile.fromFile(image.path) : null,
        "astrologer_id": astroId
      });

      var res = await api.getDio.post(Constants.chatapi,
          data: data,
          options: Options(headers: {
            "authorization": "Bearer ${cons.Constants.box.read("access_token")}"
          }));
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }
}
