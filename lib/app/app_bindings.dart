import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gestop/app/core/controllers/auth/auth_controller.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/services/client/client_service_impl.dart';
import 'package:gestop/app/core/services/local/local_storage_service.dart';
import 'package:gestop/app/core/services/local/local_storage_service_impl.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/services/messages/result_message_service_impl.dart';
import 'package:gestop/app/core/utils/navigator/navigator_global.dart';
import 'package:gestop/app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:gestop/app/features/auth/domain/repositories/auth_repository.dart';
import 'package:gestop/app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:gestop/app/features/home/data/repositories/user_repository_impl.dart';
import 'package:gestop/app/features/home/domain/repository/user_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/user_viewmodel.dart';

class AppBindings extends ApplicationBindings {
  @override
  List<Bind<Object>> bindings() => [
    Bind.singleton<LocalStorageService>(
      (i) => LocalStorageServiceImpl(storage: const FlutterSecureStorage()),
    ),
    Bind.singleton<ResultMessageService>(
      (i) =>
          ResultMessageServiceImpl(navigatorKey: NavigatorGlobal.navigatorKey),
    ),
    Bind.singleton<ClientService>((i) => ClientServiceImpl(i())),

    Bind.singleton<AuthRepository>(
      (i) => AuthRepositoryImpl(clientService: i()),
    ),

    Bind.singleton<UserRepository>(
      (i) => UserRepositoryImpl(clientService: i()),
    ),

    Bind.singleton(
      (i) => AuthViewmodel(
        authRepository: i(),
        localStorageService: i(),
        resultMessageService: i(),
      ),
    ),

    Bind.lazySingleton(
      (i) => UserViewmodel(userRepository: i(), resultMessageService: i()),
    ),

    Bind.singleton((i) => AuthController(authViewmodel: i())),
    Bind.lazySingleton((i) => UserController(userViewmodel: i())),
  ];
}
