import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gestop/app/app_widget.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:gestop/firebase_options.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:gestop/app/core/utils/envied/env.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  OneSignal.initialize(Env.appId);

  runApp(const AppWidget());
}
