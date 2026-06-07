import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:gestop/app/app_bindings.dart';
import 'package:gestop/app/app_routes.dart';
import 'package:gestop/app/features/auth/auth_module.dart';
import 'package:gestop/app/features/home/home_module.dart';
import 'package:uikit/uikit.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return FlutterGetIt(
      bindings: AppBindings(),
      modules: [AuthModule(), HomeModule()],
      builder: (context, routes, flutterGetItNavObserver) {
        return MaterialApp.router(
          title: 'GESTOP',
          theme: theme,
          debugShowCheckedModeBanner: false,
          routerConfig: AppRoutes.route,
        );
      },
    );
  }
}
