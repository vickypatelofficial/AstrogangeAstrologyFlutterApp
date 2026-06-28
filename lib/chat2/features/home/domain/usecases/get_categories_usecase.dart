import 'package:sjdvs/chat2/features/home/data/models/astro_categories_modal.dart';
import 'package:sjdvs/chat2/features/home/domain/repositories/astrologer_repository.dart';

class GetCategoriesUseCase {
  final AstrologerRepository repository;

  GetCategoriesUseCase(this.repository);

  Future<AstroCategoriesModel> call() async {
    return repository.getCategories();
  }
}