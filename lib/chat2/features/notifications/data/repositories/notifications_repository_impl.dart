import 'package:sjdvs/chat2/config/services/dio_exceptions.dart';
import 'package:sjdvs/chat2/features/notifications/data/datasources/notifications_repository_source.dart';
import 'package:sjdvs/chat2/features/notifications/domain/entities/notifications_entity.dart';
import 'package:sjdvs/chat2/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:dio/dio.dart';
import 'package:fluttertoast/fluttertoast.dart';

class NotificationsRepositoryImpl extends NotificationsRepository {
  final NotificationsRepositorySource source;

  NotificationsRepositoryImpl({required this.source});
  @override
  Future<NotificationsEntity> getNotifications() async {
    try {
      return await source.getNotifications();
    } on DioError catch (e) {
      final error = DioExceptions.fromDioError(e).toString();
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);
      rethrow;
    }
  }
}
