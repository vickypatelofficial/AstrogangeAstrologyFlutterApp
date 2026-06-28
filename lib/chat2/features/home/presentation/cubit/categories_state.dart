import 'package:equatable/equatable.dart';
import 'package:sjdvs/chat2/features/home/data/models/astro_categories_modal.dart';

// Define the state for CategoriesCubit
abstract class CategoriesState extends Equatable {
  const CategoriesState();

  @override
  List<Object> get props => [];
}

// State when categories are loading
class CategoriesLoading extends CategoriesState {}

class CategoriesError extends CategoriesState {}

class CategoriesLoaded extends CategoriesState {
  final AstroCategoriesModel categories;

  CategoriesLoaded({required this.categories});

  @override
  List<Object> get props => [];
}
