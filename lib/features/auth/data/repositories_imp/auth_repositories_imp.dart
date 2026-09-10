import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/failures/server_failure.dart';
import 'package:ecommerce_app/core/handler/auth_handler/auth_shared_pref_handler_imp.dart';
import 'package:ecommerce_app/core/network/api_result.dart';
import 'package:ecommerce_app/features/auth/data/data_source/auth_data_source_interface.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_up_request.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repositories.dart';
import 'package:get_it/get_it.dart';

class AuthRepositoriesImp implements AuthRepositories {
  final AuthDataSourceInterface _authDataSource;

  AuthRepositoriesImp(this._authDataSource);

  @override
  Future<ApiResult<bool>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response =
          await _authDataSource.signIn(email: email, password: password);

      if (response.token != null) {
        GetIt.I<AuthSharedPrefHandlerImp>().saveToken(response.token!);
        return ApiResult.success(data: true);
      } else {
        final exception = ServerFailure(
          statusCode: '401',
          message: response.message ?? 'Sign in failed',
        );

        return ApiResult.failure(exception: exception);
      }
    } on DioException catch (error) {
      final exception = ServerFailure(
        statusCode: error.response!.statusCode.toString(),
        message: error.response!.data['message'],
      );

      return ApiResult.failure(exception: exception);
    }
  }

  @override
  Future<ApiResult<bool>> signUp({required SignUpRequest data}) async {
    try {
      final response = await _authDataSource.signUp(data: data);

      if (response.message == 'success') {
        return ApiResult.success(data: true);
      } else {
        final exception = ServerFailure(
          statusCode: '400',
          message: response.message ?? 'Sign up failed',
        );

        return ApiResult.failure(exception: exception);
      }
    } on DioException catch (error) {
      final exception = ServerFailure(
        statusCode: error.response!.statusCode.toString(),
        message: error.response!.data['message'],
      );

      return ApiResult.failure(exception: exception);
    }
  }
}
