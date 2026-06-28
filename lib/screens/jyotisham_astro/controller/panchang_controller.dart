import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sjdvs/utils/constents.dart';
import '../model/data/vedic_data.dart';
import '../model/panchang_model.dart';

class PanchangController extends GetxController {
  final Dio _dio = Dio();
  String? language = 'en';

  var currentTime = ''.obs;

  //Panchang
  final isPanchangLoading = false.obs;
  final isPanchangSuccess = false.obs;
  PanchangModel panchangModel = PanchangModel();

  @override
  void onInit() {
    super.onInit();
    language = Constants.box.read("selectedLanguage") ?? 'en';
    _dio.options.headers = {
      'key': Constants.jyotishamAstroKey,
    };

    Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      currentTime.value = _formatDateTime(DateTime.now());
    });
  }


  String _formatDateTime(DateTime dateTime) {
    return DateFormat('hh:mm:ss a').format(dateTime); // 12-hour format with AM/PM
  }

  Future<void> getPanchang(KundliData data) async {
    isPanchangLoading(true);
    try {
      print("Request ${Constants.getPanchang}&date=${data.dob}&tz=${data.timeZone}&latitude=${data.latitude}&longitude=${data.longitude}&time=${data.tob}&lang=$language");
      final response = await _dio.get('${Constants.getPanchang}&date=${data.dob}&tz=${data.timeZone}&latitude=${data.latitude}&longitude=${data.longitude}&time=${data.tob}&lang=$language');
      if (response.statusCode == 200) {
        print("=======response.data=====${response.data}======");
        panchangModel = PanchangModel.fromJson(response.data);
        if (panchangModel.status == Constants.vedicSuccess) {
          isPanchangSuccess(true);
        } else {
          isPanchangSuccess(false);
        }
      } else {
        if (kDebugMode) {
          print('OnApiError');
        }
      }
    } catch (e) {
      isPanchangSuccess(false);
      if (kDebugMode) {
        print('OnException==> ${e.toString()}');
      }
    } finally {
      isPanchangLoading(false);
    }
  }
}

