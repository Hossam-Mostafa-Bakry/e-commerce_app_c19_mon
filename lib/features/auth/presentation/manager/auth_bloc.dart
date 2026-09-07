import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/core/network/api_result.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_up_request.dart';
import 'package:ecommerce_app/features/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:ecommerce_app/features/auth/domain/use_cases/sign_up_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:get_it/get_it.dart';

part 'auth_event.dart';
part 'auth_state.dart';

/// bloc parent
/// states and events
///
/// 1- create bloc
/// 2- add event
///

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<SignInEvent>(_onSignInEvent);
    on<SignUpEvent>(_onSignUpEvent);
  }

  FutureOr<void> _onSignInEvent(
    SignInEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await GetIt.I<SignInUseCase>().execute(
      email: event.email,
      password: event.password,
    );

    switch (result) {
      case SuccessRequest():
        emit(AuthSuccess());
      case FailureRequest():
        emit(AuthError(result.exception.message!));
    }
  }

  FutureOr<void> _onSignUpEvent(
    SignUpEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await GetIt.I<SignUpUseCase>().execute(data: event.data);

    switch (result) {
      case SuccessRequest():
        emit(AuthSuccess());
      case FailureRequest():
        emit(AuthError(result.exception.message!));
    }
  }
}
