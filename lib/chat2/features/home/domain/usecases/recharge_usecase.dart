import 'package:sjdvs/chat2/features/home/data/models/balance_model.dart';
import 'package:sjdvs/chat2/features/home/domain/repositories/astrologer_repository.dart';

class RechargeUseCase {
  final AstrologerRepository repository;

  RechargeUseCase({required this.repository});
  Future<BalanceModel> call(
      {required String id, required String amount,required String transactionId}) async {
    return repository.recharge(id: id, amount: amount,transactionId: transactionId);
  }
}
