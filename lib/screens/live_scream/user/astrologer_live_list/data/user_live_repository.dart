import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:sjdvs/chat2/config/services/api_client.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/screens/live_scream/user/astrologer_live_list/domain/astrologer_entity.dart';
import 'package:sjdvs/services/base_client.dart';
import 'package:sjdvs/utils/constents.dart' as cons;

class UserLiveRepository {
  final BaseClient _baseClient = BaseClient();

  Future<List<AstrologerLiveEntity>> fetchAstrologers() async {
    try {
      final response = await _baseClient.get(
        true, // if token needed
        Constants.baseUrl,
        "astrologer/live_stream_astrologers",
      );
      final decoded = json.decode(response);
      // Handle both possible structures
      final List<dynamic> dataList;
      if (decoded is List) {
        dataList = decoded;
      } else if (decoded is Map && decoded.containsKey('data')) {
        dataList = decoded['data'];
      } else {
        dataList = [];
      }

      return dataList.map((e) => AstrologerLiveEntity.fromJson(e)).toList();
    } catch (e) {
      print("❌ Error fetching astrologers: $e");
      return [];
    }
  }

  Future<bool> sendGift({
    required String userId,
    required String astrologerId,
    required int amount,
    required int talkTime,
    required String giftName,
  }) async {
    final api = API();
    try { 

      final token = cons.Constants.box.read("access_token"); 

      FormData formData = FormData.fromMap({
        "user_id": userId,
        "astrologer_id": astrologerId,
        "communication_amount": amount.toString(),
        "communication_time": talkTime.toString(),
        "communication_type": "Gift",
        "gift_name": giftName,
      });
 
      formData.fields.forEach((field) {
        print("   🔸 ${field.key}: ${field.value}");
      });

      final response = await api.getDio.post(
        Constants.deductBallenceUrl,
        data: formData,
        options: Options(
          headers: {"authorization": "Bearer $token"},
        ),
      ); 

      // SUCCESS LOGIC
      if (response.statusCode == 200) {
 
          print("Gift Deduction SUCCESS");
          return true;
      } else {
        print("❌ Status Code is NOT 200: ${response.statusCode}");
      }

      return false;
    } catch (e) { 
      return false;
    }
  }
}
