import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:gestop/app/app_bindings.dart';
import 'package:gestop/app/app_routes.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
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
          title: TextConstant.appName.toUpperCase(),
          theme: theme,
          debugShowCheckedModeBanner: false,
          routerConfig: AppRoutes.route,
          locale: const Locale('pt', 'PT'),
          supportedLocales: const [Locale('pt', 'PT'), Locale('pt', 'BR')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
        );
      },
    );
  }
}
