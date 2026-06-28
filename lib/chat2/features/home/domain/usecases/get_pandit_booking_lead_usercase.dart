import 'package:sjdvs/chat2/features/home/domain/entities/pandit_lead_entity.dart'; 
import 'package:sjdvs/chat2/features/home/domain/repositories/pandit_repository.dart.dart';

class GetPanditBookingLeadListUseCase {
  final PanditRepository repository;

  GetPanditBookingLeadListUseCase({required this.repository});

  Future<List<PanditLeadEntity>?> call(String pincode) async {
    return await repository.getBookingLead(pincode);
  }
}
