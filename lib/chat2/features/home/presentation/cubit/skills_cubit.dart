import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sjdvs/chat2/config/utils/custom_logger.dart';
import 'package:sjdvs/chat2/di.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_skills_usecase.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/skills_state.dart';

class SkillsCubit extends Cubit<SkillsState> {
  final GetSkillsUseCase? getSkillsUseCase;
  SkillsCubit(this.getSkillsUseCase) : super(SkillsInitial());

  Future<void> getSkills() async {
    try {
      emit(SkillsLoading());
      final data = await getSkillsUseCase?.call();
     
      if (data != null) {
        
        emit(SkillsLoaded(skills: data));
      } else {
        emit(SkillsError());
      }
    } catch (e) {
      emit(SkillsError());
      rethrow;
    }
  }
}
