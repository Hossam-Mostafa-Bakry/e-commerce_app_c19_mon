import 'package:bloc/bloc.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:ecommerce_app/core/di/app_di.dart';
import 'package:ecommerce_app/core/routes_manager/routes.dart';
import 'package:ecommerce_app/core/service/loading_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/handler/observer/bloc_observer.dart';
import 'core/routes_manager/route_generator.dart';

/// Clean Architecture [Arch Design Pattern]

/// Dependency Inversion Principle [SOILED PRINCIPLES]
///
/// 1- Retrofit [DIO, HTTP]
/// 2- Vibe Coding [Sign-In, Sign-Up]
///
/// search: voice, pagination, caching


/// 1- Prompt skills
/// 2- Vibe-Coding AI-Agent [AI Tools] [specKit]
/// 3- MCPs Server

/// 1- Role:
///   * your a senior flutter specialized on clean arch
///
/// 2- context
///   * your working on e-commerce app using restFull api
///   * clean architecture
///   * take category feature reference
///
/// 3- Task [error]:
///   * add favorite feature
///   * add search feature on the favorite page
///
/// 4- constraints [constitution]:
///   * follow the existing theme
///   * don't use new package

/// ------------------------------------------
/// setup AI-Agent [claude] [codex] [cursor] [Antigravity] [windsurf]
/// spec-kitAI-Agent [claude] [codex] [cursor] [Antigravity] [windsurf]
///
/// Rules

/// speckit-continuation
/// speckit-specify
/// speckit-clarify
/// speckit-plan
/// speckit-Checklist
/// speckit-tasks
/// speckit-analyze
/// speckit-implement

void main() {
  Bloc.observer = MyBlocObserver();
  AppDi.init();
  runApp(const MainApp());
  configLoading();
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: child,
        onGenerateRoute: RouteGenerator.getRoute,
        initialRoute: Routes.initialRoute,
        builder: EasyLoading.init(
          builder: BotToastInit(),
        ),
      ),
    );
  }
}
