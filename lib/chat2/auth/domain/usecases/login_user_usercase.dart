import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/domain/repositories/auth_repository.dart';

class LoginUserUseCase {
  final AuthRepository authRepository;

  LoginUserUseCase(this.authRepository);

  Future<dynamic> call({required String  phone,required String  name,required String otp}) async {
    return await authRepository.loginUser(phone: phone,name:name, otp: otp);
  }
}







