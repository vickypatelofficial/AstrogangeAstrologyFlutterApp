import 'package:sjdvs/chat2/features/home/domain/entities/pandit_lead_entity.dart';
 

abstract class PanditRemoteDataSource {
  Future<List<PanditLeadEntity>> getPanditLeads(String pincode);
}
