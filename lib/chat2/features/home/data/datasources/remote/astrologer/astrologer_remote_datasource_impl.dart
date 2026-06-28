import 'dart:convert';

import 'package:sjdvs/chat2/config/services/api_client.dart';
import 'package:sjdvs/chat2/config/services/dio_exceptions.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/home/data/datasources/remote/astrologer/astrologer_remote_datasource.dart';
import 'package:sjdvs/chat2/features/home/data/models/astro_categories_modal.dart';
import 'package:sjdvs/chat2/features/home/data/models/astro_skills_mpdal.dart';
import 'package:sjdvs/chat2/features/home/data/models/balance_model.dart';
import 'package:sjdvs/chat2/features/home/data/models/credit_model.dart';
import 'package:sjdvs/chat2/features/home/data/models/language_modal.dart';
import 'package:sjdvs/chat2/features/home/data/models/transaction_model.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/credit_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/transaction_entity.dart';
import 'package:dio/dio.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sjdvs/utils/constents.dart' as cons;

class AstrologerRemoteDataSourceImpl implements AstrologerRemoteDataSource {
  final api = API();
  @override
  Future<List<AstrologerEntity?>> getAllAstrologers(String category) async {
    try {
      final response = await api.getDio
          .get("${Constants.getAllAstrologersData}?category_id=$category");

      if (response.statusCode == 200) {
        final responseData = response.data['data'];

        if (responseData != null) {
          if (responseData is List) {
            List<AstrologerEntity?> astrologers = responseData
                .map<AstrologerEntity?>(
                    (data) => AstrologerEntity.fromJson(data))
                .toList();

            return astrologers;
          } else {
            return [AstrologerEntity.fromJson(responseData)];
          }
        } else {
          return [];
        }
      } else {
        return [];
      }
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();

      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);

      throw e;
    } catch (e, stackTrace) {
      return [];
    }
  }

  @override
  Future<AstrologerEntity?> getSingleAstrologer(String id) async {
    try {
      final response =
          await api.getDio.get('${Constants.getSingleAstrologersData}?id=$id');
      final responseData = response.data['data'];
      if (responseData is List && responseData.isNotEmpty) {
        return AstrologerEntity.fromJson(response.data['data'][0]);
      } else if (responseData is Map<String, dynamic>) {
        return AstrologerEntity.fromJson(response.data['data']);
      }
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
    return null;
  }

  @override
  Future<TransactionEntity?> getTransactionList(String id) async {
    try {
      final response = await api.getDio.get(
          "${Constants.getTansactionList}?id=${cons.Constants.box.read("user_id")}",
          options: Options(headers: {
            "authorization": "Bearer ${cons.Constants.box.read("access_token")}"
          }));

      final result = transactionModelFromJson(jsonEncode(response.data));

   

      // Convert List<Datum>? to List<TransactionDataEntity>?
      final transactionData = result.data
          ?.map((datum) => TransactionDataEntity(
                id: datum.id.toString(),
                title: datum.communicationType!,
                type: datum.communicationType,
                amount: datum.astroAmount,
                time: datum.communicationTime,
                createdate: datum.createdAt,
                userName:datum.user==null?"NA": datum.user!.name,
              ))
          .toList();

      return TransactionEntity(
        balance: result.availabelballence.toString(),
        transactionData: transactionData,
      );
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);

      rethrow;
    }
  }

  @override
  Future<CreditEntity?> getCreditsList(String id) async {
    try {
      final response = await api.getDio.get(
          Constants.getCreditList + "?id=${cons.Constants.box.read("user_id")}",
          options: Options(headers: {
            "authorization": "Bearer ${cons.Constants.box.read("access_token")}"
          }));

      final result = creditModelFromJson(jsonEncode(response.data));

      final totalEarn = result.totalearn;
      final creditDataEntity = result.data
          ?.map((creditData) => CreditDataEntity(
                id: creditData.id.toString(),
                amount: creditData.amount,
                date: creditData.createdAt,
              ))
          .toList();

      return CreditEntity(
        totalEarn: totalEarn.toString(),
        creditDataEntity: creditDataEntity,
      );
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }

  @override
  Future<UserEntity> getCurrentBalance(String id) async {
    try {
      final response = await api.getDio.get(Constants.getCurrentBallence,
          options: Options(headers: {
            "authorization": "Bearer ${cons.Constants.box.read("access_token")}"
          }));

      // Parse the response data directly without using balanceModelFromJson
      final Map<String, dynamic> responseData = response.data;
      final Map<String, dynamic> userData = responseData['data'];

    

      cons.Constants.box.write("firstChat", userData['first_chat']);
      cons.Constants.box.write("firstCall", userData['first_call']);
      cons.Constants.box.write("first_video_call", userData['first_video_call']);

      return UserEntity(
          walletBalace: userData['my_ballence'].toString(),
          userName: userData['name'],
          profileImage: "",
          userMobileNo: userData['phone']);
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }

  @override
  Future<void> contactUs(Map<String, dynamic> data) async {
    try {
      final response =
          await api.getDio.post(Constants.mailcontactusapiUrl, data: data);
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }

  @override
  Future<BalanceModel> recharge(
      {required String id,
      required String amount,
      required String transactionId}) async {
    try {
      final FormData data = FormData.fromMap({
        "user_id": id.toString(),
        "amount": "$amount",
        'payment_type': 'credit',
        'transaction_id': "$transactionId"
      });

      final response = await api.getDio.post(Constants.updateBallenceUrl,
          data: data,
          options: Options(headers: {
            "authorization": "Bearer ${cons.Constants.box.read("access_token")}"
          }));

      final result = balanceModelFromJson(jsonEncode(response.data));

      return result;
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }

  @override
  Future<List<AstrologerEntity?>> searchAstrologers(String query) async {
    try {
      final response = await api.getDio.get(
        "${Constants.searchAstrologer}$query",
      );
      if (response.statusCode == 200) {
        final responseData = response.data['data'];

        if (responseData != null) {
          if (responseData is List) {
            List<AstrologerEntity?> astrologers = responseData
                .map<AstrologerEntity?>(
                    (data) => AstrologerEntity.fromJson(data))
                .toList();

            return astrologers;
          } else {
            return [AstrologerEntity.fromJson(responseData)];
          }
        } else {
          return [];
        }
      } else {
        return [];
      }
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }

  @override
  Future<AstrologerEntity> changeAstrologerStatus({
    required String astroid,
    required bool isOnline,
    required bool isCall,
    required bool isChat,
    required bool isVideoCall
  }) async {
    try {
      String parameters =
          '${Constants.astrologerStatus}?id=$astroid&is_online=${isOnline ? 1 : 0}&is_chat=${isChat ? 1 : 0}&is_call=${isCall ? 1 : 0}&is_video_call=${isVideoCall ? 1 : 0}';

      final response = await api.getDio.get(parameters);

      final result = response.data;

      if (result != null) {
        var responseData = response.data['data'];

        return AstrologerEntity.fromJson(responseData);
      } else {
        return AstrologerEntity();
      }
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }

  @override
  Future<AstroCategoriesModel> getCategories() async {
    try {
      final response = await api.getDio.get(
        "${Constants.getAllAstrologersCategories}",
      );

      if (response.statusCode == 200) {
        final responseData = response.data;
        if (responseData['success']) {
          var data = astroCategoriesModelFromJson(jsonEncode(responseData));
          return data;
        } else {
          // If 'success' is false, throw an exception indicating failure
          throw Exception(
              "Failed to fetch categories: ${responseData['message']}");
        }
      } else {
        // If response status code is not 200, throw an exception
        throw Exception("Failed to fetch categories: ${response.statusCode}");
      }
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }

  @override
  Future<LanguageModel> getLanguages() async {
    try {
      final response = await api.getDio.get(
        "${Constants.getAllAstrologerLanguages}",
      );
      if (response.statusCode == 200) {
        final responseData = response.data;
        if (responseData['success']) {
          var data = languageModelFromJson(jsonEncode(responseData));
          return data;
        } else {
          // If 'success' is false, throw an exception indicating failure
          throw Exception(
              "Failed to fetch languges: ${responseData['message']}");
        }
      } else {
        // If response status code is not 200, throw an exception
        throw Exception("Failed to fetch languges: ${response.statusCode}");
      }
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }

  @override
  Future<AstroSkillsModal> getSkills() async {
    try {
      final response = await api.getDio.get(
        "${Constants.getSkills}",
      );
      if (response.statusCode == 200) {
        final responseData = response.data;
        if (responseData['success']) {
          var data = astroSkillsModalFromJson(jsonEncode(responseData));
          return data;
        } else {
          // If 'success' is false, throw an exception indicating failure
          throw Exception("Failed to fetch skills: ${responseData['message']}");
        }
      } else {
        // If response status code is not 200, throw an exception
        throw Exception("Failed to fetch skills: ${response.statusCode}");
      }
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }
}