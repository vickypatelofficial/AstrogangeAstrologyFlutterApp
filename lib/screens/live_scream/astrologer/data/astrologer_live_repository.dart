import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'package:sjdvs/services/base_client.dart';
import 'package:sjdvs/utils/constents.dart';

class AstrologerLiveRepository {
  final BaseClient _baseClient = BaseClient();

  Future<Map<String, dynamic>?> updateLiveStreamStatus({
    String? title,
    String? description,
    int? status,
    String? astrologerId,
    int? userCounts,
    int? userCommentsCount,
    int? id,
  }) async {
    try {
      final Map<String, dynamic> payload = {};

      if (title != null) payload['title'] = title;
      if (description != null) payload['description'] = description;
      if (status != null) payload['status'] = status.toString();
      if (astrologerId != null) payload['astrologer_id'] = astrologerId;
      if (userCounts != null) payload['user_counts'] = userCounts.toString();
      if (id != null) payload['id'] = id.toString();
      if (userCommentsCount != null)
        payload['user_commets_count'] = userCommentsCount.toString();

      if (payload.isEmpty) {
        if (kDebugMode) {
          print(
              "⚠️ Live Stream API Warning: Payload is empty. Skipping API call.");
        }
        return null;
      }

      final apiResponse = await _baseClient.postWithSingleFiles(
        true,
        Constants.baseUrl,
        'astrologer/live_streams',
        payload,
        null,
        "",
      );
      print('=============');
      print('apiresponse');
      print(apiResponse);
      if (apiResponse != null) {
        final jsonResponse = json.decode(apiResponse);

        return jsonResponse;
      } else {
        print(
            "❌ Live Stream API Failure: BaseClient handled the error (e.g., toast shown).");
        return null;
      }
    } catch (e) {
      print("❌ Error in Live Stream API (postWithSingleFiles execution): $e");
      return null;
    }
  }

  Future<List<Map<String, dynamic>>?> getLiveStreamHistory(
      {required String astrologerId}) async {
    try {
      final apiResponse = await _baseClient.get(
        true,
        Constants.baseUrl,
        'astrologer/live_streams?astrologer_id=$astrologerId',
      );

      if (apiResponse != null) {
        final jsonResponse = json.decode(apiResponse);
        if (jsonResponse['success'] == true) {
          // Return the data array
          return List<Map<String, dynamic>>.from(jsonResponse['data']);
        }
      }
      return null;
    } catch (e) {
      print("❌ Error fetching live stream history: $e");
      return null;
    }
  }
}
