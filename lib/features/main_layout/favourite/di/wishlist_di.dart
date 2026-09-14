import 'package:ecommerce_app/core/di/app_di.dart';
import 'package:ecommerce_app/core/network/dio_api_client.dart';
import 'package:ecommerce_app/features/main_layout/favourite/api/wishlist_api_service.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/data_source/wishlist_data_source.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/repositories_imp/wishlist_repo_imp.dart';
import 'package:ecommerce_app/features/main_layout/favourite/domain/use_cases/add_to_wishlist_use_case.dart';
import 'package:ecommerce_app/features/main_layout/favourite/domain/use_cases/get_wishlist_use_case.dart';
import 'package:ecommerce_app/features/main_layout/favourite/domain/use_cases/remove_from_wishlist_use_case.dart';

abstract class WishlistDi {
  static void setup() {
    getIt
      ..registerLazySingleton(
        () => WishlistApiService(getIt<DioApiClient>().dio),
      )
      ..registerLazySingleton(
        () => RemoteWishlistDataSource(getIt<WishlistApiService>()),
      )
      ..registerLazySingleton(
        () => WishlistRepoImp(getIt<RemoteWishlistDataSource>()),
      )
      ..registerLazySingleton(
        () => GetWishlistUseCase(getIt<WishlistRepoImp>()),
      )
      ..registerLazySingleton(
        () => AddToWishlistUseCase(getIt<WishlistRepoImp>()),
      )
      ..registerLazySingleton(
        () => RemoveFromWishlistUseCase(getIt<WishlistRepoImp>()),
      );
  }
}
