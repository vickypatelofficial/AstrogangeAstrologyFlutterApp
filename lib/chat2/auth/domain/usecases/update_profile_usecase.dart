import 'dart:io';

import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/domain/repositories/auth_repository.dart';

class UpdateProfileUseCase {
  final AuthRepository repository;

  UpdateProfileUseCase({required this.repository});
  Future<UserEntity?> call(
      {File? profilePic, required String name, required String gender, required String address}) async {
    return await repository.updateProfile(
        name: name, profilePic: profilePic, gender: '', address: '');
  }
}
