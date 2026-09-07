import 'package:ecommerce_app/core/di/app_di.dart';
import 'package:ecommerce_app/core/network/dio_api_client.dart';
import 'package:ecommerce_app/features/main_layout/home/data/data_source/category_data_source_interface.dart';
import 'package:ecommerce_app/features/main_layout/home/data/repository_imp/category_repo_imp.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/use_cases/get_categories_use_case.dart';

abstract class CategoryDi {
  static void setup() {
    getIt
      ..registerLazySingleton(
        () => RemoteCategoryDataSource(getIt<DioApiClient>()),
      )
      ..registerLazySingleton(
        () => CategoryRepoImp(getIt<RemoteCategoryDataSource>()),
      )
      ..registerLazySingleton(
        () => GetCategoriesUseCase(getIt<CategoryRepoImp>()),
      );
  }
}
