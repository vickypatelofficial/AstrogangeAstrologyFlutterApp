part of 'auth_cubit.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoaded extends AuthState {}

class Authenticated extends AuthState {
  final UserEntity user;
  const Authenticated(this.user);
}

class AuthLogin extends AuthState {
  final bool user;
  const AuthLogin(this.user);
}

class AuthOtpSent extends AuthState {
  const AuthOtpSent();
}

class AuthError extends AuthState {}

class VersionFound extends AuthState{
  final bool showDialog;
  VersionFound(this.showDialog);
}
