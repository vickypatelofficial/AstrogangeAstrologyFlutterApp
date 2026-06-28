import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:equatable/equatable.dart';

abstract class BalanceState extends Equatable {
  const BalanceState();
  @override
  List<Object> get props => [];
}

class BalanceInitital extends BalanceState {}

class BalanceLoading extends BalanceState {}

class BalanceError extends BalanceState {}

class BalanceLoaded extends BalanceState {
  final UserEntity balance;
  const BalanceLoaded(this.balance);
}
