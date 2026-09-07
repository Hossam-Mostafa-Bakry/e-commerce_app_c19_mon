import 'package:dio/dio.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_up_request.dart';

abstract class AuthDataSourceInterface {
  Future<Response> signIn({required String email, required String password});

  Future<Response> signUp({required SignUpRequest data});

  Future<Response> forgetPassword(
      {required String email, required String password});
}
