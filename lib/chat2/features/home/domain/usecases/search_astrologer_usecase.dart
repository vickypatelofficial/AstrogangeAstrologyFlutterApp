import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';
import 'package:sjdvs/chat2/features/home/domain/repositories/astrologer_repository.dart';

class SearchAstrologerUseCase {
  final AstrologerRepository repository;

  SearchAstrologerUseCase({required this.repository});
  Future<List<AstrologerEntity?>> call(String query) async {
    return await repository.searchAstrologers(query);
  }
}
