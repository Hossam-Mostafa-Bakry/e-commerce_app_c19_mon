import 'package:ecommerce_app/core/di/app_di.dart';
import 'package:ecommerce_app/core/network/dio_api_client.dart';
import 'package:ecommerce_app/features/auth/api/auth_api_retrofit_service.dart';
import 'package:ecommerce_app/features/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:ecommerce_app/features/auth/domain/use_cases/sign_up_use_case.dart';
import 'package:ecommerce_app/features/auth/data/data_source/remote_auth_data_source.dart';
import 'package:ecommerce_app/features/auth/data/repositories_imp/auth_repositories_imp.dart';

class AuthDi {
  static void setup() {
    getIt
      ..registerLazySingleton(
        () => AuthApiRetrofitService(getIt<DioApiClient>().dio),
      )
      ..registerLazySingleton(
        () => RemoteAuthDataSource(getIt<AuthApiRetrofitService>()),
      )
      ..registerLazySingleton(
        () => AuthRepositoriesImp(getIt<RemoteAuthDataSource>()),
      )
      ..registerLazySingleton(
        () => SignUpUseCase(getIt<AuthRepositoriesImp>()),
      )
      ..registerLazySingleton(
        () => SignInUseCase(getIt<AuthRepositoriesImp>()),
      );
  }
}
