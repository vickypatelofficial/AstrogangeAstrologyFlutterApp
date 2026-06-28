import 'package:flutter/material.dart';
import 'package:sjdvs/screens/live_scream/user/astrologer_live_list/data/user_live_repository.dart';
import 'package:sjdvs/screens/live_scream/user/astrologer_live_list/domain/astrologer_entity.dart';


class UserLiveProvider extends ChangeNotifier {
  final UserLiveRepository _repo = UserLiveRepository();

  List<AstrologerLiveEntity> astrologers = [];
  bool isLoading = false;

  Future<void> getAstrologers() async {
    isLoading = true;
    notifyListeners();

    astrologers = await _repo.fetchAstrologers();

    isLoading = false;
    notifyListeners();
  }
}
