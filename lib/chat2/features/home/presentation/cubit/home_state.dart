part of 'home_cubit.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<AstrologerEntity?>? astrologers;
                      
  const HomeLoaded({
    this.astrologers,
  });
}

class AstrologerLoading extends HomeState {}

class AstrologerError extends HomeState {}

class AstrologerLoaded extends HomeState {
  final AstrologerEntity? astrologer;

  const AstrologerLoaded({
    this.astrologer,
  });
}

class TransactionLoaded extends HomeState {
  final TransactionEntity? transactionEntity;

  TransactionLoaded(this.transactionEntity);
}

class CreditLoaded extends HomeState {
  final CreditEntity? creditEntity;

  CreditLoaded(this.creditEntity);
}

class HomeError extends HomeState {}

class SearchInitial extends HomeState {}

class SearchLoading extends HomeState {}

class SearchError extends HomeState {}

class SearchLoaded extends HomeState {
  final List<AstrologerEntity?>? searchedAstrologers;

  const SearchLoaded({
    this.searchedAstrologers,
  });
}









class UpdateProfileInitial extends HomeState {}

class UpdateProfileLoading extends HomeState {}

class UpdateProfileError extends HomeState {}

class UpdateProfileLoaded extends HomeState {
  final UserEntity updatedUser;

  UpdateProfileLoaded({required this.updatedUser});
}
