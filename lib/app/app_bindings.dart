import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gestop/app/core/controllers/auth/auth_controller.dart';
import 'package:gestop/app/core/controllers/select_input/select_input_controller.dart';
import 'package:gestop/app/core/controllers/upload/local_upload_controller.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/services/client/client_service_impl.dart';
import 'package:gestop/app/core/services/local/local_storage_service.dart';
import 'package:gestop/app/core/services/local/local_storage_service_impl.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/services/messages/result_message_service_impl.dart';
import 'package:gestop/app/core/services/notification/notification_service.dart';
import 'package:gestop/app/core/services/notification/notification_service_impl.dart';
import 'package:gestop/app/core/utils/navigator/navigator_global.dart';
import 'package:gestop/app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:gestop/app/features/auth/data/repositories/password_reset_repository_impl.dart';
import 'package:gestop/app/features/auth/domain/repositories/auth_repository.dart';
import 'package:gestop/app/features/auth/domain/repositories/password_reset_repository.dart';
import 'package:gestop/app/features/auth/presentation/controllers/reset_password/reset_password_controller.dart';
import 'package:gestop/app/features/auth/presentation/viewmodels/auth/auth_viewmodel.dart';
import 'package:gestop/app/features/auth/presentation/viewmodels/password_reset/password_reset_viewmodel.dart';
import 'package:gestop/app/features/home/data/repositories/categoria_tipo_documento_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/notificacao_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/pessoa_documento_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/tipo_documento_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/user_repository_impl.dart';
import 'package:gestop/app/features/home/domain/repository/categoria_tipo_documento_repository.dart';
import 'package:gestop/app/features/home/domain/repository/notificacao_repository.dart';
import 'package:gestop/app/features/home/domain/repository/pessoa_documento_repository.dart';
import 'package:gestop/app/features/home/domain/repository/tipo_documento_repository.dart';
import 'package:gestop/app/features/home/domain/repository/user_repository.dart';
import 'package:gestop/app/core/controllers/notificacao/notificacao_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/categoria_tipo_documento/categoria_tipo_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/pessoa_documento/pessoa_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/tipo_documento/tipo_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/categoria_tipo_documento/categoria_tipo_documento_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/notificacao/notificacao_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/pessoa_documento/pessoa_documento_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/tipo_documento/tipo_documento_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/user/user_viewmodel.dart';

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

    Bind.lazySingleton<UserRepository>(
      (i) => UserRepositoryImpl(clientService: i()),
    ),

    Bind.lazySingleton<PessoaDocumentoRepository>(
      (i) => PessoaDocumentoRepositoryImpl(clientService: i()),
    ),

    Bind.lazySingleton<NotificacaoRepository>(
      (i) => NotificacaoRepositoryImpl(clientService: i()),
    ),

    Bind.lazySingleton<CategoriaTipoDocumentoRepository>(
      (i) => CategoriaTipoDocumentoRepositoryImpl(clientService: i()),
    ),

    Bind.lazySingleton<TipoDocumentoRepository>(
      (i) => TipoDocumentoRepositoryImpl(clientService: i()),
    ),

    Bind.lazySingleton<PasswordResetRepository>(
      (i) => PasswordResetRepositoryImpl(clientService: i()),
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

    Bind.lazySingleton(
      (i) => PessoaDocumentoViewmodel(
        pessoaDocumentoRepository: i(),
        resultMessageService: i(),
      ),
    ),

    Bind.lazySingleton(
      (i) => NotificacaoViewmodel(
        notificacaoRepository: i(),
        resultMessageService: i(),
      ),
    ),

    Bind.lazySingleton(
      (i) => CategoriaTipoDocumentoViewmodel(
        categoriaTipoDocumentoRepository: i(),
        resultMessageService: i(),
      ),
    ),

    Bind.lazySingleton(
      (i) => TipoDocumentoViewmodel(
        tipoDocumentoRepository: i(),
        resultMessageService: i(),
      ),
    ),

    Bind.lazySingleton(
      (i) => PasswordResetViewmodel(
        passwordResetRepository: i(),
        localStorageService: i(),
        resultMessageService: i(),
      ),
    ),

    Bind.lazySingleton<NotificationService>((i) => NotificationServiceImpl()),

    Bind.singleton((i) => AuthController(authViewmodel: i())),
    Bind.lazySingleton(
      (i) => UserController(userViewmodel: i(), notificationService: i()),
    ),
    Bind.lazySingleton(
      (i) => PessoaDocumentoController(pessoaDocumentoViewmodel: i()),
    ),

    Bind.lazySingleton((i) => NotificacaoController(notificacaoViewmodel: i())),

    Bind.lazySingleton(
      (i) => CategoriaTipoDocumentoController(
        categoriaTipoDocumentoViewmodel: i(),
      ),
    ),

    Bind.lazySingleton(
      (i) => TipoDocumentoController(tipoDocumentoViewmodel: i()),
    ),

    Bind.lazySingleton(
      (i) => ResetPasswordController(passwordResetViewmodel: i()),
    ),

    Bind.lazySingleton((i) => LocalUploadController()),
    Bind.lazySingleton((i) => SelectInputController()),
  ];
}
