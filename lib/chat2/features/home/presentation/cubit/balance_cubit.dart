import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_current_balance_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/recharge_usecase.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/balance_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BalanceCubit extends Cubit<BalanceState> {
  final GetCurrentBalanceUseCase? getCurrentBalanceUseCase;
  final RechargeUseCase? rechargeUseCase;

  BalanceCubit({
    required this.getCurrentBalanceUseCase,
    required this.rechargeUseCase,
  }) : super(BalanceInitital());
  Future<void> getCurrentBalance(String id) async {

    try {
      emit(BalanceLoading());
      try{
         final data = await getCurrentBalanceUseCase?.call(id);
      if (data != null) {
        emit(BalanceLoaded(data));
      } else {
        emit(BalanceError());
      }
      }catch(e){
        emit(BalanceError());
          print(e.toString());
      }
     
    } catch (e) {
      emit(BalanceError());
      rethrow;
    }
  }

  Future<void> recharge({required String id, required String amount,required String transactionId}) async {
    try {
      emit(BalanceLoading());
      final data = await rechargeUseCase?.call(id: id, amount: amount,transactionId: transactionId);
     
      if (data != null) {
        if (data.data?.myBallence != null) {
          emit(BalanceLoaded(UserEntity(walletBalace: data.data?.myBallence.toString())));
        } else {
          emit(BalanceError());
        }
      } else {
        emit(BalanceError());
      }
    } catch (e) {
      emit(BalanceError());
      rethrow;
    }
  }
}
