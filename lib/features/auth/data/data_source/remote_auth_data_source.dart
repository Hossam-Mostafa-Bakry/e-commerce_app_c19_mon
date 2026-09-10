import 'package:ecommerce_app/features/auth/api/auth_api_retrofit_service.dart';
import 'package:ecommerce_app/features/auth/data/data_source/auth_data_source_interface.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_in_response.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_up_request.dart';

class RemoteAuthDataSource implements AuthDataSourceInterface {
  final AuthApiRetrofitService _authApiService;

  RemoteAuthDataSource(this._authApiService);

  @override
  Future<SignInResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await _authApiService.signIn({
      "email": email,
      "password": password,
    });
  }

  @override
  Future<SignInResponse> signUp({required SignUpRequest data}) async {
    return await _authApiService.signUp(data.toJson());
  }
}