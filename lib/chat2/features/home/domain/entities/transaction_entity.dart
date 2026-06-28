import 'package:equatable/equatable.dart';

class TransactionEntity extends Equatable {
  final String? balance;
  final List<TransactionDataEntity>? transactionData;

  const TransactionEntity({this.balance, this.transactionData});

  @override
  List<Object?> get props => [balance, transactionData];
}

class TransactionDataEntity extends Equatable {
  final String? id, title, type, amount, time,userName;
  final DateTime? createdate;

  const TransactionDataEntity(
      {this.id,
      this.title,
      this.type,
      this.amount,
      this.time,
      this.userName,
      this.createdate});

  @override
  List<Object?> get props => [id, title, type, amount, time,userName, createdate];
}
