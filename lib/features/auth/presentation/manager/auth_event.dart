part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();
}

class SignInEvent extends AuthEvent {
  final String email;
  final String password;

  const SignInEvent({required this.email, required this.password});

  @override
  List<Object?> get props => [];
}

class SignUpEvent extends AuthEvent {
  final SignUpRequest data;

  const SignUpEvent({required this.data});

  @override
  List<Object?> get props => [];
}

/// UI --> Bloc
