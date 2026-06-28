import 'package:sjdvs/chat2/auth/data/models/version_model.dart';
import 'package:sjdvs/chat2/auth/domain/repositories/auth_repository.dart';

class GetLatestVersion {
  final AuthRepository authRepository;

  GetLatestVersion(this.authRepository);
  Future<VersionModel?> call() async {
    return await authRepository.getLatestVersion();
  }
}
