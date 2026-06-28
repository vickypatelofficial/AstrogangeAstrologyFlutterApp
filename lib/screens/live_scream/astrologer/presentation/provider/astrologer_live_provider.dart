// Path: lib/screens/live_scream/astrologer/presentation/provider/astrologer_live_provider.dart
import 'package:flutter/material.dart';
import 'package:sjdvs/screens/live_scream/astrologer/data/astrologer_live_repository.dart';
// import 'package:sjdvs/screens/live_scream/user/astrologer_live_list/data/astrologer_repository.dart'; // Existing import
// import 'package:sjdvs/screens/live_scream/user/astrologer_live_list/domain/astrologer_entity.dart'; // Existing import

// NOTE: I am commenting out unused parts of the original provider to focus on the new API logic.
// class AstrologerLiveProvider extends ChangeNotifier {
//   final AstrologerLiveRepository _repo = AstrologerLiveRepository(); // Existing repo
//   List<AstrologerLiveEntity> astrologers = [];
//   bool isLoading = false;
//   Future<void> getAstrologers() async { ... }
// }

class AstrologerLiveProvider extends ChangeNotifier {
  final AstrologerLiveRepository _repository = AstrologerLiveRepository();
  bool _isApiLoading = false;

  bool get isApiLoading => _isApiLoading;

  Future<Map<String, dynamic>?> updateLiveStreamStatus({
    required String title,
    required String description,
    required int status,
    required String astrologerId,
    required int userCounts,
    required int userCommentsCount, 
    int? id, 
  }) async {
    _isApiLoading = true;
    notifyListeners();

    final result = await _repository.updateLiveStreamStatus(
      title: title,
      description: description,
      status: status,
      astrologerId: astrologerId,
      userCounts: userCounts,
      userCommentsCount: userCommentsCount, 
      id:id
    );
    _isApiLoading = false;
    notifyListeners();
    return result;
  }


  bool _isLoading = false;
  List<Map<String, dynamic>> _history = [];

  bool get isLoading => _isLoading;
  List<Map<String, dynamic>> get history => _history;

  Future<void> fetchLiveStreamHistory({required String astrologerId}) async {
    _isLoading = true;
    notifyListeners();

    final result =
        await _repository.getLiveStreamHistory(astrologerId: astrologerId);

    _history = result ?? [];
    _isLoading = false;
    notifyListeners();
  }


}