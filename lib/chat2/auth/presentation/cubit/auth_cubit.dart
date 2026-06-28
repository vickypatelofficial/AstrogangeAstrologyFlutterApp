import 'dart:convert';

import 'package:sjdvs/chat2/auth/domain/usecases/login_pandit_usercase.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/domain/usecases/create_user_usecase.dart';
import 'package:sjdvs/chat2/auth/domain/usecases/get_latest_version_usecase.dart';
import 'package:sjdvs/chat2/auth/domain/usecases/login_astrologer_usecase.dart';
import 'package:sjdvs/chat2/auth/domain/usecases/login_user_usercase.dart';

import 'package:sjdvs/chat2/auth/domain/usecases/sign_out_usecase.dart';
import 'package:sjdvs/chat2/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sjdvs/utils/constents.dart' as cons;
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUserUseCase loginUserUseCase;
  final LoginAstrologerUserCase loginAstrologerUserCase;
  final LoginPanditUseCase loginPanditUseCase;
  final VerifyOtpUseCase verifyOtpUseCase;
  final CreateUserUseCase createUserUseCase;
  final SignOutUseCase signOutUseCase;
  final GetLatestVersion getLatestVersion;
  AuthCubit({
    required this.verifyOtpUseCase,
    required this.loginUserUseCase,
    required this.loginPanditUseCase,
    required this.createUserUseCase,
    required this.getLatestVersion,
    required this.loginAstrologerUserCase,
    required this.signOutUseCase,
  }) : super(AuthInitial());

  Future<void> signOut() async {
    emit(AuthLoaded());
    await signOutUseCase.call();
    emit(AuthInitial());
  }

  Future<void> loginUser(UserEntity user) async {
    try {
      emit(AuthLoaded());
      var phone = user.userMobileNo.toString();
      var name = user.userName.toString();
      print('phone---$phone');
      if (!validateMobile(user.userMobileNo.toString()) ||
          user.userName!.isEmpty){
        Fluttertoast.showToast(
            msg: "Please Enter Correct Details!",
            toastLength: Toast.LENGTH_LONG);
        emit(AuthError());
      } else {
        var data;
        try {
          print('running----');
          var phone = user.userMobileNo.toString();
          print('phone---$phone-');
          data = await loginUserUseCase.call(phone: phone, name: name, otp: '');
          print('+++data2+++response++++$data+');
        } catch (e) {
          print('++++++response++++$e+');
          Fluttertoast.showToast(
            msg: "Oops something went wrong",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.SNACKBAR,
            timeInSecForIosWeb: 2,
            backgroundColor: Colors.black,
            textColor: Colors.white,
          );
        }

        print('++++++response++++$data+');
        print('++++++response++++${data['success']}+');
        if (data != null) {
          if (data['success'] == true) {
            emit(AuthLogin(true));
          } else {
            emit(AuthError());
          }
        } else {
          emit(AuthError());
        }
      }
    } catch (e) {
      emit(AuthError());
      rethrow;
    }
  }

  Future<void> loginAstrologer(UserEntity user) async {
    try {
      emit(AuthLoaded());
      if (!validateMobile(user.userMobileNo.toString())) {
        Fluttertoast.showToast(
            msg: "Please Enter Correct Details!",
            toastLength: Toast.LENGTH_LONG);
        emit(AuthError());
      } else {
        var phone = user.userMobileNo.toString();
        print('phone---$phone-');
        final data = await loginAstrologerUserCase.call(phone: phone, otp: '');
        if (data != null) {
          if (data['success']) {
            emit(AuthLogin(data['success']));
          } else {
            emit(AuthError());
          }
        } else {
          emit(AuthError());
        }
      }
    } catch (e) {
      emit(AuthError());
      rethrow;
    }
  }

Future<void> loginPanditJi(UserEntity user) async {
    try {
      emit(AuthLoaded());
      if (!validateMobile(user.userMobileNo.toString())) {
        Fluttertoast.showToast(
            msg: "Please Enter Correct Details!",
            toastLength: Toast.LENGTH_LONG);
        emit(AuthError());
      } else {
        var phone = user.userMobileNo.toString();
        print('phone---$phone-');
        final data = await loginPanditUseCase.call(phone: phone, otp: '');
        if (data != null) {
          if (data['success']) {
            emit(AuthLogin(data['success']));
          } else {
            emit(AuthError());
          }
        } else {
          emit(AuthError());
        }
      }
    } catch (e) {
      emit(AuthError());
      rethrow;
    }
  }

  Future<void> verifyOtp(String otp, UserEntity user) async {
    try {
      emit(AuthLoaded());

   
      final data =
          await verifyOtpUseCase.call(phone: user.userMobileNo ?? "", otp: otp);

  

      if (data != null) {
        //data comes from fireabse and user comes from user entry at login/api
        final newUser = UserEntity(
            userId: data.userId,
            isOnline: true,
            isTyping: false,
            userIdFirebase: "${data.userType}",
            userMobileNo: data.userMobileNo.toString().replaceAll("+", ""),
            userName: data.userName,
            userType: data.userType,
            pincode: data.pincode,
            firstCall: data.firstCall == null ? 0 : data.firstCall,
            firstChat: data.firstChat == null ? 0 : data.firstChat,
            firstVideo: data.firstVideo == null ? 0 : data.firstVideo,
            profileImage: data.profileImage,
            walletBalace: data.walletBalace); 

            print('pincde getting');
            print(data.pincode);
            cons.Constants.box.write("pincode",data.pincode).toString();

        await createUserUseCase.call(newUser);
        final box = UserEntityDataSource();
        await box.init();
        await box.addUserEntity(newUser);
        emit(Authenticated(newUser));
      } else {
        emit(AuthError());
      }
    } catch (e) {
      emit(AuthError());
    }
  }

  Future<void> updateUserFirebase({required UserEntity user}) async {
    await createUserUseCase.call(user);
  }

  Future<void> checkVersion() async {
    final data = await getLatestVersion.call();
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    String buildNumber = packageInfo.buildNumber;
    print('+++++++++++++++++++++');
    print('+++++++++$buildNumber++++++++++++');
    if (int.parse(buildNumber) != int.parse(data!.data?.version ?? "0")) {
      emit(VersionFound(true));
    } else {
      emit(VersionFound(false));
    }
  }
}
