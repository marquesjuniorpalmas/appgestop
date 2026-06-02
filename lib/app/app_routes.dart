import 'package:gest_top/app/core/utils/navigator/navigator_global.dart';
import 'package:go_router/go_router.dart';

sealed class AppRoutes {
  static final GoRouter route = GoRouter(
    navigatorKey: NavigatorGlobal.navigatorKey,
    routes: [],
  );
}
