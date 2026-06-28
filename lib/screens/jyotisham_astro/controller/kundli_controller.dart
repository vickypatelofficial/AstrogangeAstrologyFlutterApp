import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:sjdvs/utils/common_mehtods.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:xml/xml.dart' as xml;
import '../model/kundli_ascendants_model.dart';
import '../model/kundli_basics_avkhada_model.dart';
import '../model/kundli_currentmaha_dashafull_model.dart';
import '../model/kundli_kaalsarpDosh_model.dart';
import '../model/kundli_mahadasha_full_model.dart';
import '../model/kundli_mahadasha_model.dart';
import '../model/kundli_mangalDosh_model.dart';
import '../model/kundli_manglik_model.dart';
import '../model/kundli_pitraDosh_model.dart';
import '../model/kundli_planets_model.dart';
import '../model/data/vedic_data.dart';
import '../model/panchang_model.dart';

class KundliController extends GetxController {
  final Dio _dio = Dio();
  String? language = 'en';

  //Charts
  RxInt chartChannelSelectedIndex = 0.obs;
  RxInt chartSelectedIndex = 0.obs;
  final isChartLoading = false.obs;
  final isChartSuccess = false.obs;
  final RxString chartSvg = ''.obs;

  //BasicsAva
  final isBasicsDetailsLoading = false.obs;
  final isBasicsDetailsSuccess = false.obs;
  KundliBasicsAvakhadaModel basicsDetailsModel = KundliBasicsAvakhadaModel();

  //Planets
  final isPlanetasLoading = false.obs;
  final isPlanetasSuccess = false.obs;
  KundliPlanetsModel planetasModel = KundliPlanetsModel();

  //MahaDasha
  final isDashaLoading = false.obs;
  final isDashaSuccess = false.obs;
  KundliMahadashaModel mahadashaModel = KundliMahadashaModel();

  //MahaDashaFull
  RxString dashaSelectedType = 'Current Mahadasha'.obs;
  final RxBool isMahaDashaLoading = false.obs;

  //CurrentMahaDashaFull
  final isCurrentMahaDashaFullLoading = false.obs;
  final isCurrentMahaDashaFullSuccess = false.obs;
  KundliCurrentmahaDashafullModel mahadashafullModel =
      KundliCurrentmahaDashafullModel();

  KundliMahadashaFullModel dashaMahadasha = KundliMahadashaFullModel();
  final RxBool mahadashaSuccess = false.obs;

  CurrentDashaAntardasha dashaAntardasha = CurrentDashaAntardasha();
  final RxBool antardashaSuccess = false.obs;

  CurrentDashaParyantardasha dashaParyantardasha = CurrentDashaParyantardasha();
  final RxBool paryantardashaSuccess = false.obs;

  CurrentDashaShookshamadasha dashaShookshamadasha =
      CurrentDashaShookshamadasha();
  final RxBool shookshamadashaSuccess = false.obs;

  CurrentDashaPranadasha dashaPranadasha = CurrentDashaPranadasha();
  final RxBool pranadashaSuccess = false.obs;

  //Ascendants
  final isAscendantsLoading = false.obs;
  final isAscendantsSuccess = false.obs;
  KundliAscendantsModel ascendantsModel = KundliAscendantsModel();

  //Mangal Dosh
  final isMangalDoshLoading = false.obs;
  final isMangalDoshSuccess = false.obs;
  KundliMangalDoshModel mangalDoshModel = KundliMangalDoshModel();

  //Kaalsarp Dosh
  final isKaalsarpDoshLoading = false.obs;
  final isKaalsarpDoshSuccess = false.obs;
  KundliKaalsarpDoshModel kaalsarpDoshModel = KundliKaalsarpDoshModel();

  //Manglik Dosh
  final isManglikDoshLoading = false.obs;
  final isManglikDoshSuccess = false.obs;
  KundliManglikModel manglikModel = KundliManglikModel();

  //Pitra Dosh
  final isPitraDoshLoading = false.obs;
  final isPitraDoshSuccess = false.obs;
  KundliPitraDoshModel pitraDoshModel = KundliPitraDoshModel();

  //KpChart
  final isKpChartLoading = false.obs;
  final isKpChartSuccess = false.obs;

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
  }

  //Charts
  Future<void> getCharts(String type, KundliData data, String style) async {
    isChartLoading(true);
    try {
      // print("request-> ${Constants.getKundliChart}$type?date=${data.dob}&time=${data.tob}&latitude=${data.latitude}&longitude=${data.longitude}&tz=${data.timeZone}&style=$style&lang=$language");
      final response = await _dio.get(
          '${Constants.getKundliChart}$type?date=${data.dob}&time=${data.tob}&latitude=${data.latitude}&longitude=${data.longitude}&tz=${data.timeZone}&style=$style&lang=$language');
      if (response.statusCode == Constants.vedicSuccess) {
        var decodedData = xml.XmlDocument.parse(response.data);
        isChartSuccess(true);
        chartSvg.value = decodedData.toString(); // Update the value of chartSvg
      } else {
        debugPrint('[KundliController] getCharts->OnApiError');
      }
    } catch (e) {
      debugPrint('[KundliController] getCharts->OnException:${e.toString()}');
    } finally {
      isChartLoading(false);
    }
  }

  //Basics
  Future<void> getAvakhada(KundliData data) async {
    isBasicsDetailsLoading(true);
    try {
      final response = await _dio.get(
          '${Constants.getKundliBasicsDetails}date=${data.dob}&time=${data.tob}&latitude=${data.latitude}&longitude=${data.longitude}&tz=${data.timeZone}&lang=$language');

      print(
          '=kavita===${Constants.getKundliBasicsDetails}date=${data.dob}&time=${data.tob}&latitude=${data.latitude}&longitude=${data.longitude}&tz=${data.timeZone}&lang=$language');

      if (response.statusCode == 200) {
        final responseData = response.data;
        basicsDetailsModel = KundliBasicsAvakhadaModel.fromJson(responseData);

        print("==basics====Response: ${responseData.toString()}====");
        if (basicsDetailsModel.status == Constants.vedicSuccess) {
          isBasicsDetailsSuccess(true);
        } else {
          isBasicsDetailsSuccess(false);
        }
      } else {
        isBasicsDetailsLoading(false);
        debugPrint('[KundliController] getAvakhada->OnApiError');
      }
    } catch (e) {
      isBasicsDetailsSuccess(false);
      debugPrint('[KundliController] getAvakhada->OnException:${e.toString()}');
    } finally {
      isBasicsDetailsLoading(false);
    }
  }

  //Panchang
  Future<void> getPanchang(KundliData data) async {
    isPanchangLoading(true);
    try {
      print(
          "Request ${Constants.getPanchang}&date=${data.dob}&tz=${data.timeZone}&latitude=${data.latitude}&longitude=${data.longitude}&time=${data.tob}&lang=$language");
      final response = await _dio.get(
          '${Constants.getPanchang}&date=${data.dob}&tz=${data.timeZone}&latitude=${data.latitude}&longitude=${data.longitude}&time=${data.tob}&lang=$language');
      if (response.statusCode == 200) {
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

  //Planetas
  Future<void> getPlanets(KundliData data) async {
    isPlanetasLoading(true);
    try {
      final response = await _dio.get(
          '${Constants.getKundliplanets}date=${data.dob}&time=${data.tob}&latitude=${data.latitude}&longitude=${data.longitude}&tz=${data.timeZone}&lang=$language');
      if (response.statusCode == 200) {
        planetasModel = KundliPlanetsModel.fromJson(response.data);
        if (planetasModel.status == Constants.vedicSuccess) {
          isPlanetasSuccess(true);
        } else {
          isPlanetasSuccess(false);
        }
      } else {
        debugPrint('[KundliController] getPlanets->OnApiError');
      }
    } catch (e) {
      isPlanetasSuccess(false);
      debugPrint('[KundliController] getPlanets->OnException:${e.toString()}');
    } finally {
      isPlanetasLoading(false);
    }
  }

  //Mahadasha
  Future<void> getMahaDasha(KundliData data) async {
    isDashaLoading(true);
    try {
      final response = await _dio.get(
          '${Constants.getKundliMahadasha}date=${data.dob}&time=${data.tob}&latitude=${data.latitude}&longitude=${data.longitude}&tz=${data.timeZone}&lang=$language');

      if (response.statusCode == 200) {
        mahadashaModel = KundliMahadashaModel.fromJson(response.data);
        if (mahadashaModel.status == Constants.vedicSuccess) {
          isDashaSuccess(true);
        } else {
          isDashaSuccess(false);
        }
      } else {
        debugPrint('[KundliController] getMahaDasha->OnApiError');
      }
    } catch (e) {
      isDashaSuccess(false);
      debugPrint(
          '[KundliController] getMahaDasha->OnException:${e.toString()}');
    } finally {
      isDashaLoading(false);
    }
  }

  //MahadashaFull
  Future<void> getSpecificDasha(KundliData data, String? md, String? ad,
      String? pd, String? sd, String type) async {
    isMahaDashaLoading(true);
    try {
      final response = await _dio.get(
          '${Constants.getKundliSpecificDasha}date=${data.dob}&time=${data.tob}&latitude=${data.latitude}&longitude=${data.longitude}&tz=${data.timeZone}&md=$md&ad=$ad&pd=$pd&sd=$sd&lang=$language');

      if (response.statusCode == 200) {
        if (type == "mahadasha") {
          dashaMahadasha = KundliMahadashaFullModel.fromJson(response.data);
          if (dashaMahadasha.status == 200) {
            mahadashaSuccess(true);
          }
        }
        if (type == "antardasha") {
          dashaAntardasha = CurrentDashaAntardasha.fromJson(response.data);
          if (dashaAntardasha.status == 200) {
            mahadashaSuccess(false);
            antardashaSuccess(true);
          }
        }
        if (type == "paryatnadasha") {
          dashaParyantardasha =
              CurrentDashaParyantardasha.fromJson(response.data);
          if (dashaParyantardasha.status == 200) {
            antardashaSuccess(false);
            paryantardashaSuccess(true);
          }
        }
        if (type == "shookshamadasha") {
          dashaShookshamadasha =
              CurrentDashaShookshamadasha.fromJson(response.data);
          if (dashaShookshamadasha.status == 200) {
            paryantardashaSuccess(false);
            shookshamadashaSuccess(true);
          }
        }
        if (type == "pranadasha") {
          dashaPranadasha = CurrentDashaPranadasha.fromJson(response.data);
          if (dashaPranadasha.status == 200) {
            shookshamadashaSuccess(false);
            pranadashaSuccess(true);
          }
        }
      } else {
        debugPrint('[KundliController] getSpecificDasha->OnApiError');
      }
    } catch (e) {
      debugPrint(
          '[KundliController] getSpecificDasha->OnException:${e.toString()}');
    } finally {
      isMahaDashaLoading(false);
    }
  }

  //CurrentMahaDashaFull
  Future<void> getCurrentMahaDashaFull(KundliData data) async {
    isCurrentMahaDashaFullLoading(true);
    try {
      final response = await _dio.get(
          '${Constants.getKundliMahaDashaFull}date=${data.dob}&time=${data.tob}&latitude=${data.latitude}&longitude=${data.longitude}&tz=${data.timeZone}&lang=$language');

      print("response => $response");

      if (response.statusCode == 200) {
        mahadashafullModel =
            KundliCurrentmahaDashafullModel.fromJson(response.data);
        if (mahadashafullModel.status == Constants.vedicSuccess) {
          isCurrentMahaDashaFullSuccess(true);
        } else {
          isCurrentMahaDashaFullSuccess(false);
        }
      } else {
        if (kDebugMode) {
          print('OnApiError');
        }
      }
    } catch (e) {
      isCurrentMahaDashaFullSuccess(false);
      if (kDebugMode) {
        print('OnException==> ${e.toString()}');
      }
    } finally {
      isCurrentMahaDashaFullLoading(false);
    }
  }

  //Ascendants
  Future<void> getAscendants(KundliData data) async {
    isAscendantsLoading(true);
    try {
      final response = await _dio.get(
          '${Constants.getKundliAscendant}date=${data.dob}&time=${data.tob}&latitude=${data.latitude}&longitude=${data.longitude}&tz=${data.timeZone}&lang=$language');

      if (response.statusCode == 200) {
        ascendantsModel = KundliAscendantsModel.fromJson(response.data);
        if (ascendantsModel.status == Constants.vedicSuccess) {
          isAscendantsSuccess(true);
        } else {
          isAscendantsSuccess(false);
        }
      } else {
        debugPrint('[HoroscopeController] getAscendants->OnApiError');
      }
    } catch (e) {
      isAscendantsSuccess(false);
      if (kDebugMode) {
        print('OnException==> ${e.toString()}');
      }
    } finally {
      isAscendantsLoading(false);
    }
  }

  Future<void> getMangalDosh(KundliData data) async {
    isMangalDoshLoading(true);
    try {
      final response = await _dio.get(
          '${Constants.getKundliMangalDosh}date=${data.dob}&time=${data.tob}&latitude=${data.latitude}&longitude=${data.longitude}&tz=${data.timeZone}&lang=$language');
      if (response.statusCode == 200) {
        mangalDoshModel = KundliMangalDoshModel.fromJson(response.data);
        if (mangalDoshModel.status == Constants.vedicSuccess) {
          isMangalDoshSuccess(true);
        } else {
          isMangalDoshSuccess(false);
        }
      } else {
        isMangalDoshSuccess(false);
        debugPrint('[KundliController] getMangalDosh->OnApiError');
      }
    } catch (e) {
      isMangalDoshSuccess(false);
      debugPrint(
          '[KundliController] getMangalDosh->OnException:${e.toString()}');
    } finally {
      isMangalDoshLoading(false);
    }
  }

  // Kaalsarp Dosh
  Future<void> getKaalsarpDosh(KundliData data) async {
    isKaalsarpDoshLoading(true);
    try {
      final response = await _dio.get(
          '${Constants.getKundliKaalsarpDosh}date=${data.dob}&time=${data.tob}&latitude=${data.latitude}&longitude=${data.longitude}&tz=${data.timeZone}&lang=$language');

      if (response.statusCode == 200) {
        kaalsarpDoshModel = KundliKaalsarpDoshModel.fromJson(response.data);
        if (kaalsarpDoshModel.status == Constants.vedicSuccess) {
          isKaalsarpDoshSuccess(true);
        } else {
          isKaalsarpDoshSuccess(false);
        }
      } else {
        isKaalsarpDoshSuccess(false);
        debugPrint('[KundliController] getKaalsarpDosh->OnApiError');
      }
    } catch (e) {
      isKaalsarpDoshSuccess(false);
      debugPrint(
          '[KundliController] getKaalsarpDosh->OnException:${e.toString()}');
    } finally {
      isKaalsarpDoshLoading(false);
    }
  }

  // Manglok Dosh
  Future<void> getManglikDosh(KundliData data) async {
    isManglikDoshLoading(true);
    try {
      final response = await _dio.get(
          '${Constants.getKundliManglikDosh}date=${data.dob}&time=${data.tob}&latitude=${data.latitude}&longitude=${data.longitude}&tz=${data.timeZone}&lang=$language');
      if (response.statusCode == 200) {
        manglikModel = KundliManglikModel.fromJson(response.data);
        if (manglikModel.status == Constants.vedicSuccess) {
          isManglikDoshSuccess(true);
        } else {
          isManglikDoshSuccess(false);
        }
      } else {
        isManglikDoshSuccess(false);
        debugPrint('[KundliController] getManglikDosh->OnApiError');
      }
    } catch (e) {
      isManglikDoshSuccess(false);
      debugPrint(
          '[KundliController] getManglikDosh->OnException:${e.toString()}');
    } finally {
      isManglikDoshLoading(false);
    }
  }

  // Pitra Dosh
  Future<void> getPitraDosh(KundliData data) async {
    isPitraDoshLoading(true);
    try {
      final response = await _dio.get(
          '${Constants.getKundliPitraDosh}date=${data.dob}&time=${data.tob}&latitude=${data.latitude}&longitude=${data.longitude}&tz=${data.timeZone}&lang=$language');
      if (response.statusCode == 200) {
        pitraDoshModel = KundliPitraDoshModel.fromJson(response.data);
        if (pitraDoshModel.status == Constants.vedicSuccess) {
          isPitraDoshSuccess(true);
        } else {
          isPitraDoshSuccess(false);
        }
      } else {
        isPitraDoshSuccess(false);
        debugPrint('[KundliController] getPitraDosh->OnApiError');
      }
    } catch (e) {
      isPitraDoshSuccess(false);
      debugPrint(
          '[KundliController] getPitraDosh->OnException:${e.toString()}');
    } finally {
      isPitraDoshLoading(false);
    }
  }

  //KpCharts
  Future<void> getKPCharts(KundliData data, String style) async {
    isKpChartLoading(true);
    try {
      final response = await _dio.get(
          '${Constants.getKundliChart}bhav_chalit_chart?date=${data.dob}&time=${data.tob}&latitude=${data.latitude}&longitude=${data.longitude}&tz=${data.timeZone}&style=$style&lang=$language');

      if (response.statusCode == Constants.vedicSuccess) {
        var decodedData = xml.XmlDocument.parse(response.data);
        isKpChartSuccess(true);
        chartSvg.value = decodedData.toString(); // Update the value of chartSvg
      } else {
        debugPrint('[KundliController] getKPCharts->OnApiError');
      }
    } catch (e) {
      debugPrint('[KundliController] getKPCharts->OnException:${e.toString()}');
    } finally {
      isKpChartLoading(false);
    }
  }
}
