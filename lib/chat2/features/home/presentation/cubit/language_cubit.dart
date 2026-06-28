import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sjdvs/chat2/config/utils/custom_logger.dart';
import 'package:sjdvs/chat2/di.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_language_usecase.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
    final GetLanguagesUseCase? getLanguagesUseCase;
  LanguageCubit(this.getLanguagesUseCase) : super(LanguageInitial());

 Future<void> getLanguages() async {
  try {
    emit(LanguagesLoading());
    final data = await getLanguagesUseCase?.call();
   
    if (data != null) {
      emit(LanguagesLoaded(languages: data));
    } else {
      emit(LanguagesError());
    }
  } catch (e) {
    emit(LanguagesError());
    rethrow;
  }
}

}