import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:sjdvs/utils/constents.dart';
import '../model/love_comaptibility_model.dart';

class LoveCompatibilityController extends GetxController {
  final Dio _dio = Dio();
  String? language = 'en';

  final isLoading = false.obs;
  final isSuccess = false.obs;
  var boySelectedNumber = (-1).obs;
  var girlSelectedNumber = (-1).obs;
  RxBool showButton = true.obs;
  LoveComaptibilityModel loveCompatModel = LoveComaptibilityModel();

  @override
  void onInit() {
    super.onInit();
    language = Constants.box.read("selectedLanguage") ?? 'en';
    _dio.options.headers = {
      'key': Constants.jyotishamAstroKey,
    };
  }

  void updateBoySelectedNumber(int selectedIndex) {
    boySelectedNumber.value = selectedIndex;
  }

  void updateGirlSelectedNumber(int selectedIndex) {
    girlSelectedNumber.value = selectedIndex;
  }

  Future<void> getLoveCompat(String girlSelectedIndex, String boySelectedIndex) async {
    isLoading(true);
    try {
      final response = await _dio.get(
          '${Constants.getWesternMatch}boy_sign=$boySelectedIndex&girl_sign=$girlSelectedIndex&lang=$language');

      if (response.statusCode == 200) {
        loveCompatModel = LoveComaptibilityModel.fromJson(response.data);
        if (loveCompatModel.status == Constants.vedicSuccess) {
          isSuccess(true);
          showButton.value = true;
        } else {
          isSuccess(false);
        }
      } else {
        debugPrint('[LoveCompatibilityController] getLoveCompat->OnApiError');
      }
    } catch (e) {
      isSuccess(false);
      debugPrint('[LoveCompatibilityController] getLoveCompat->OnException:${e.toString()}');
    } finally {
      isLoading(false);
    }
  }
}