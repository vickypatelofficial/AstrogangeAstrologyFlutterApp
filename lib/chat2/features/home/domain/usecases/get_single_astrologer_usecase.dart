import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';
import 'package:sjdvs/chat2/features/home/domain/repositories/astrologer_repository.dart';

class GetSingleAstrologerUseCase {
  final AstrologerRepository repository;

  GetSingleAstrologerUseCase(this.repository);

  Future<AstrologerEntity?> call(String id) async {
    return await repository.getSingleAstrologer(id);
  }
}
