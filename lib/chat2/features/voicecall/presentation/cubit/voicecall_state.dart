import 'package:equatable/equatable.dart';

abstract class VoiceCallerState extends Equatable {}

class VoiceCallerInitial extends VoiceCallerState {
  @override
  List<Object?> get props => ['VoiceCallerInitial'];
}
