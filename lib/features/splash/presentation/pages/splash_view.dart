import 'package:ecommerce_app/core/handler/auth_handler/auth_shared_pref_handler_imp.dart';
import 'package:ecommerce_app/core/routes_manager/routes.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();

    GetIt.I<AuthSharedPrefHandlerImp>().isAuthenticated().then(
      (isAuthenticated) {
        if (isAuthenticated) {
          Navigator.pushReplacementNamed(context, Routes.mainRoute);
        } else {
          Navigator.pushReplacementNamed(context, Routes.signInRoute);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/splash_background.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Image.asset("assets/images/logo.png"),
    );
  }
}
