import 'package:sjdvs/chat2/features/home/domain/entities/credit_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/repositories/astrologer_repository.dart';

class GetCreditUseCase {
  final AstrologerRepository repository;

  GetCreditUseCase(this.repository);
  Future<CreditEntity?> call(String id) async {
    return await repository.getCreditsList(id);
  }
}
