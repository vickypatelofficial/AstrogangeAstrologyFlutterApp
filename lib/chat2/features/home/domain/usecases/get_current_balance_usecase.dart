import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/repositories/astrologer_repository.dart';

class GetCurrentBalanceUseCase {
  final AstrologerRepository repository;

  GetCurrentBalanceUseCase(this.repository);
  Future<UserEntity> call(String id) async {
    return repository.getCurrentBalance(id);
  }
}
