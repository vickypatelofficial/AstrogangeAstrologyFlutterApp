part of 'notifications_cubit.dart';

abstract class NotificationsState extends Equatable {
  const NotificationsState();

  @override
  List<Object> get props => [];
}

class NotificationsInitial extends NotificationsState {}

class NotificationsLoading extends NotificationsState {}

class NotificationsError extends NotificationsState {}

class NotificationsLoaded extends NotificationsState {
  final NotificationsEntity notificationsEntity;

  NotificationsLoaded({required this.notificationsEntity});
}
