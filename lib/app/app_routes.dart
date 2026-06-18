import 'package:gestop/app/core/utils/navigator/navigator_global.dart';
import 'package:gestop/app/features/auth/presentation/pages/login_page.dart';
import 'package:gestop/app/features/auth/presentation/pages/splash_page.dart';
import 'package:gestop/app/features/home/presentation/pages/document_page.dart';
import 'package:gestop/app/features/home/presentation/pages/home_page.dart';
import 'package:gestop/app/features/home/presentation/pages/notification_page.dart';
import 'package:go_router/go_router.dart';

sealed class AppRoutes {
  static final GoRouter route = GoRouter(
    navigatorKey: NavigatorGlobal.navigatorKey,
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashPage()),
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(path: '/home', builder: (context, state) => const HomePage()),
      GoRoute(
        path: '/notification',
        builder: (context, state) => const NotificationPage(),
      ),
      GoRoute(
        path: '/document',
        builder: (context, state) => const DocumentPage(),
      ),
    ],
  );
}
