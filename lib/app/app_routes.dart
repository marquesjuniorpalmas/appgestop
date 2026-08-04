import 'package:gestop/app/core/utils/navigator/navigator_global.dart';
import 'package:gestop/app/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:gestop/app/features/auth/presentation/pages/login_page.dart';
import 'package:gestop/app/features/auth/presentation/pages/register_page.dart';
import 'package:gestop/app/features/auth/presentation/pages/reset_password_page.dart';
import 'package:gestop/app/features/auth/presentation/pages/splash_page.dart';
import 'package:gestop/app/features/auth/presentation/pages/verify_otp_page.dart';
import 'package:gestop/app/features/home/presentation/pages/document_page.dart';
import 'package:gestop/app/features/home/presentation/pages/register_document_page.dart';
import 'package:gestop/app/features/home/presentation/pages/home_page.dart';
import 'package:gestop/app/features/home/presentation/pages/notification_page.dart';
import 'package:go_router/go_router.dart';

sealed class AppRoutes {
  static final GoRouter route = GoRouter(
    navigatorKey: NavigatorGlobal.navigatorKey,
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashPage()),
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(path: '/register', builder: (context, state) => const RegisterPage()),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/verify-opt',
        builder: (context, state) =>
            VerifyOtpPage(email: state.extra as String?),
      ),
      GoRoute(
        path: '/reset-password',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return ResetPasswordPage(
            email: extra?['email'] as String?,
            code: extra?['code'] as String?,
          );
        },
      ),
      GoRoute(path: '/home', builder: (context, state) => const HomePage()),
      GoRoute(
        path: '/notification',
        builder: (context, state) => const NotificationPage(),
      ),
      GoRoute(
        path: '/document',
        builder: (context, state) => const DocumentPage(),
      ),
      GoRoute(
        path: '/document/register',
        builder: (context, state) => const RegisterDocumentPage(),
      ),
    ],
  );
}
