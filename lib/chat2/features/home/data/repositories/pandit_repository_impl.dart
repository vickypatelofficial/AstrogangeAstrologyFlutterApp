import 'package:sjdvs/chat2/features/home/data/datasources/remote/pandit/pandit_remote_datasource.dart'; 
import 'package:sjdvs/chat2/features/home/domain/entities/pandit_lead_entity.dart'; 
import 'package:sjdvs/chat2/features/home/domain/repositories/pandit_repository.dart.dart';

class PanditRepositoryImpl implements PanditRepository {
  final PanditRemoteDataSource repository;

  PanditRepositoryImpl(this.repository);

  @override
  Future<List<PanditLeadEntity>> getBookingLead(String pincode) async {
    return await repository.getPanditLeads(pincode);
  }
}
