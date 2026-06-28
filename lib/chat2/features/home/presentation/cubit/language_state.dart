// Define LanguageState
import 'package:sjdvs/chat2/features/home/data/models/language_modal.dart';

abstract class LanguageState {}

class LanguageInitial extends LanguageState {}

class LanguagesLoading extends LanguageState {}

class LanguagesError extends LanguageState {}

class LanguagesLoaded extends LanguageState {
  final LanguageModel languages;

  LanguagesLoaded({required this.languages});

  @override
  List<Object> get props => [];
}
