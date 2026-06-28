import 'dart:io';

import 'package:sjdvs/chat2/auth/data/models/version_model.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';

abstract class AuthRemoteDataSource {
  Future<dynamic> loginUser({required String phone,required String name, required String otp});
  Future<dynamic> loginAstrologer(
      {required String phone, required String otp});
  Future<dynamic> loginPanditJI({required String phone, required String otp});

  Future<UserEntity?> verifyOtp({required String phone, required String otp});
  Future<void> signOut();
  Future<void> createUser(UserEntity user);
  Future<UserEntity?> updateProfile({
    File? profilePic,
    required String name,
    required String gender,
    required String address,
  });
Future<VersionModel?> getLatestVersion();
}
