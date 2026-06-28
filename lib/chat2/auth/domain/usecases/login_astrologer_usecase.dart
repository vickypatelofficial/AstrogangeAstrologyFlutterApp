import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/domain/repositories/auth_repository.dart';

class LoginAstrologerUserCase {
  final AuthRepository repository;

  LoginAstrologerUserCase(this.repository);
  Future<dynamic> call({required String  phone,required String otp}) async {
    return await repository.loginAstrologer(phone: phone, otp: otp);
  }
}
