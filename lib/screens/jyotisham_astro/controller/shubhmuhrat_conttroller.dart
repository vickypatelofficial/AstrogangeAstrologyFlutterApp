import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../model/shubhmuhrat_choghadiya_model.dart';
import '../model/shubhmuhrat_hora_model.dart';

class ShubhmuhratController extends GetxController {
  final Dio _dio = Dio();

  //Hora
  final isHoraLoading = false.obs;
  final isHoraSuccess = false.obs;
  ShubhmuhratHoraModel horaModel = ShubhmuhratHoraModel();

  //Choghadiya
  final isChoghadiyaLoading = false.obs;
  final isChoghadiyaSuccess = false.obs;
  ShubhmuhratChoghadiyaModel choghadiyaModel = ShubhmuhratChoghadiyaModel();

  Future<void> getChoghadiya() async {
    // final DateTime selectedDate = DateTime.now();
    // final formattedDate = DateFormat('dd/MM/yyyy').format(selectedDate);
    //
    // final currentTime = DateTime.now();
    // final formattedTime = DateFormat.Hm().format(currentTime);
    //
    // isChoghadiyaLoading(true);
    // try {
    //   String? latitude =
    //       await SharedPreferencesHelper.getData(Constants.latitude);
    //   String? longitude =
    //       await SharedPreferencesHelper.getData(Constants.longitude);
    //   String? vedicApiKey =
    //       await SharedPreferencesHelper.getData(Constants.vedicApiKey);
    //   String? language =
    //       await SharedPreferencesHelper.getData(Constants.appLanguage);
    //
    //   final response = await _dio.get(
    //       '${Constants.getShubhMuhratChoghadiya}api_key=$vedicApiKey&date=$formattedDate&tz=${Constants.vedicAstroTz}&lat=$latitude&lon=$longitude&time=$formattedTime&lang=$language');
    //   if (response.statusCode == 200) {
    //     choghadiyaModel = ShubhmuhratChoghadiyaModel.fromJson(response.data);
    //     if (choghadiyaModel.status == Constants.vedicSuccess) {
    //       isChoghadiyaSuccess(true);
    //     } else {
    //       isChoghadiyaSuccess(false);
    //     }
    //   } else {
    //     if (kDebugMode) {
    //       print('OnApiError');
    //     }
    //   }
    // } catch (e) {
    //   isChoghadiyaSuccess(false);
    //   if (kDebugMode) {
    //     print('OnException==> ${e.toString()}');
    //   }
    // } finally {
    //   isChoghadiyaLoading(false);
    // }
  }

  Future<void> getHora() async {
    // final DateTime selectedDate = DateTime.now();
    // final formattedDate = DateFormat('dd/MM/yyyy').format(selectedDate);
    //
    // final currentTime = DateTime.now();
    // final formattedTime = DateFormat.Hm().format(currentTime);
    //
    // isHoraLoading(true);
    // try {
    //   String? vedicApiKey =
    //       await SharedPreferencesHelper.getData(Constants.vedicApiKey);
    //   String? language =
    //       await SharedPreferencesHelper.getData(Constants.appLanguage);
    //   String? latitude =
    //       await SharedPreferencesHelper.getData(Constants.latitude);
    //   String? longitude =
    //       await SharedPreferencesHelper.getData(Constants.longitude);
    //   final response = await _dio.get(
    //       '${Constants.getShubhMuhratHora}api_key=$vedicApiKey&date=$formattedDate&tz=${Constants.vedicAstroTz}&lat=$latitude&lon=$longitude&time=$formattedTime&lang=$language');
    //
    //   if (response.statusCode == 200) {
    //     horaModel = ShubhmuhratHoraModel.fromJson(response.data);
    //     if (horaModel.status == Constants.vedicSuccess) {
    //       isHoraSuccess(true);
    //     } else {
    //       isHoraSuccess(false);
    //     }
    //   } else {
    //     if (kDebugMode) {
    //       print('OnApiError');
    //     }
    //   }
    // } catch (e) {
    //   isHoraSuccess(false);
    //   if (kDebugMode) {
    //     print('OnException==> ${e.toString()}');
    //   }
    // } finally {
    //   isHoraLoading(false);
    // }
  }
}
