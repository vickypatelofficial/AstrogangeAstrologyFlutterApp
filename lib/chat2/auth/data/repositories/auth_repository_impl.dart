import 'dart:io';

import 'package:sjdvs/chat2/auth/data/datasources/remote/auth_remote_data_source.dart';
import 'package:sjdvs/chat2/auth/data/models/version_model.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;

  AuthRepositoryImpl(this.authRemoteDataSource);
  @override
  Future<void> createUser(UserEntity user) async {
    return await authRemoteDataSource.createUser(user);
  }

  @override
  Future<dynamic> loginUser({required String phone,required String name, required String otp}) async {
    return await authRemoteDataSource.loginUser(phone: phone,name:name, otp: otp);
  }

  @override
  Future<void> signOut() async => await authRemoteDataSource.signOut();

  @override
  Future<dynamic> loginAstrologer({required String phone, required String otp}) async {
    return await authRemoteDataSource.loginAstrologer(phone: phone, otp: otp);
  }

  @override
  Future<dynamic> loginPanditJi({required String phone, required String otp}) async {
    return await authRemoteDataSource.loginPanditJI(phone: phone, otp: otp);
  }

  @override
  Future<UserEntity?> updateProfile(
      {File? profilePic, required String name,  required String gender,
      required String address}) async {
    return await authRemoteDataSource.updateProfile(
        name: name, profilePic: profilePic, gender: gender,address: address);
  }

  @override
  Future<VersionModel?> getLatestVersion() async {
    return await authRemoteDataSource.getLatestVersion();
  }

  @override
  Future<UserEntity?> verifyOtp({required String phone, required String otp}) async {
    return await authRemoteDataSource.verifyOtp(phone: phone, otp: otp);
  }
}
