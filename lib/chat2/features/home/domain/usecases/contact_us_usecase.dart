import 'package:sjdvs/chat2/features/home/domain/repositories/astrologer_repository.dart';

class ContactUsUseCase {
  final AstrologerRepository repository;

  ContactUsUseCase(this.repository);
  Future<void> call(Map<String, dynamic> data) async {
    return repository.contactUs(data);
  }
}
