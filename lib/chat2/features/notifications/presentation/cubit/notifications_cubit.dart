import 'package:sjdvs/chat2/features/notifications/domain/entities/notifications_entity.dart';
import 'package:sjdvs/chat2/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  final GetNotifications getNotifications;
  NotificationsCubit(this.getNotifications) : super(NotificationsInitial());
  Future<void> getNotificationsList() async {
    emit(NotificationsLoading());
    try {
      final data = await getNotifications.call();
      emit(NotificationsLoaded(notificationsEntity: data));
    } catch (e) {
      emit(NotificationsError());
    }
  }
}
