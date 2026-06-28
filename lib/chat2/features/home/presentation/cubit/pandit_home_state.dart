
import 'package:sjdvs/chat2/features/home/domain/entities/pandit_lead_entity.dart';
abstract class PanditHomeState {}

class PanditLoading extends PanditHomeState {}

class PanditError extends PanditHomeState {}

class PanditLoaded extends PanditHomeState {
  final List<PanditLeadEntity>? panditLeads;

  PanditLoaded({this.panditLeads});

  @override
  List<Object> get props => [panditLeads ?? []];
}
