// ignore_for_file: use_build_context_synchronously

import 'dart:async';

import 'package:sjdvs/chat2/config/utils/assets.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';
import 'package:sjdvs/chat2/features/voicecall/presentation/cubit/voicecall_state.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:sjdvs/utils/constents.dart' as con;

class VoiceCallerCubit extends Cubit<VoiceCallerState> {
  VoiceCallerCubit() : super(VoiceCallerInitial());

  dial(
      {required UserEntity from,
      required AstrologerEntity to,
      required BuildContext context,
      required int maxTime}) async {
    final _dio = Dio();
    _dio.interceptors.add(PrettyDioLogger());
    _dio.options.connectTimeout = const Duration(seconds: 18);
    _dio.options.receiveTimeout = const Duration(seconds: 20);
    _dio.options.headers = {
      "x-api-key": "oomfKA3I2K6TCJYistHyb7sDf0l0F6c8AZro5DJh",
      "Content-Type": "application/json",
      'Authorization': 'Bearer ${con.Constants.box.read("access_token")}'
    };
    final duration = maxTime;
    print("maxTime $maxTime");

    var callUrl =
        "https://prpmobility.com//Api/ClickCallReq.aspx?uname=${Constants.userName}&pass="
        "${Constants.password}&reqid=${to.id}&bparty=${from.userMobileNo?.replaceFirst("91", "")}&aparty="
        "${to.phone?.replaceFirst("91", "")}&if_custom_duration=1&custom_duration=$duration&source=WEBGUI";
    
    FormData data = FormData.fromMap({
      "outgoing_picked": from.userMobileNo,
      "src": to.phone,
      "callback_event": () => "${Constants.baseUrl}webhook_deev",
      "callback_url": () => "${Constants.baseUrl}webhook_deev",
      "max_duration": duration,
      'duration_in': '1',
      'duration_out': '$duration',
      
    });
    showDialog(
      context: context,
      barrierColor: Colors.white,
      barrierDismissible: false,
      useSafeArea: false,
      builder: (BuildContext context) {
        return FullScreenDialog();
      },
    );
    await _dio.post(callUrl, data: data).then((value) async {
      Fluttertoast.showToast(msg: value.data);
      FormData data2 = FormData.fromMap({
        "myoprater_unique_id": "",
        "refrence_id": "${to.id}",
        "user_id": "${from.userId}" ?? "",
        "astroger_cost": "${to.callPrice}",
        "astrologer_id": "${to.id}",
       
      });
      _dio.post("${Constants.baseUrl}${Constants.calltimecountUrl}",
          data: data2);
    });
  }
}

class FullScreenDialog extends StatefulWidget {
  @override
  _FullScreenDialogState createState() => _FullScreenDialogState();
}

class _FullScreenDialogState extends State<FullScreenDialog> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 15), () {
      Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shadowColor: Colors.white,
      insetPadding: EdgeInsets.zero,
      child: SizedBox.expand(
        child: Center(
          child: Image.asset(Assets.callAnnouncement),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
