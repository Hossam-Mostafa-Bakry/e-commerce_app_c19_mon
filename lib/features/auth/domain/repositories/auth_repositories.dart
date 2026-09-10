import 'package:ecommerce_app/core/network/api_result.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_up_request.dart';

abstract class AuthRepositories {
  Future<ApiResult<bool>> signIn(
      {required String email, required String password});

  Future<ApiResult<bool>> signUp({required SignUpRequest data});
}


///       presentation | Repository | Data