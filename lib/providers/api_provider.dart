import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

import 'package:provider/provider.dart';

import 'package:sjdvs/models/astrologers_response.dart';

import 'package:sjdvs/models/astrology_category_res.dart';
import 'package:sjdvs/models/astrology_response.dart';
import 'package:sjdvs/models/bhakti_sangrah_detail_modal.dart';
import 'package:sjdvs/models/bhakti_sangrah_res.dart';
import 'package:sjdvs/models/bussness_setting_res.dart';

import 'package:sjdvs/models/detail_modal.dart';
import 'package:sjdvs/models/festival_callender_modal.dart';
import 'package:sjdvs/models/gallary_categories_res.dart';
import 'package:sjdvs/models/gallary_response.dart';
import 'package:sjdvs/models/home_data_response.dart';
import 'package:sjdvs/models/pages_list_modal.dart';

import 'package:sjdvs/models/puja_booking_response.dart';
import 'package:sjdvs/models/puja_samgri_category_detail.dart';
import 'package:sjdvs/models/puja_samgri_categry_res.dart';
import 'package:sjdvs/models/puja_samgri_search_res.dart';
import 'package:sjdvs/models/pujas_modal.dart';
import 'package:sjdvs/models/search_puja_booking_response.dart';
import 'package:sjdvs/models/sub_bhaki_sangrah_modal.dart';
import 'package:sjdvs/services/base_client.dart';

import 'package:sjdvs/utils/constents.dart';

class ApiProvider extends ChangeNotifier {
  final BaseClient _baseClient = BaseClient();
  final box = Constants.box;
  bool _isLoading = false;

  bool get isLoading => _isLoading;
  bool _isLoading2 = false;

  bool get isHomeLoading => _isHomeLoading;
  bool _isHomeLoading = false;

  bool get isHomeLoading2 => _isHomeLoading;

  bool get isHomeLoading3 => _isHomeLoading;

  bool get isLoading2 => _isLoading2;

  late SearchPujaResponse _searchResultModal;
  SearchPujaResponse get searchResultModal => _searchResultModal;

  late PujaSamagriSearchResponse _pujaSamagriSearchResponse;
  PujaSamagriSearchResponse get pujaSamagriSearchResponse =>
      _pujaSamagriSearchResponse;

  late PagesListModal _pagesListModal;
  PagesListModal get pagesListModal => _pagesListModal;
  late PagesListModal _pagesListModal3;
  PagesListModal get pagesListModal3 => _pagesListModal3;

  late PagesListModal _pagesListModal4;
  PagesListModal get pagesListModal4 => _pagesListModal4;

  late DetailDataResponse _detailDataResponse;
  DetailDataResponse get detailDataResponse => _detailDataResponse;
  late BhaktiSangrahDetailModal _bhaktiSangrahDetailModal;
  BhaktiSangrahDetailModal get bhaktiSangrahDetailModal =>
      _bhaktiSangrahDetailModal;

  late HomeDataResponse _homeDataResponse;
  HomeDataResponse get homeDataResponse => _homeDataResponse;

  late PujaBookingResponse _pujaCategoryResponse;
  PujaBookingResponse get pujaCategoryResponse => _pujaCategoryResponse;

  late PujasResponse _pujaResponse;
  PujasResponse get pujaResponse => _pujaResponse;

  late FestivalCallenderModal _festivalCallenderModal;
  FestivalCallenderModal get festivalCallenderModal => _festivalCallenderModal;

  String _popupImage = "";
  String get popupImage => _popupImage;

  String _popupLink = "";
  String get popupLink => _popupLink;
  String _popupType = "";
  String get popupType => _popupType;

  int _showPopupImage = 0;
  int get showPopupImage => _showPopupImage;

  // Add other response variables here
  // For example:
  late PujaSamagriCategoryResponse _productCategoryResponse;
  PujaSamagriCategoryResponse get productCategoryResponse =>
      _productCategoryResponse;

  late PujaSamagriCategoryDetailResponse _productResponse;
  PujaSamagriCategoryDetailResponse get productResponse => _productResponse;

  late BaktiSangrahResponse _bhaktiSangrahCategoryResponse;
  BaktiSangrahResponse get bhaktiSangrahCategoryResponse =>
      _bhaktiSangrahCategoryResponse;

  late PujaSamagriCategoryDetailResponse _bhaktiSangrahResponse;
  PujaSamagriCategoryDetailResponse get bhaktiSangrahResponse =>
      _bhaktiSangrahResponse;

  late AstrologyListResponse _astrologyListResponse;
  AstrologyListResponse get astrologyListResponse => _astrologyListResponse;

  late AstrologyCategoryResponse _astrologyCategoryResponse;
  AstrologyCategoryResponse get astrologyCategoryResponse =>
      _astrologyCategoryResponse;

  late AstrologersListRes _astrologersListRes;
  AstrologersListRes get astrologersListRes => _astrologersListRes;

  late GallaryResponse _gallaryResponse;
  GallaryResponse get gallaryResponse => _gallaryResponse;

  late GallaryCategoryResponse _gallaryCategoryResponse;
  GallaryCategoryResponse get gallaryCategoryResponse =>
      _gallaryCategoryResponse;

  late SubBhaktiSangrahModal _subBhaktiSangrahModal;
  SubBhaktiSangrahModal get subBhaktiSangrahModal => _subBhaktiSangrahModal;
  late BussinessSettingResponse _businessSettingsResponse;
  BussinessSettingResponse get businessSettingsResponse =>
      _businessSettingsResponse;

  ApiProvider() {
    _pagesListModal4 = PagesListModal();
    _festivalCallenderModal = FestivalCallenderModal();
    _gallaryCategoryResponse = GallaryCategoryResponse();
    _bhaktiSangrahDetailModal = BhaktiSangrahDetailModal();
    _subBhaktiSangrahModal = SubBhaktiSangrahModal();

    _pagesListModal = PagesListModal();
    _pagesListModal3 = PagesListModal();
    _astrologersListRes = AstrologersListRes();
    _gallaryResponse = GallaryResponse();
    _detailDataResponse = DetailDataResponse();
    _homeDataResponse = HomeDataResponse();

    _pujaSamagriSearchResponse = PujaSamagriSearchResponse();

    _pujaCategoryResponse = PujaBookingResponse();
    _pujaResponse = PujasResponse();
    _productCategoryResponse = PujaSamagriCategoryResponse();
    _productResponse = PujaSamagriCategoryDetailResponse();
    _bhaktiSangrahCategoryResponse = BaktiSangrahResponse();
    _bhaktiSangrahResponse = PujaSamagriCategoryDetailResponse();
    _astrologyListResponse = AstrologyListResponse();
    _astrologyCategoryResponse = AstrologyCategoryResponse();

    _businessSettingsResponse = BussinessSettingResponse();
    _searchResultModal = SearchPujaResponse();
  }

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  set isLoading2(bool value) {
    _isLoading2 = value;
    notifyListeners();
  }

  set isHomeLoading(bool value) {
    _isHomeLoading = value;
    notifyListeners();
  }

  set isHomeLoading3(bool value) {
    notifyListeners();
  }

  set isHomeLoading2(bool value) {
    notifyListeners();
  }

  Future<void> fetchPages(String api) async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
        false,
        Constants.baseUrl,
        api,
      );

      if (response != null) {
        var jsonData = jsonDecode(response);

        print("==jsonData=$jsonData===");

        if (jsonData['success']) {
          _pagesListModal = pagesListModalFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

  Future<void> fetchViewDetailPages(String api) async {
    try {
      isLoading = true;
      searchResultModal.data = null;

      final response = await _baseClient.get(
        false,
        Constants.baseUrl,
        api,
      );

      if (response != null) {
        var jsonData = jsonDecode(response);

        if (jsonData['success']) {
          _pagesListModal4 = pagesListModalFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

  Future<void> searchPages(String api, String query) async {
    try {
      if (query.isEmpty) {
        _searchResultModal = SearchPujaResponse();
        notifyListeners();
        return;
      }

      isLoading = true;
      final response = await _baseClient.get(
        false,
        Constants.baseUrl,
        '$api?search=$query',
      );

      if (response != null) {
        var jsonData = jsonDecode(response);

        if (jsonData['success']) {
          _searchResultModal = searchPujaResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

  Future<void> searchPujaSamgri(String api, String query) async {
    try {
      if (query.isEmpty) {
        _pujaSamagriSearchResponse = PujaSamagriSearchResponse();
        notifyListeners();
        return;
      }

      isLoading = true;
      final response = await _baseClient.get(
        false,
        Constants.baseUrl,
        '$api?search=$query',
      );

      if (response != null) {
        var jsonData = jsonDecode(response);

        if (jsonData['success']) {
          _pujaSamagriSearchResponse =
              pujaSamagriSearchResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

  Future<void> fetchPagesHome(String api) async {
    try {
      isHomeLoading = true;
      final response = await _baseClient.get(
        false,
        Constants.baseUrl,
        api,
      );

      if (response != null) {
        var jsonData = jsonDecode(response);

        if (jsonData['success']) {
          _pagesListModal3 = pagesListModalFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isHomeLoading = false;
    }
    notifyListeners();
  }

  Future<void> fetchPagesHome2(String api) async {
    try {
      isHomeLoading2 = true;
      final response = await _baseClient.get(
        false,
        Constants.baseUrl,
        api,
      );

      if (response != null) {
        var jsonData = jsonDecode(response);

        if (jsonData['success']) {
          _pagesListModal3 = pagesListModalFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isHomeLoading2 = false;
    }
    notifyListeners();
  }

  Future<void> fetchPages2(String api) async {
    try {
      isLoading = true;

      final response = await _baseClient.get(
        false,
        Constants.baseUrl,
        api,
      );

      if (response != null) {
        var jsonData = jsonDecode(response);

        if (jsonData['success']) {
          _subBhaktiSangrahModal = subBhaktiSangrahModalFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

// 1
  Future<HomeDataResponse?> fetchHomeData() async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
        false,
        Constants.baseUrl,
        Constants.home,
      );

      if (response != null) {
        var jsonData = jsonDecode(response);
        if (jsonData['success']) {
          _homeDataResponse = homeDataResponseFromJson(response);
          return _homeDataResponse;
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

  Future<void> fetchGallaryCategories() async {
    try {
      isHomeLoading3 = true;
      final response = await _baseClient.get(
        false,
        Constants.baseUrl,
        Constants.gallaryCategories,
      );
      if (response != null) {
        var jsonData = jsonDecode(response);
        if (jsonData['success']) {
          _gallaryCategoryResponse = gallaryCategoryResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isHomeLoading3 = false;
    }
    notifyListeners();
  }

// 6
  Future<void> fetchPujaCategories() async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
        false,
        Constants.baseUrl,
        Constants.pujaCategories,
      );
      if (response != null) {
        var jsonData = jsonDecode(response);
        if (jsonData['success']) {
          _pujaCategoryResponse = pujaBookingResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

// 7
  Future<void> fetchPujas() async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
        false,
        Constants.baseUrl,
        Constants.pujas,
      );
      if (response != null) {
        var jsonData = jsonDecode(response);
        if (jsonData['success']) {
          _pujaResponse = pujasResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

// 8

// 9
  Future<void> fetchProductCategoryData() async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
          true, Constants.baseUrl, Constants.productCategories);
      if (response != null) {
        var jsonData = jsonDecode(response);
        if (jsonData['success']) {
          _productCategoryResponse =
              pujaSamagriCategoryResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

// 10
  Future<void> fetchProductData() async {
    try {
      isLoading = true;
      final response =
          await _baseClient.get(true, Constants.baseUrl, Constants.products);
      if (response != null) {
        var jsonData = jsonDecode(response);
        if (jsonData['success']) {
          _productResponse =
              pujaSamagriCategoryDetailResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

// 11
  Future<void> fetchBhaktiSangrahCategoryData() async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
          true, Constants.baseUrl, Constants.bhaktiSangrahCategories);
      if (response != null) {
        var jsonData = jsonDecode(response);
        if (jsonData['success']) {
          _bhaktiSangrahCategoryResponse =
              baktiSangrahResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

// 12
  Future<void> fetchBhaktiSangrahData() async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
          true, Constants.baseUrl, Constants.bhaktiSangrah);
      if (response != null) {
        var jsonData = jsonDecode(response);
        if (jsonData['success']) {
          _bhaktiSangrahResponse =
              pujaSamagriCategoryDetailResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

// 13
  Future<void> fetchAstrologyListData() async {
    try {
      isLoading = true;
      final response =
          await _baseClient.get(true, Constants.baseUrl, Constants.astrologers);
      if (response != null) {
        var jsonData = jsonDecode(response);
        if (jsonData['success']) {
          _astrologyListResponse = astrologyListResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

// 14
  Future<void> fetchAstrologyCategoryData() async {
    try {
      isLoading = true;
      final response =
          await _baseClient.get(true, Constants.baseUrl, Constants.astrologers);
      if (response != null) {
        var jsonData = jsonDecode(response);
        if (jsonData['success']) {
          _astrologyCategoryResponse =
              astrologyCategoryResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }
// 15

  Future<void> fetchBusinessSettingsData() async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
          true, Constants.baseUrl, Constants.businessSettings);
      if (response != null) {
        var jsonData = jsonDecode(response);
        if (jsonData['success']) {
          _businessSettingsResponse =
              bussinessSettingResponseFromJson(response);

          Constants.box
              .write("chatTimer", _businessSettingsResponse.data!.chatTimer);
          Constants.box
              .write("callTimer", _businessSettingsResponse.data!.callTimer);
          Constants.box.write(
              "videoCallTimer", _businessSettingsResponse.data!.videoCallTimer);
          Constants.box.write("kundliUrl",
              _businessSettingsResponse.data!.jyotishamAstroApiKey);

          var callTime = _businessSettingsResponse.data!.callTimer! * 60;

          Constants.box.write("callTime", callTime);

          var chatTime = _businessSettingsResponse.data!.chatTimer! * 60;

          Constants.box.write("chatTime", chatTime);
          _showPopupImage = _businessSettingsResponse.data!.popupStatus!;

          _popupImage = _businessSettingsResponse.data!.popupImage!;
          _popupLink = _businessSettingsResponse.data!.popupLink!;
          _popupType = _businessSettingsResponse.data!.popupType!;

          print("==_popupType=$_popupType===");
                    print("==_popupLink=$_popupLink===");

        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

// 16

Future<void> fetchDetail(String api) async {
  try {
    isLoading = true;
    _detailDataResponse = DetailDataResponse(); // Reset old data
    notifyListeners();

    final response = await _baseClient.get(false, Constants.baseUrl, api);
    print("API Called: ${Constants.baseUrl}$api");
    print("Response: $response");

    if (response != null) {
      var jsonData = jsonDecode(response);
      if (jsonData['success'] == true) {
        _detailDataResponse = detailDataResponseFromJson(response);
      } else {
        print("API returned success=false");
      }
    } else {
      print("API response is null");
    }
  } catch (error) {
    print("Error fetching detail: $error");
  } finally {
    isLoading = false;
    notifyListeners();
  }
}


  Future<void> fetchDetail2(String api) async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
        false,
        Constants.baseUrl,
        api,
      );

      if (response != null) {
        var jsonData = jsonDecode(response);
        if (jsonData['success']) {
          _bhaktiSangrahDetailModal =
              bhaktiSangrahDetailModalFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

  Future<void> fetchGallary(type, id) async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
        false,
        Constants.baseUrl,
        Constants.gallery + "?type=$type" + "&category_id=$id",
      );

      if (response != null) {
        var jsonData = jsonDecode(response);

        if (jsonData['success']) {
          _gallaryResponse = gallaryResponseFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

  Future<void> fetchFestivalCallender() async {
    try {
      isLoading = true;
      final response = await _baseClient.get(
        false,
        Constants.baseUrl,
        Constants.festivalCalendar,
      );

      if (response != null) {
        var jsonData = jsonDecode(response);

        if (jsonData['success']) {
          _festivalCallenderModal = festivalCallenderModalFromJson(response);
        }
      }
    } catch (error) {
      // Handle errors
    } finally {
      isLoading = false;
    }
    notifyListeners();
  }

  static ApiProvider of(BuildContext context, {bool listen = true}) =>
      Provider.of<ApiProvider>(context, listen: listen);
}
