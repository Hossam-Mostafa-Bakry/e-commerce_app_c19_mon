import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/network/api_interface.dart';
import 'package:ecommerce_app/core/network/end_points.dart';
import 'package:ecommerce_app/features/auth/data/data_source/auth_data_source_interface.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_up_request.dart';

class RemoteAuthDataSource implements AuthDataSourceInterface {
  final ApiInterface _apiInterface;

  RemoteAuthDataSource(this._apiInterface);

  @override
  Future<Response> signIn({
    required String email,
    required String password,
  }) async {

    /// call firebase Auth functions [signInWithEmailAndPassword]
    return await _apiInterface.post(
      EndPoints.signIn,
      body: {
        "email": email,
        "password": password,
      },
    );
  }

  @override
  Future<Response> signUp({required SignUpRequest data}) async {
    return await _apiInterface.post(EndPoints.signUp, body: data.toJson());
  }

  @override
  Future<Response> forgetPassword(
      {required String email, required String password}) async {
    // TODO: implement forgetPassword
    throw UnimplementedError();
  }
}
