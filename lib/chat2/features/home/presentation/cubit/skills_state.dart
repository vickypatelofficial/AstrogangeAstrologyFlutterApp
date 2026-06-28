

import 'package:sjdvs/chat2/features/home/data/models/astro_skills_mpdal.dart';

// Define SkillsState
abstract class SkillsState {}

class SkillsInitial extends SkillsState {}


class SkillsLoading extends SkillsState {}

class SkillsError extends SkillsState {}

class SkillsLoaded extends SkillsState {
  final AstroSkillsModal skills;

  SkillsLoaded({required this.skills});

  @override
  List<Object> get props => [];
}
