// import 'package:flutter/material.dart';
// import 'package:sjdvs/screens/live_scream/astrologer/data/astrologer_live_repository.dart';

// class AstrologerLiveProvider extends ChangeNotifier {
//   final AstrologerLiveRepository _repository = AstrologerLiveRepository();
//   bool _isApiLoading = false;

//   bool get isApiLoading => _isApiLoading;

//   Future<Map<String, dynamic>?> updateLiveStreamStatus({
//     required String title,
//     required String description,
//     required int status,
//     required String astrologerId,
//     required int userCounts,
//     required int userCommentsCount,
//   }) async {
//     _isApiLoading = true;
//     notifyListeners();

//     final result = await _repository.updateLiveStreamStatus(
//       title: title,
//       description: description,
//       status: status,
//       astrologerId: astrologerId,
//       userCounts: userCounts,
//       userCommentsCount: userCommentsCount,
//     );

//     _isApiLoading = false;
//     notifyListeners();

//     return result;
//   }

//   bool _isLoading = false;
//   List<Map<String, dynamic>> _history = [];

//   bool get isLoading => _isLoading;
//   List<Map<String, dynamic>> get history => _history;

//   Future<void> fetchLiveStreamHistory({required String astrologerId}) async {
//     _isLoading = true;
//     notifyListeners();

//     final result =
//         await _repository.getLiveStreamHistory(astrologerId: astrologerId);

//     _history = result ?? [];
//     _isLoading = false;
//     notifyListeners();
//   }
// }
