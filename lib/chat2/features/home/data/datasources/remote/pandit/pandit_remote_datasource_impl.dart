import 'dart:convert';

import 'package:sjdvs/chat2/config/services/dio_exceptions.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/features/home/data/datasources/remote/pandit/pandit_remote_datasource.dart';
import 'package:sjdvs/chat2/features/home/data/models/pandit_booking_lead_model.dart';
import 'package:sjdvs/chat2/features/home/data/models/transaction_model.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/pandit_lead_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/transaction_entity.dart';
import 'package:dio/dio.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sjdvs/utils/constents.dart' as cons;

import '../../../../../../config/services/api_client.dart';

class PanditRemoteDataSourceImpl implements PanditRemoteDataSource {
  final api = API();

  @override
  Future<List<PanditLeadEntity>> getPanditLeads(String pincode) async {
    try {
      String url = "pandit/pandit_booking_leads";
      print('url===== $url');
      final response = await api.getDio.post(url,
          data: {'pincode': pincode},
          options: Options(headers: {
            "authorization": "Bearer ${cons.Constants.box.read("access_token")}"
          }));
      print('=========hi=========');
      print(response.statusCode);
      print(response.data);

      final result = panditBookingLeadModelFromJson(jsonEncode(response.data));

      final panditBookingLeadData = result.data
          ?.map((datum) => PanditLeadEntity(
                id: datum.id.toString(),
                pujaType: datum.pujaType ?? "",
                pujaMode: datum.pujaMode ?? "",
                name: datum.name ?? "",
                location: datum.location ?? "",
                phone: datum.phone ?? "",
                email: datum.email,
                isPujaSamagri: datum.isPujaSamagri ?? "",
                date: datum.date ?? "",
                time: datum.time ?? "",
                pincode: datum.pincode ?? "",
              ))
          .toList();

      return panditBookingLeadData ?? [];
    } on DioError catch (e, s) {
      final error = DioExceptions.fromDioError(e).toString();
      print('=========error======');
      print(s.toString());
      Fluttertoast.showToast(msg: error, toastLength: Toast.LENGTH_LONG);

      rethrow;
    }
  }
}
