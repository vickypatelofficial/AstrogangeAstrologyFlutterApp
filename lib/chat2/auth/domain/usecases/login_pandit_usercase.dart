import 'package:sjdvs/chat2/auth/domain/repositories/auth_repository.dart';

class LoginPanditUseCase {
  final AuthRepository authRepository;

  LoginPanditUseCase(this.authRepository);

  Future<dynamic> call({required String  phone, required String otp}) async {
    return await authRepository.loginPanditJi(phone: phone, otp: otp);
  }
}







