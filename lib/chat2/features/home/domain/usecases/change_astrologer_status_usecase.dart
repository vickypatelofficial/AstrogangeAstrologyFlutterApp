import 'package:sjdvs/chat2/features/home/domain/repositories/astrologer_repository.dart';

class ChangeAstrologerStatusUseCase {
  final AstrologerRepository repository;

  ChangeAstrologerStatusUseCase({required this.repository});
  Future<void> call(
      {required String astroid,
      required bool isOnline,
      required bool isCall,
      required bool isChat,
          required bool isVideoCall,

      }) {
    return repository.changeAstrologerStatus(
        astroid: astroid, isOnline: isOnline, isCall: isCall, isChat: isChat,isVideoCall: isVideoCall);
  }
}
