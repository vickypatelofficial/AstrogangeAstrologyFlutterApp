import 'package:bloc/bloc.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_pandit_booking_lead_usercase.dart';
import 'pandit_home_state.dart';

class PanditHomeCubit extends Cubit<PanditHomeState> {
  final GetPanditBookingLeadListUseCase getPanditLeadUseCase;

  PanditHomeCubit({required this.getPanditLeadUseCase}) : super(PanditLoading());

  Future<void> getPanditLeads(String pincode) async {
    print('========pandit lead===========');
    print(pincode);
    try {
      emit(PanditLoading());

      final data = await getPanditLeadUseCase.call(pincode);

      if (data?.isNotEmpty ?? false) {
        emit(PanditLoaded(panditLeads: data));
      } else {
        emit(PanditError());
      }
    } catch (e) {
      emit(PanditError());
    }
  }
}
