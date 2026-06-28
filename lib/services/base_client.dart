import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:http/http.dart' as http;

import 'package:sjdvs/models/error_modal.dart';
import 'package:sjdvs/models/update_wallet_res.dart';

import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/constents.dart';

import 'app_exceptions.dart';

class BaseClient {
  static const int timeOutDuration = 20;

  Future<dynamic> get(bool isSecure, String baseUrl, String api) async {
    String langParam =
        "lang=${Constants.box.read("selectedLanguage") == "hi" ? "56" : "33"}&format=json";

// Construct the URI with the lang parameter
    var uri = Uri.parse('$baseUrl$api');

// Check if existing query parameters are present
    String query = uri.query.isEmpty ? '?' : '&';

// Append the lang parameter to the URI
    uri = Uri.parse('$uri$query$langParam');

    print("=====uri=======$uri===");

     print("=====uri======= ${Constants.box.read("access_token")}===");

    try {
      var response = isSecure
          ? await http.get(
              uri,
              headers: <String, String>{
                'Content-Type': 'application/json; charset=UTF-8',
                'Authorization': 'Bearer ${Constants.box.read("access_token")}'
              },
            ).timeout(const Duration(seconds: timeOutDuration))
          : await http.get(
              uri,
              headers: <String, String>{
                'Content-Type': 'application/json; charset=UTF-8',
              },
            ).timeout(const Duration(seconds: timeOutDuration));

      return _processResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection', uri.toString());
    } on TimeoutException {
      throw ApiNotRespondingException(
          'API not responded in time', uri.toString());
    }
  }

  //POST
  Future<dynamic> post(
      bool isSecure, String baseUrl, String api, dynamic payloadObj) async {
    var uri = Uri.parse(baseUrl + api);
    var payload = json.encode(payloadObj);

    try {
      final response = isSecure
          ? await http
              .post(uri,
                  headers: <String, String>{
                    'Content-Type': 'application/json; charset=UTF-8',
                    'Authorization':
                        'Bearer ${Constants.box.read("access_token")}'
                  },
                  body: payload)
              .timeout(const Duration(seconds: timeOutDuration))
          : await http
              .post(uri,
                  headers: <String, String>{
                    'Content-Type': 'application/json; charset=UTF-8',
                  },
                  body: payload)
              .timeout(const Duration(seconds: timeOutDuration));

      return _processResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection', uri.toString());
    } on TimeoutException {
      throw ApiNotRespondingException(
          'API not responded in time', uri.toString());
    }
  }

  dynamic _processResponse(http.Response response) {


    switch (response.statusCode) {
      case 200:
        var responseJson = utf8.decode(response.bodyBytes);

        return responseJson;

      case 201:
        var responseJson = utf8.decode(response.bodyBytes);
        var data = jsonDecode(response.body);
        Fluttertoast.showToast(
          msg: data['message'],
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 2,
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );

        return responseJson;

      case 400:
        ErrorModel errorModel =
            errorModelFromJson(utf8.decode(response.bodyBytes));
        Fluttertoast.showToast(
          msg: errorModel.message!,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 2,
          backgroundColor: AppColors.deepOrange,
          textColor: Colors.white,
        );
        return utf8.decode(response.bodyBytes);
      case 401:
        ErrorModel errorModel =
            errorModelFromJson(utf8.decode(response.bodyBytes));
        Fluttertoast.showToast(
          msg: errorModel.message!,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 2,
          backgroundColor: AppColors.deepOrange,
          textColor: Colors.white,
        );
        return utf8.decode(response.bodyBytes);
      case 403:
        ErrorModel errorModel =
            errorModelFromJson(utf8.decode(response.bodyBytes));

        Fluttertoast.showToast(
          msg: errorModel.message!,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 2,
          backgroundColor: AppColors.deepOrange,
          textColor: Colors.white,
        );
        return utf8.decode(response.bodyBytes);
      case 404:
        var responseJson = utf8.decode(response.bodyBytes);
        var data = jsonDecode(response.body);
        data['message'] == null
            ? SizedBox()
            : data['message'] == "Seller Orders Not Found."
                ? SizedBox()
                : Fluttertoast.showToast(
                    msg: data['message'] == null ? "" : data['message'],
                    toastLength: Toast.LENGTH_SHORT,
                    gravity: ToastGravity.SNACKBAR,
                    timeInSecForIosWeb: 2,
                    backgroundColor: AppColors.deepOrange,
                    textColor: Colors.white,
                  );
        return responseJson;
      case 422:
        ErrorModel errorModel =
            errorModelFromJson(utf8.decode(response.bodyBytes));
        Fluttertoast.showToast(
          msg: errorModel.message!,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 2,
          backgroundColor: AppColors.deepOrange,
          textColor: Colors.white,
        );
        return utf8.decode(response.bodyBytes);
      case 500:
        ErrorModel errorModel =
            errorModelFromJson(utf8.decode(response.bodyBytes));
        Fluttertoast.showToast(
          msg: errorModel.message!,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 2,
          backgroundColor: AppColors.deepOrange,
          textColor: Colors.white,
        );
        return utf8.decode(response.bodyBytes);
      default:
        throw FetchDataException(
            'Error occured with code : ${response.statusCode}',
            response.request!.url.toString());
    }
  }

  // POST with JSON payload and file uploads
  Future<dynamic> postWithFiles(
    bool isSecure,
    String baseUrl,
    String api,
    dynamic payloadObj,
    List<File>? files,
    String? fileKey,
  ) async {
    var uri = Uri.parse(baseUrl + api);

    Map<String, String> data = Map<String, String>.from(payloadObj);

    try {
      var request = http.MultipartRequest('POST', uri);

      // Add headers
      if (isSecure) {
        request.headers['Content-Type'] = 'application/json; charset=UTF-8';
        request.headers['Authorization'] =
            'Bearer ${Constants.box.read("access_token")}';
      } else {
        request.headers['Content-Type'] = 'application/json; charset=UTF-8';
      }

      request.fields.addAll(data);

      if (files != null) {
        for (int i = 0; i < files.length; i++) {
          request.files.add(await http.MultipartFile.fromPath(
              "upload_photos[]", "${files[i].path}"));
        }
      }

      var response = await request
          .send()
          .timeout(const Duration(seconds: timeOutDuration));

      var data2 = await http.Response.fromStream(response);

      // Handle the response
      if (response.statusCode == 200) {
        return _processResponse(data2);
      } else {}
    } on SocketException {
      throw FetchDataException('No Internet connection', uri.toString());
    } on TimeoutException {
      throw ApiNotRespondingException(
          'API not responded in time', uri.toString());
    }
  }

  // POST with JSON payload and file uploads
  Future<dynamic> postWithSingleFiles(
    bool isSecure,
    String baseUrl,
    String api,
    dynamic payloadObj,
    File? file,
    String? fileKey,
  ) async {
    var uri = Uri.parse(baseUrl + api);

    Map<String, String> data = Map<String, String>.from(payloadObj);

    print("==jjs========${jsonEncode(data)}===");

    try {
      var request = http.MultipartRequest('POST', uri);

      // Add headers
      if (isSecure) {
        request.headers['Content-Type'] = 'application/json; charset=UTF-8';
        request.headers['Authorization'] =
            'Bearer ${Constants.box.read("access_token")}';
      } else {
        request.headers['Content-Type'] = 'application/json; charset=UTF-8';
      }

      // Add JSON payload
      request.fields.addAll(data);

      // Add files
      if (file != null) {
        request.files.add(
            await http.MultipartFile.fromPath("$fileKey", "${file!.path}"));
      }

      var response = await request
          .send()
          .timeout(const Duration(seconds: timeOutDuration));

      var data2 = await http.Response.fromStream(response);

      print("===data2=====$data2==");
      print(response.statusCode);

      if (response.statusCode == 200) {
        return _processResponse2(data2);
      } else if (response.statusCode == 400) {
        Fluttertoast.showToast(
          msg:
              "${jsonDecode(data2.body)['status'] == true ? "" : jsonDecode(data2.body)['errors'][0]}",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 2,
          backgroundColor: AppColors.deepOrange,
          textColor: Colors.white,
        );
      } else {
        var data = jsonDecode(data2.body);

        data['message'] == null
            ? jsonDecode(data2.body)['errors'][0] == null
                ? SizedBox()
                : Fluttertoast.showToast(
                    msg:
                        "${jsonDecode(data2.body)['errors'][0] == null ? "" : jsonDecode(data2.body)['errors'][0]}",
                    toastLength: Toast.LENGTH_SHORT,
                    gravity: ToastGravity.SNACKBAR,
                    timeInSecForIosWeb: 2,
                    backgroundColor: AppColors.deepOrange,
                    textColor: Colors.white,
                  )
            : Fluttertoast.showToast(
                msg: data['message'] == null ? "" : data['message'],
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.SNACKBAR,
                timeInSecForIosWeb: 2,
                backgroundColor: AppColors.deepOrange,
                textColor: Colors.white,
              );
      }
    } catch (e) {}
  }

  // POST with JSON payload and file uploads
  Future<dynamic> postWithTwoFiles(
    bool isSecure,
    String baseUrl,
    String api,
    dynamic payloadObj,
    File? file1,
    String? fileKey1,
    File? file2,
    String? fileKey2,
  ) async {
    var uri = Uri.parse(baseUrl + api);

    Map<String, String> data = Map<String, String>.from(payloadObj);

    try {
      var request = http.MultipartRequest('POST', uri);

      // Add headers
      if (isSecure) {
        request.headers['Content-Type'] = 'application/json; charset=UTF-8';
        request.headers['Authorization'] =
            'Bearer ${Constants.box.read("access_token")}';
      } else {
        request.headers['Content-Type'] = 'application/json; charset=UTF-8';
      }

      // Add JSON payload
      request.fields.addAll(data);

      // Add files
      if (file1 != null) {
        request.files.add(
            await http.MultipartFile.fromPath("$fileKey1", "${file1!.path}"));
      }
      if (file2 != null) {
        request.files.add(
            await http.MultipartFile.fromPath("$fileKey2", "${file2!.path}"));
      }

      var response = await request
          .send()
          .timeout(const Duration(seconds: timeOutDuration));

      var data2 = await http.Response.fromStream(response);

      if (response.statusCode == 200) {
        return _processResponse2(data2);
      } else if (response.statusCode == 400) {
        final errors = jsonDecode(data2.body)['errors'];

        String firstErrorMessage = "";

        if (errors != null &&
            errors is Map<String, dynamic> &&
            errors.isNotEmpty) {
          // Get the first key in the errors map
          String firstKey = errors.keys.first;

          // Access the first error message under the first key
          if (errors[firstKey] is List && errors[firstKey].isNotEmpty) {
            firstErrorMessage = errors[firstKey][0];
          }
        }

        Fluttertoast.showToast(
          msg:
              "${jsonDecode(data2.body)['status'] == true ? "" : firstErrorMessage}",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 2,
          backgroundColor: AppColors.deepOrange,
          textColor: Colors.white,
        );
      } else {
        var data = jsonDecode(data2.body);

        data['message'] == null
            ? jsonDecode(data2.body)['errors'][0] == null
                ? SizedBox()
                : Fluttertoast.showToast(
                    msg:
                        "${jsonDecode(data2.body)['errors'][0] == null ? "" : jsonDecode(data2.body)['errors'][0]}",
                    toastLength: Toast.LENGTH_SHORT,
                    gravity: ToastGravity.SNACKBAR,
                    timeInSecForIosWeb: 2,
                    backgroundColor: AppColors.deepOrange,
                    textColor: Colors.white,
                  )
            : Fluttertoast.showToast(
                msg: data['message'] == null ? "" : data['message'],
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.SNACKBAR,
                timeInSecForIosWeb: 2,
                backgroundColor: AppColors.deepOrange,
                textColor: Colors.white,
              );
      }
    } catch (e) {}
  }

  dynamic _processResponse2(http.Response response) {
    switch (response.statusCode) {
      case 200:
        var responseJson = utf8.decode(response.bodyBytes);
        var data = jsonDecode(responseJson);
        if (data['success']) {
        } else {
          Fluttertoast.showToast(
            msg: "${data['message']}",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.SNACKBAR,
            timeInSecForIosWeb: 2,
            backgroundColor: AppColors.deepOrange,
            textColor: Colors.white,
          );
        }

        return responseJson;

      case 201:
        var responseJson = utf8.decode(response.bodyBytes);
        var data = jsonDecode(response.body);
        Fluttertoast.showToast(
          msg: data['message'],
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 2,
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );

        return responseJson;

      case 400:
        ErrorModel errorModel =
            errorModelFromJson(utf8.decode(response.bodyBytes));
        Fluttertoast.showToast(
          msg: errorModel.message!,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 2,
          backgroundColor: AppColors.deepOrange,
          textColor: Colors.white,
        );
        return utf8.decode(response.bodyBytes);
      case 401:
        ErrorModel errorModel =
            errorModelFromJson(utf8.decode(response.bodyBytes));
        Fluttertoast.showToast(
          msg: errorModel.message!,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 2,
          backgroundColor: AppColors.deepOrange,
          textColor: Colors.white,
        );
        return utf8.decode(response.bodyBytes);
      case 403:
        ErrorModel errorModel =
            errorModelFromJson(utf8.decode(response.bodyBytes));

        Fluttertoast.showToast(
          msg: errorModel.message!,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 2,
          backgroundColor: AppColors.deepOrange,
          textColor: Colors.white,
        );
        return utf8.decode(response.bodyBytes);
      case 404:
        var responseJson = utf8.decode(response.bodyBytes);
        var data = jsonDecode(response.body);

        data['message'] == null
            ? SizedBox()
            : Fluttertoast.showToast(
                msg: data['message'] == null ? "" : data['message'],
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.SNACKBAR,
                timeInSecForIosWeb: 2,
                backgroundColor: AppColors.deepOrange,
                textColor: Colors.white,
              );
        return responseJson;
      case 422:
        ErrorModel errorModel =
            errorModelFromJson(utf8.decode(response.bodyBytes));
        Fluttertoast.showToast(
          msg: errorModel.message!,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 2,
          backgroundColor: AppColors.deepOrange,
          textColor: Colors.white,
        );
        return utf8.decode(response.bodyBytes);
      case 500:
        ErrorModel errorModel =
            errorModelFromJson(utf8.decode(response.bodyBytes));
        Fluttertoast.showToast(
          msg: errorModel.message!,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 2,
          backgroundColor: AppColors.deepOrange,
          textColor: Colors.white,
        );
        return utf8.decode(response.bodyBytes);
      default:
        throw FetchDataException(
            'Error occured with code : ${response.statusCode}',
            response.request!.url.toString());
    }
  }

  Future<void> updateWallaet(
    String amonut,
  ) async {
    try {
      double? amountData = double.parse(amonut);

      var apiResponse = await postWithSingleFiles(
          true,
          Constants.baseUrl,
          Constants.walletRecharge,
          {
            'user_id': '${Constants.box.read("user_id")}',
            'amount': amountData.toStringAsFixed(2),
            'payment_type': 'debit',
          },
          null,
          "");
      UpdateWalletRes response = updateWalletResFromJson(apiResponse);

      Constants.box.write("access_token", response.data!.token);
      Constants.box.write("email", response.data!.email);
      Constants.box.write("user_id", response.data!.id);
      Constants.box.write("phone", response.data!.phone);
      Constants.box.write("name", response.data!.name);
      Constants.box.write("firstChat", response.data!.firstChat);
      Constants.box.write("firstCall", response.data!.firstCall);
      Constants.box.write("first_video_call", response.data!.firstVideoCall);
      Constants.box.write("address", response.data!.address);
      Constants.box
          .write("my_ballence", response.data!.myBallence!.toStringAsFixed(2));

      Constants.box.write("gender", response.data!.gender);
    } catch (error) {}
  }
}
