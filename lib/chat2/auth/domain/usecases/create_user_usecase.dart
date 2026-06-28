import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/domain/repositories/auth_repository.dart';

class CreateUserUseCase {
  final AuthRepository repository;

  CreateUserUseCase(this.repository);
  Future<void> call(UserEntity user) async {
    return await repository.createUser(user);
  }
}
