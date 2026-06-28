import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/chat2/config/services/api_client.dart';
import 'package:sjdvs/chat2/config/services/dio_exceptions.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';
import 'package:http/http.dart' as http;

import 'package:sjdvs/utils/constents.dart' as cons;
import 'package:sjdvs/chat2/auth/data/datasources/remote/auth_remote_data_source.dart';
import 'package:sjdvs/chat2/auth/data/models/user_model.dart';
import 'package:sjdvs/chat2/auth/data/models/version_model.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final api = API();
  final FirebaseAuth auth;
  final FirebaseMessaging messaging;
  final FirebaseFirestore fireStore;

  AuthRemoteDataSourceImpl(
      {required this.auth, required this.fireStore, required this.messaging});

  @override
  Future<void> createUser(UserEntity user) async {
    final userCollection = fireStore.collection("users");
    final uid = user.userMobileNo;
    String? token;
    try {
      token = await messaging.getToken();
    } catch (e) {}
    final newUser = user.copyWith(
      metadata: {
        "device_token": token,
        "isOnline": true,
        "isTyping": false,
        "userId": user.userId
      },
    );
    await userCollection.doc(uid).get().then((userDoc) async {
      if (!userDoc.exists) {
        userCollection.doc(uid).set(newUser.toDocument());
      } else {
        final existingData = userDoc.data();
        final updatedData = user.toDocument();
        final Map<String, dynamic> mergedData = {};
        updatedData.forEach((key, value) {
          if (value != null) {
            mergedData[key] = value;
          } else if (existingData != null && existingData.containsKey(key)) {
            mergedData[key] = existingData[key];
          }
        });

        await userCollection.doc(uid).update(
              mergedData,
            );
      }
    });
  }

  @override
  Future<dynamic> loginUser(
      {required String phone,
      required String name,
      required String otp}) async {
    try {
      String formattedPhone = phone;

// Check if phone starts with '+91' and has length 13
      if (phone.length == 13 && phone.startsWith("+91")) {
        formattedPhone = phone.substring(3); // remove first 3 characters: +91
      }

      var data = {
        'phone': formattedPhone,
        'otp': "",
        'name': name,
      };

      FormData formData = FormData.fromMap(data);

      final response =
          await api.getDio.post(Constants.loginUrl, data: formData);

      if (response.data['success']) {
        cons.Constants.box.write("userType", "User");

        cons.Constants.box.write("phone", "$phone");
      } else {
        Fluttertoast.showToast(
            msg: "${response.data['message']}", toastLength: Toast.LENGTH_LONG);
      }
      return response.data;
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }

  @override
  Future<void> signOut() async => await auth.signOut();

  @override
  Future<dynamic> loginAstrologer(
      {required String phone, required String otp}) async {
    try {
      var data = {'phone': phone.replaceAll("+91", ""), 'otp': ""};
      FormData formData = FormData.fromMap(data);

      final response =
          await api.getDio.post(Constants.loginAstrologerUrl, data: formData);

      if (response.data['success']) {
        cons.Constants.box.write("userType", "Astrologer");

        cons.Constants.box.write("phone", "$phone");
      } else {
        Fluttertoast.showToast(
            msg: "${response.data['message']}", toastLength: Toast.LENGTH_LONG);
      }
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        // Extract and show the error message from the response
        final Map<String, dynamic> responseData = e.response!.data;
        final errorMessage =
            responseData['errors'] != null && responseData['errors'].isNotEmpty
                ? responseData['errors'][0]
                : "An error occurred. Please try again.";

        Fluttertoast.showToast(
          msg: errorMessage,
          toastLength: Toast.LENGTH_LONG,
        );
      } else {
        Fluttertoast.showToast(
          msg: "Network error occurred. Please check your internet connection.",
          toastLength: Toast.LENGTH_LONG,
        );
      }
      rethrow;
    } catch (e) {
      Fluttertoast.showToast(
        msg: "An unexpected error occurred. Please try again.",
        toastLength: Toast.LENGTH_LONG,
      );
      rethrow;
    }
  }

  @override
  Future<dynamic> loginPanditJI(
      {required String phone, required String otp}) async {
    try {
      var data = {
        'phone': phone.replaceAll("+91", ""),
        'otp': "",
      };
      FormData formData = FormData.fromMap(data);

      final response =
          await api.getDio.post(Constants.loginPanditUrl, data: formData);
      print('=======response of loginPanditji=========');
      print(response.data.toString());

      if (response.data['success']) {
        cons.Constants.box.write("userType", "pandit");

        cons.Constants.box.write("phone", "$phone");
      } else {
        Fluttertoast.showToast(
            msg: "${response.data['message']}", toastLength: Toast.LENGTH_LONG);
      }
      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        print('====error====response====');
        print(e.response?.data.toString());
        // Extract and show the error message from the response
        final Map<String, dynamic> responseData = e.response!.data;
        final errorMessage =
            responseData['errors'] != null && responseData['errors'].isNotEmpty
                ? responseData['errors'][0]
                : "An error occurred. Please try again.";

        Fluttertoast.showToast(
          msg: errorMessage,
          toastLength: Toast.LENGTH_LONG,
        );
      } else {
        Fluttertoast.showToast(
          msg: "Network error occurred. Please check your internet connection.",
          toastLength: Toast.LENGTH_LONG,
        );
      }
      rethrow;
    } catch (e) {
      Fluttertoast.showToast(
        msg: "An unexpected error occurred. Please try again.",
        toastLength: Toast.LENGTH_LONG,
      );
      rethrow;
    }
  }

  @override
  Future<UserEntity?> updateProfile({
    File? profilePic,
    required String name,
    required String gender,
    required String address,
  }) async {
    try {
      var headers = {
        'Authorization': 'Bearer ${cons.Constants.box.read("access_token")}'
      };

      var request = http.MultipartRequest(
        'POST',
        Uri.parse(Constants.baseUrl + Constants.updateProfile),
      );

      if (profilePic != null) {
        var mimeType =
            lookupMimeType(profilePic.path) ?? 'application/octet-stream';
        var multipartFile = await http.MultipartFile.fromPath(
          'image',
          profilePic.path,
          contentType: MediaType.parse(mimeType),
        );
        request.files.add(multipartFile);
      }

      request.fields['name'] = name;
      request.fields['gender'] = gender;
      request.fields['address'] = address;

      request.headers.addAll(headers);

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        var jsonResponse = json.decode(response.body);

        final result = UserModel.fromJson(jsonResponse);

        cons.Constants.box.write("phone", result.data!.phone);
        cons.Constants.box.write("name", result.data!.name);
        cons.Constants.box.write("gender", result.data!.gender);
        cons.Constants.box.write("address", result.data!.address);
        cons.Constants.box.write("image", result.data!.image);
        try {
          cons.Constants.box.write("pincode", result.data!.pincode.toString());
        } catch (e) {}

        var userEntity = UserEntity.fromApi(result.data!.toJson(), "User");
        return userEntity;
      } else {
        return null;
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString(), toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }

  @override
  static Future<bool> updateProfileApiNew(
      {File? profilePic,
      required String name,
      required String gender,
      required String address,
      required String phone,
      required String userType}) async {
    try {
      var headers = {
        'Authorization': 'Bearer ${cons.Constants.box.read("access_token")}'
      };
      String endPoint = '';
      if (userType.toLowerCase() == 'user') {
        endPoint = "${Constants.baseUrl}user_update";
      } else if (userType.toLowerCase() == 'astrologer') {
        endPoint = "${Constants.baseUrl}astrologer/astrologer_update";
      } else {
        endPoint = endPoint = "${Constants.baseUrl}pandit/pandit_update";
      }

      var request = http.MultipartRequest(
        'POST',
        Uri.parse(endPoint),
      );

      if (profilePic != null) {
        var mimeType =
            lookupMimeType(profilePic.path) ?? 'application/octet-stream';
        var multipartFile = await http.MultipartFile.fromPath(
          'image',
          profilePic.path,
          contentType: MediaType.parse(mimeType),
        );
        request.files.add(multipartFile);
      }

      request.fields['name'] = name;
      request.fields['gender'] = gender;
      request.fields['address'] = address;
      request.fields['phone'] = phone;

      request.headers.addAll(headers);
      print(request.toString());
      // return;

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        var jsonResponse = json.decode(response.body);

        final result = UserModel.fromJson(jsonResponse);

        cons.Constants.box.write("phone", result.data!.phone);
        cons.Constants.box.write("name", result.data!.name);
        cons.Constants.box.write("gender", result.data!.gender);
        cons.Constants.box.write("address", result.data!.address);
        cons.Constants.box.write("image", result.data!.image);
        try {
          cons.Constants.box.write("pincode", result.data!.pincode.toString());
        } catch (e) {
          e.toString();
        }

        return true;
      } else {
        return false;
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString(), toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }

  @override
  Future<VersionModel?> getLatestVersion() async {
    try {
      final response = await api.getDio.get(Constants.appVersionUrl);
      final result = versionModelFromJson(jsonEncode(response.data));
      return result;
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }

  @override
  Future<UserEntity?> verifyOtp(
      {required String phone, required String otp}) async {
    try {
      String? fcmToken;
      try {
        fcmToken = await FirebaseMessaging.instance.getToken();
      } catch (e) {
        e.toString();
      }
      // Prepare form data
      var data = {
        'phone': phone.replaceAll("+91", ""),
        'otp': otp,
        'fcm_token': fcmToken ?? ''
      };
      print('====================+++++++++++++====================');
      print(data);
      FormData formData = FormData.fromMap(data);

      // API request
      final response = await api.getDio.post(
          cons.Constants.box.read("userType") == "User"
              ? Constants.verifyOtpUrl
              : cons.Constants.box.read("userType") == "Astrologer"
                  ? Constants.loginAstrologerUrl
                  : Constants.loginPanditUrl,
          data: formData);

      if (response.statusCode == 200 && response.data['success']) {
        if (cons.Constants.box.read("userType") == "User") {
          // Extracting user data directly from response
          final responseData = response.data['data'] as Map<String, dynamic>;

          if (responseData != null) {
            // Save user data to local storage
            cons.Constants.box.write("userType", "User");
            cons.Constants.box.write("access_token", responseData['token']);
            cons.Constants.box.write("email", responseData['email']);
            cons.Constants.box.write("user_id", responseData['id']);
            cons.Constants.box.write("phone", phone);
            cons.Constants.box.write("my_balance", responseData['my_ballence']);
            cons.Constants.box.write("name", responseData['name']);
            cons.Constants.box.write("gender", responseData['gender']);
            cons.Constants.box.write("firstChat", responseData['first_chat']);
            cons.Constants.box.write("firstCall", responseData['first_call']);
            cons.Constants.box.write("address", responseData['address']);
            cons.Constants.box
                .write("first_video_call", responseData['first_video_call']);
            cons.Constants.box.write("image", responseData['image']);
            try {
              cons.Constants.box.write("pincode", responseData['pincode']);
            } catch (e) {}

            // Convert response data to UserEntity
            var userEntity = UserEntity.fromApi(responseData, "User");
            return userEntity;
          } else {
            // Unexpected null data
            Fluttertoast.showToast(
                msg: "Unexpected error occurred. Please try again.",
                toastLength: Toast.LENGTH_LONG);
            return null;
          }
        }
        if (cons.Constants.box.read("userType") == "Astroloer") {
          final Map<String, dynamic> responseData = response.data;
          final String jsonString = jsonEncode(responseData);

          final result = userModelFromJson(jsonString);
          cons.Constants.box.write("access_token", result.data!.token);
          cons.Constants.box.write("email", result.data!.email);
          cons.Constants.box.write("user_id", result.data!.id);
          cons.Constants.box.write("phone", result.data!.phone);
          cons.Constants.box.write("name", result.data!.name);
          cons.Constants.box.write("gender", result.data!.gender);
          cons.Constants.box.write("address", result.data!.address);
          cons.Constants.box.write("image", result.data!.image);
          cons.Constants.box.write("userType", "Astrologer");
          try {
            cons.Constants.box.write("pincode", responseData['pincode']);
          } catch (e) {}

          return UserEntity.fromApi(result.data!.toJson(), "Astrologer");
        } else {
          final Map<String, dynamic> responseData = response.data;
          final String jsonString = jsonEncode(responseData);

          final result = userModelFromJson(jsonString);

          cons.Constants.box.write("access_token", result.data!.token);
          cons.Constants.box.write("email", result.data!.email);
          cons.Constants.box.write("user_id", result.data!.id);
          cons.Constants.box.write("phone", result.data!.phone);
          cons.Constants.box.write("name", result.data!.name);
          cons.Constants.box.write("gender", result.data!.gender);
          cons.Constants.box.write("address", result.data!.address);
          cons.Constants.box.write("image", result.data!.image);
          cons.Constants.box.write("userType", "pandit");
          try {
            cons.Constants.box.write("pincode", responseData['pincode']);
          } catch (e) {}

          return UserEntity.fromApi(result.data!.toJson(), "pandit");
        }
      } else {
        // Error message from server
        String errorMessage =
            response.data['message'] ?? "Invalid response from server.";
        Fluttertoast.showToast(
            msg: errorMessage, toastLength: Toast.LENGTH_LONG);
        return null;
      }
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    } catch (e) {
      // Handle other exceptions
      Fluttertoast.showToast(
          msg: "An unexpected error occurred: $e",
          toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }
}
