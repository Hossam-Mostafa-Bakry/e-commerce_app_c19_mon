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
    /// Call Data Source
    /// Response
    /// Success or Error
    ///
    // dartz Either<Left, Right>

    try {
      final response =
          await _authDataSource.signIn(email: email, password: password);

      if (response.statusCode == 200) {

        GetIt.I<AuthSharedPrefHandlerImp>().saveToken(response.data['token']);
        return ApiResult.success(data: true);
      } else {
        final exception = ServerFailure(
          statusCode: response.statusCode.toString(),
          message: response.data['message'],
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
    /// Call Data Source
    /// Response
    /// Success or Error
    ///
    // dartz Either<Left, Right>

    try {
      final response = await _authDataSource.signUp(data: data);

      if (response.statusCode == 201) {
        return ApiResult.success(data: true);
      } else {
        final exception = ServerFailure(
          statusCode: response.statusCode.toString(),
          message: response.data['message'],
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
