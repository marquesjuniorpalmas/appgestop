import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gestop/app/app_routes.dart';
import 'package:gestop/app/app_widget.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:gestop/firebase_options.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:gestop/app/core/utils/envied/env.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  tz.initializeTimeZones();
  tz.setLocalLocation(tz.getLocation('Europe/Lisbon'));

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  OneSignal.initialize(Env.appId);

  final appLinks = AppLinks();

  try {
    final initialUri = await appLinks.getInitialLink();
    if (initialUri != null) {
      String path = initialUri.toString();
      if (path.startsWith('gestop://')) {
        path = path.replaceFirst('gestop://', '/');
      }
      if (path.length > 1 && path.endsWith('/')) {
        path = path.substring(0, path.length - 1);
      }
      AppRoutes.initialDeepLinkRoute = path;
    }
  } catch (e) {
    debugPrint("Erro ao capturar initial link: $e");
  }

  appLinks.uriLinkStream.listen((uri) {
    String path = uri.toString();
    if (path.startsWith('gestop://')) {
      path = path.replaceFirst('gestop://', '/');
    }
    if (path.length > 1 && path.endsWith('/')) {
      path = path.substring(0, path.length - 1);
    }
    AppRoutes.route.go(path);
  });

  runApp(const AppWidget());
}
