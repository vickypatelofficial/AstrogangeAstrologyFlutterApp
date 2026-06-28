import 'package:sjdvs/chat2/features/home/data/models/astro_skills_mpdal.dart';
import 'package:sjdvs/chat2/features/home/domain/repositories/astrologer_repository.dart';

class GetSkillsUseCase {
  final AstrologerRepository repository;

  GetSkillsUseCase(this.repository);

  Future<AstroSkillsModal> call() async {
    return repository.getSkills();
  }
}