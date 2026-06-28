import 'dart:io';

import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/auth/domain/usecases/update_profile_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/credit_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/transaction_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/change_astrologer_status_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/contact_us_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_all_astrologers_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_credit_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_single_astrologer_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_transaction_list_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/search_astrologer_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetAllAstrologersUseCase? getAllAstrologersUseCase;
  final GetSingleAstrologerUseCase? getSingleAstrologerUseCase;
  final GetTansactionListUseCase? getTansactionListUseCase;
  final GetCreditUseCase? getCreditUseCase;
  final ContactUsUseCase? contactUsUseCase;
  final SearchAstrologerUseCase? searchAstrologerUseCase;
  final UpdateProfileUseCase? updateProfileUseCase;
  final ChangeAstrologerStatusUseCase? changeAstrologerStatusUseCase;


  HomeCubit({
    this.getAllAstrologersUseCase,
    this.changeAstrologerStatusUseCase,
    this.updateProfileUseCase,
    this.contactUsUseCase,
    this.searchAstrologerUseCase,
    this.getCreditUseCase,
    this.getSingleAstrologerUseCase,
    this.getTansactionListUseCase,
   
  
  }) : super(HomeInitial());

  Future<void> getAllAstrologers(String category) async {
  
    try {
      emit(HomeLoading());
      final data = await getAllAstrologersUseCase?.call(category);
      if (data != null) {
        emit(HomeLoaded(astrologers: data));
      } else {
        emit(HomeError());
      }
    } catch (e) {
      emit(HomeError());
      rethrow;
    }
  }

  Future<void> searchAstrologers({required String query}) async {
    try {
      emit(SearchLoading());
      final data = await searchAstrologerUseCase!.call(query);
      emit(SearchLoaded(searchedAstrologers: data));
    } catch (e) {
      emit(SearchError());
      rethrow;
    }
  }

  Future<void> getSingleAstrologer(String id) async {
    try {
      emit(AstrologerLoading());
      final data = await getSingleAstrologerUseCase?.call(id);
      // di<ILogger>().info(data.toString());
      if (data != null) {
        emit(AstrologerLoaded(astrologer: data));
      } else {
        emit(AstrologerError());
      }
    } catch (e) {
      emit(AstrologerError());
      rethrow;
    }
  }

  Future<void> getTransactionList(String id) async {
    try {
      emit(HomeLoading());

      final data = await getTansactionListUseCase!.call(id);
      if (data != null) {
        emit(TransactionLoaded(data));
      } else {
        emit(HomeError());
      }
    } catch (e) {
      emit(HomeError());
      rethrow;
    }
  }

  Future<void> getCreditList(String id) async {
    try {
      emit(HomeLoading());
      final data = await getCreditUseCase!.call(id);
      if (data != null) {
        emit(CreditLoaded(data));
      } else {
        emit(HomeError());
      }
    } catch (e) {
      emit(HomeError());
      rethrow;
    }
  }




  Future<void> contactUs(Map<String, dynamic> data) async {
    try {
      await contactUsUseCase?.call(data);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateProfile(
      {required String name, File? profilePic, required String gender,
      required String address}) async {
    try {
      emit(UpdateProfileLoading());
      final data = await updateProfileUseCase!
          .call(name: name, profilePic: profilePic,gender: gender,address: address);
      
      if (data != null) {
        emit(UpdateProfileLoaded(updatedUser: data));
      } else {
        emit(UpdateProfileError());
      }
    } catch (e) {
      emit(UpdateProfileError());
      rethrow;
    }
  }

  Future<void> changeAstrologerStatus(
      {required String astroId,
      required bool isOnline,
      required bool isCall,
      required bool isChat,
          required bool isVideoCall,

      }) async {
    await changeAstrologerStatusUseCase!.call(
        astroid: astroId, isOnline: isOnline, isCall: isCall, isChat: isChat,isVideoCall: isVideoCall);
  }
}
