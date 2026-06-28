import 'package:sjdvs/chat2/features/home/domain/entities/transaction_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/repositories/astrologer_repository.dart';

class GetTansactionListUseCase {
  final AstrologerRepository repository;

  GetTansactionListUseCase({required this.repository});

  Future<TransactionEntity?> call(String id) async {
    return await repository.getTransactionList(id);
  }
}
