import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:gest_top/app/app_bindings.dart';
import 'package:gest_top/app/app_routes.dart';
import 'package:uikit/uikit.dart';

class AppWidget extends StatelessWidget {

  const AppWidget({ super.key });

   @override
   Widget build(BuildContext context) {
       return FlutterGetIt(
      bindings: AppBindings(),
      modules: [],
      builder: (context, routes, flutterGetItNavObserver) {
        return MaterialApp.router(
          title: 'GestTop',
          theme: theme,
          debugShowCheckedModeBanner: false,
          routerConfig: AppRoutes.route,
        );
      },
    );
  }
}