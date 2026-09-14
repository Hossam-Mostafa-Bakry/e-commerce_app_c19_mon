import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/handler/auth_handler/auth_shared_pref_handler_imp.dart';
import 'package:ecommerce_app/core/network/api_constants.dart';
import 'package:ecommerce_app/core/network/api_interface.dart';
import 'package:ecommerce_app/core/network/api_logs_interceptors.dart';
import 'package:get_it/get_it.dart';


/// skills
/// Design Pattern
/// SOLID
/// Arch Pattern
/// AI Tools
/// Android and iOS
/// Security

class DioApiClient implements ApiInterface {

  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseURL,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );

  DioApiClient() {
    _interceptors();
  }

  void _interceptors() {
    dio.interceptors.addAll([
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) async {
          final authHandler = GetIt.I<AuthSharedPrefHandlerImp>();
          final token = await authHandler.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['token'] = token;
          }
          return handler.next(options);
        },
        onResponse: (Response response, ResponseInterceptorHandler handler) {
          // Do something with response data.
          // If you want to reject the request with a error message,
          // you can reject a `DioException` object using `handler.reject(dioError)`.
          return handler.next(response);
        },
        onError: (DioException error, ErrorInterceptorHandler handler) {
          // Do something with response error.
          // If you want to resolve the request with some custom data,
          // you can resolve a `Response` object using `handler.resolve(response)`.

          if (error.response!.statusCode == 401) {
            // Handle unauthorized error, maybe refresh token or redirect to login
          }
          return handler.next(error);
        },
      ),
      ApiLogsInterceptor(),
    ]);
  }

  @override
  Future<dynamic> delete(String endpoint,
      {Map<String, dynamic>? queryParameters}) async {
    return await dio.delete(
      endpoint,
      queryParameters: queryParameters,
    );
  }

  @override
  Future<dynamic> get(String endpoint,
      {Map<String, dynamic>? queryParameters}) async {
    return await dio.get(endpoint, queryParameters: queryParameters);
  }

  @override
  Future<dynamic> patch(String endpoint,
      {Map<String, dynamic>? body,
      Map<String, dynamic>? queryParameters}) async {
    return await dio.patch(
      endpoint,
      data: body,
      queryParameters: queryParameters,
    );
  }

  @override
  Future<dynamic> post(String endpoint,
      {Map<String, dynamic>? body,
      Map<String, dynamic>? queryParameters}) async {
    return await dio.post(
      endpoint,
      data: body,
      queryParameters: queryParameters,
    );
  }

  @override
  Future<dynamic> put(String endpoint,
      {Map<String, dynamic>? body,
      Map<String, dynamic>? queryParameters}) async {
    return await dio.put(
      endpoint,
      data: body,
      queryParameters: queryParameters,
    );
  }
}
