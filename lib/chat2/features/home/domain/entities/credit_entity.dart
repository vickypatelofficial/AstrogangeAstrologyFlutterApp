import 'package:equatable/equatable.dart';

class CreditEntity extends Equatable {
  final String? totalEarn;
  final List<CreditDataEntity?>? creditDataEntity;

  const CreditEntity({this.totalEarn, this.creditDataEntity});
  @override
  List<Object?> get props => [totalEarn, creditDataEntity];
}

class CreditDataEntity extends Equatable {
  final String? id;
  final String? amount;
  final DateTime? date;

  const CreditDataEntity({this.id, this.amount, this.date});
  @override
  List<Object?> get props => [id, amount, date];
}
