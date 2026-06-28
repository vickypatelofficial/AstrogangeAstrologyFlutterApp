import 'package:sjdvs/chat2/features/home/domain/entities/pandit_lead_entity.dart';

abstract class PanditRepository {
  Future<List<PanditLeadEntity>?> getBookingLead(String pincode);
}
