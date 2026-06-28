import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:dio/dio.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';

class SearchPlaceController extends GetxController {
  final TextEditingController textEditingController = TextEditingController();
  final String sessionToken = "111111";
  final Dio dio = Dio();
  final String apiKey;

  SearchPlaceController(this.apiKey);

  RxList<dynamic> placeList = [].obs;
  Timer? _debounce;

  final isLoading = false.obs;
  final isSuccess = false.obs;

  void getSuggestions(String input) async {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    isSuccess(false);
    isLoading(true);
    _debounce = Timer(const Duration(seconds: 3), () async {
      try{
        String baseURL = 'https://maps.googleapis.com/maps/api/place/autocomplete/json';
        String request = '$baseURL?input=$input&key=$apiKey&sessiontoken=$sessionToken';
        var response = await dio.get(request);
        if (response.statusCode == 200) {
          placeList.assignAll(response.data['predictions']);
          isSuccess(true);
        } else {
          isSuccess(false);
          debugPrint("OnException");
        }
      }catch(e){
        isSuccess(false);
        debugPrint('OnException==> ${e.toString()}');
      }finally{
        isLoading(false);
      }
    });

  }

  void selectPlace(dynamic place) async {
    List<Location> location = await locationFromAddress(place['description']);
    if (location.isNotEmpty) {
      List<Placemark> placemarks = await placemarkFromCoordinates(
          location.last.latitude, location.last.longitude);
      Get.back(result: {
        'name': place['description'],
        'latitude': location.last.latitude.toString(),
        'longitude': location.last.longitude.toString(),
        'city': placemarks.first.locality.toString(),
        'state': placemarks.first.administrativeArea.toString(),
        'country': placemarks.first.country.toString(),
      });
    }
  }

  @override
  void onClose() {
    textEditingController.dispose();
    super.onClose();
  }
}