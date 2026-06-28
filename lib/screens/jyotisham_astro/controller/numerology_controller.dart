import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:get/get.dart';
import 'package:sjdvs/utils/common_mehtods.dart';

import 'package:sjdvs/utils/constents.dart';
import '../model/numerology_model.dart';

class NumerologyController extends GetxController {
  final Dio _dio = Dio();
  String? language = 'en';

  final TextEditingController nameController = TextEditingController();
  final TextEditingController dobController = TextEditingController();

  //Numerology
  final isNumerologyLoading = false.obs;
  final isNumerologySuccess = false.obs;
  NumerologyModel numerologyModel = NumerologyModel();

  @override
  void onInit() {
    super.onInit();
    language = Constants.box.read("selectedLanguage") ?? 'en';
    _dio.options.headers = {
      'key': Constants.jyotishamAstroKey,
    };
  }

  Future<void> getNumerology(String name, String dob) async {
    isNumerologyLoading(true);
    try {
      final response = await _dio.get('${Constants.getNumerologyPrediction}name=$name&date=$dob&lang=$language');
      if (response.statusCode == 200) {
       
        numerologyModel = NumerologyModel.fromJson(response.data);
        if (numerologyModel.status == Constants.vedicSuccess) {
          isNumerologySuccess(true);
        } else {
          isNumerologySuccess(false);
        }
      } else {
        debugPrint('[NumerologyController] getNumerology->OnApiError');
      }
    } catch (e) {
      isNumerologySuccess(false);
      debugPrint('[NumerologyController] getNumerology->OnException:${e.toString()}');
    } finally {
      isNumerologyLoading(false);
    }
  }
}