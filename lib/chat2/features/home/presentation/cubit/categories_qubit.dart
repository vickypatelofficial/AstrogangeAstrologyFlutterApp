import 'package:bloc/bloc.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_categories_usecase.dart';

// Import the state classes
import 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {

  final GetCategoriesUseCase? getCategoriesUseCase;
  CategoriesCubit(this.getCategoriesUseCase) : super(CategoriesLoading());

 Future<void> getCategories() async {
  try {
    emit(CategoriesLoading());
    final data = await getCategoriesUseCase?.call();
   
    if (data != null) {
      emit(CategoriesLoaded(categories: data));
    } else {
      emit(CategoriesError());
    }
  } catch (e) {
    emit(CategoriesError());
    rethrow;
  }
}
}
