import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/domain/repositories/auth_repository.dart';

class VerifyOtpUseCase {
  final AuthRepository authRepository;

  VerifyOtpUseCase( this.authRepository);

  Future<UserEntity?> call({required String phone, required String otp}) async {
    return await authRepository.verifyOtp(phone: phone, otp: otp);
  }
}
