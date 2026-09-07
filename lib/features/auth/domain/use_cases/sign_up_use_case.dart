import 'package:ecommerce_app/core/network/api_result.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_up_request.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repositories.dart';

class SignUpUseCase {
  /// DI
  final AuthRepositories _authRepositories;

  SignUpUseCase(this._authRepositories);

  Future<ApiResult<bool>> execute({required SignUpRequest data}) async {
    return await _authRepositories.signUp(data: data);
  }
}
