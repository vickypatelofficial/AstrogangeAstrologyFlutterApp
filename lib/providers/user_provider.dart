import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/services/base_client.dart';

class UserProvider extends ChangeNotifier {
  final BaseClient _baseClient = BaseClient();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<dynamic> loginSignup(
    bool isSecure,
    String baseUrl,
    String api3,
    dynamic payloadObj,
    File? file,
    String? fileKey,
  ) async {
    try {
      var response = await _baseClient.postWithSingleFiles(
          isSecure, baseUrl, api3, payloadObj, file, fileKey);
      return response;
    // ignore: empty_catches
    } catch (error) {}
  }

  Future<dynamic> postTwoFiles(
    bool isSecure,
    String baseUrl,
    String api3,
    dynamic payloadObj,
    File? file,
    String? fileKey,
    File? file2,
    String? fileKey2,
  ) async {
    try {
      var response = await _baseClient.postWithTwoFiles(
          isSecure, baseUrl, api3, payloadObj, file, fileKey, file2, fileKey2);
      return response;
    } catch (error) {}
  }
}
