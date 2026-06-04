import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gestop/app/core/controllers/auth/auth_controller.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/services/client/client_service_impl.dart';
import 'package:gestop/app/core/services/local/local_storage_service.dart';
import 'package:gestop/app/core/services/local/local_storage_service_impl.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/services/messages/result_message_service_impl.dart';
import 'package:gestop/app/core/utils/navigator/navigator_global.dart';
import 'package:gestop/app/features/auth/data/repositories/user_repository_impl.dart';
import 'package:gestop/app/features/auth/domain/repositories/user_repository.dart';
import 'package:gestop/app/features/auth/presentation/viewmodels/user_viewmodel.dart';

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

    Bind.singleton<UserRepository>(
      (i) => UserRepositoryImpl(clientService: i()),
    ),

    Bind.singleton(
      (i) => UserViewmodel(
        userRepository: i(),
        localStorageService: i(),
        resultMessageService: i(),
      ),
    ),
    Bind.singleton((i) => AuthController(userViewmodel: i())),
  ];
}
