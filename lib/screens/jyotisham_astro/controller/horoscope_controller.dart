import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:sjdvs/utils/constents.dart';
import '../model/horoscope_daily_model.dart';
import '../model/horoscope_monthly_model.dart';
import '../model/horoscope_weekly_model.dart';

class HoroscopeController extends GetxController {
  final Dio _dio = Dio();
  String? language = 'en';

  //Daily Horoscope
  final isDailyHoroscopeLoading = false.obs;
  final isDailyHoroscopeSuccess = false.obs;
  HoroscopeDailyModel dailyHoroscopeModel = HoroscopeDailyModel();

  //Weekly Horoscope
  final isWeeklyHoroscopeLoading = false.obs;
  final isWeeklyHoroscopeSuccess = false.obs;
  HoroscopeWeeklyModel weeklyHoroscopeModel = HoroscopeWeeklyModel();

  //Yearly
  final isYearlyLoading = false.obs;
  final isYearlySuccess = false.obs;
  HoroscopeMonthlyModel horoscopeMonthlyModel = HoroscopeMonthlyModel();

  @override
  void onInit() {
    super.onInit();
    language = Constants.box.read("selectedLanguage") ?? 'en';
    _dio.options.headers = {
      'key': Constants.jyotishamAstroKey,
    };
  }

  //Daily Horoscope
  Future<void> getDailyHoroscope(String zodiac,String day) async {
    isDailyHoroscopeLoading(true);

  print("=====url===getDailyHoroscope==headers=====${_dio.options.headers}======");

    print("=====url===getDailyHoroscope=======${Constants.getHoroscopeDaily}zodiac=$zodiac&day=$day&lang=$language======");
    try {
      final response = await _dio.get(
          '${Constants.getHoroscopeDaily}zodiac=$zodiac&day=$day&lang=$language');

      if (response.statusCode == 200) {
        dailyHoroscopeModel = HoroscopeDailyModel.fromJson(response.data);
        if (dailyHoroscopeModel.status == Constants.vedicSuccess) {
          isDailyHoroscopeSuccess(true);
        } else {
          isDailyHoroscopeSuccess(false);
        }
      } else {
        print("===response.data===${response.data}========");
        debugPrint('[HoroscopeController] getDailyHoroscope->OnApiError');
      }
    } catch (e) {
      isDailyHoroscopeSuccess(false);
      debugPrint(
          '[HoroscopeController] getDailyHoroscope->OnException:${e.toString()}');
    } finally {
      isDailyHoroscopeLoading(false);
    }
  }

  //Weekly Horoscope
  Future<void> getWeeklyHoroscope(String zodiac) async {
    isWeeklyHoroscopeLoading(true);
    try {
      final response = await _dio.get(
          '${Constants.getHoroscopeWeekly}zodiac=$zodiac&lang=$language');

      if (response.statusCode == 200) {
        weeklyHoroscopeModel = HoroscopeWeeklyModel.fromJson(response.data);
        if (weeklyHoroscopeModel.status == Constants.vedicSuccess) {
          isWeeklyHoroscopeSuccess(true);
        } else {
          isWeeklyHoroscopeSuccess(false);
        }
      } else {
        debugPrint('[HoroscopeController] getWeeklyHoroscope->OnApiError');
      }
    } catch (e) {
      isWeeklyHoroscopeSuccess(false);
      debugPrint(
          '[HoroscopeController] getWeeklyHoroscope->OnException:${e.toString()}');
    } finally {
      isWeeklyHoroscopeLoading(false);
    }
  }

  //Yearly
  Future<void> getMonthlyHoroscope(String zodiac) async {
    isYearlyLoading(true);
    try {
      final response = await _dio.get(
          '${Constants.getHoroscopeMonthly}zodiac=$zodiac&lang=$language');

      if (response.statusCode == 200) {
        horoscopeMonthlyModel = HoroscopeMonthlyModel.fromJson(response.data);
        if (horoscopeMonthlyModel.status == Constants.vedicSuccess) {
          isYearlySuccess(true);
        } else {
          isYearlySuccess(false);
        }
      } else {
        debugPrint('[HoroscopeController] getYearlyHoroscope->OnApiError');
      }
    } catch (e) {
      isYearlySuccess(false);
      debugPrint(
          '[HoroscopeController] getYearlyHoroscope->OnException:${e.toString()}');
    } finally {
      isYearlyLoading(false);
    }
  }
}
