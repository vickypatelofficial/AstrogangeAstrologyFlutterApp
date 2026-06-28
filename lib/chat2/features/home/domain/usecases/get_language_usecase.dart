import 'package:sjdvs/chat2/features/home/data/models/language_modal.dart';
import 'package:sjdvs/chat2/features/home/domain/repositories/astrologer_repository.dart';

class GetLanguagesUseCase {
  final AstrologerRepository repository;

  GetLanguagesUseCase(this.repository);

  Future<LanguageModel> call() async {
    return repository.getLanguages();
  }
}