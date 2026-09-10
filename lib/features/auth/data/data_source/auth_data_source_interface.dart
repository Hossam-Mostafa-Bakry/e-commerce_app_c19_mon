import 'package:ecommerce_app/features/auth/domain/entities/sign_in_response.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_up_request.dart';

abstract class AuthDataSourceInterface {
  Future<SignInResponse> signIn(
      {required String email, required String password});

  Future<SignInResponse> signUp({required SignUpRequest data});
}