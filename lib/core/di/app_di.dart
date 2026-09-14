import 'package:ecommerce_app/core/handler/auth_handler/auth_shared_pref_handler_imp.dart';
import 'package:ecommerce_app/core/network/dio_api_client.dart';
import 'package:ecommerce_app/features/auth/di/auth_di.dart';
import 'package:ecommerce_app/features/main_layout/favourite/di/wishlist_di.dart';
import 'package:ecommerce_app/features/main_layout/home/di/category_di.dart';
import 'package:get_it/get_it.dart';

var getIt = GetIt.instance;

class AppDi {
  static void init() {
    getIt.registerLazySingleton(
      () => AuthSharedPrefHandlerImp(),
    );

    getIt.registerLazySingleton(
      () => DioApiClient(),
    );

    AuthDi.setup();
    CategoryDi.setup();
    WishlistDi.setup();
  }
}
