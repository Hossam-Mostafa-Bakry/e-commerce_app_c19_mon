import 'package:ecommerce_app/core/routes_manager/routes.dart';
import 'package:ecommerce_app/features/auth/presentation/manager/auth_bloc.dart';
import 'package:ecommerce_app/features/main_layout/home/presentation/manager/category_bloc.dart';
import 'package:ecommerce_app/features/main_layout/favourite/presentation/manager/wishlist_bloc.dart';
import 'package:ecommerce_app/features/auth/presentation/pages/sign_in_screen.dart';
import 'package:ecommerce_app/features/auth/presentation/pages/sign_up_screen.dart';
import 'package:ecommerce_app/features/cart/screens/cart_screen.dart';
import 'package:ecommerce_app/features/main_layout/main_layout.dart';
import 'package:ecommerce_app/features/product_details/presentation/screen/product_details.dart';
import 'package:ecommerce_app/features/products_screen/presentation/screens/products_screen.dart';
import 'package:ecommerce_app/features/splash/presentation/pages/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RouteGenerator {
  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.initialRoute:
        return MaterialPageRoute(builder: (_) => const SplashView());
      case Routes.cartRoute:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case Routes.mainRoute:
        return MaterialPageRoute(
            builder: (_) => MultiBlocProvider(
                  providers: [
                    BlocProvider(
                      create: (context) =>
                          CategoryBloc()..add(GetCategoriesEvent()),
                    ),
                    BlocProvider(
                      create: (context) =>
                          WishlistBloc()..add(GetWishlistEvent()),
                    ),
                  ],
                  child: const MainLayout(),
                ));

      case Routes.productsScreenRoute:
        return MaterialPageRoute(builder: (_) => const ProductsScreen());

      case Routes.productDetails:
        final args = settings.arguments as Map<String, dynamic>;
        final productId = args['productId'] as String?;
        final wishlistBloc = args['wishlistBloc'] as WishlistBloc;
        return MaterialPageRoute(
            builder: (_) => BlocProvider.value(
                  value: wishlistBloc,
                  child: ProductDetails(productId: productId),
                ));

      case Routes.signInRoute:
        return MaterialPageRoute(
            builder: (_) => BlocProvider<AuthBloc>(
                  create: (context) => AuthBloc(),
                  child: const SignInScreen(),
                ));

      case Routes.signUpRoute:
        return MaterialPageRoute(
            builder: (_) => BlocProvider<AuthBloc>(
                  create: (context) => AuthBloc(),
                  child: const SignUpScreen(),
                ));
      default:
        return unDefinedRoute();
    }
  }

  static Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(
          title: const Text('No Route Found'),
        ),
        body: const Center(child: Text('No Route Found')),
      ),
    );
  }
}
