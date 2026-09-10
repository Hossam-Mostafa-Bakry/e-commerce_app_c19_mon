import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/network/end_points.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_in_response.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_api_retrofit_service.g.dart';




@RestApi()
abstract class AuthApiRetrofitService {
  /// Initialize Retrofit auth-class

  factory AuthApiRetrofitService(Dio dio) = _AuthApiRetrofitService;

  /// return || body
  ///

  @POST(EndPoints.signIn)
  Future<SignInResponse> signIn(@Body() Map<String, dynamic> body);


  @POST(EndPoints.signUp)
  Future<SignInResponse> signUp(@Body() Map<String, dynamic> body);
}
