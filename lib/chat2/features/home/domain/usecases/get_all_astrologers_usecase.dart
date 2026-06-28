import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';
import 'package:sjdvs/chat2/features/home/domain/repositories/astrologer_repository.dart';

class GetAllAstrologersUseCase {
  final AstrologerRepository repository;

  GetAllAstrologersUseCase(this.repository);

  Future<List<AstrologerEntity?>> call(String category) async {
    return await repository.getAllAstrologers(category);
  }
}
