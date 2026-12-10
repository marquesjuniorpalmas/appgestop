import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gestop/app/core/controllers/auth/auth_controller.dart';
import 'package:gestop/app/core/controllers/select_input/select_input_controller.dart';
import 'package:gestop/app/core/controllers/signature/signature_upload_controller.dart';
import 'package:gestop/app/core/controllers/upload/local_upload_controller.dart';
import 'package:gestop/app/core/controllers/url_files/url_files_controller.dart';
import 'package:gestop/app/core/controllers/user/user_controller.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/services/client/client_service_impl.dart';
import 'package:gestop/app/core/services/local/local_storage_service.dart';
import 'package:gestop/app/core/services/local/local_storage_service_impl.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/services/messages/result_message_service_impl.dart';
import 'package:gestop/app/core/services/notification/notification_service.dart';
import 'package:gestop/app/core/services/notification/notification_service_impl.dart';
import 'package:gestop/app/core/services/ocpp/ocpp_client.dart';
import 'package:gestop/app/core/services/share/share_service.dart';
import 'package:gestop/app/core/services/share/share_service_impl.dart';
import 'package:gestop/app/core/services/upgrader_version/upgrader_version_service.dart';
import 'package:gestop/app/core/services/upgrader_version/upgrader_version_service_impl.dart';
import 'package:gestop/app/core/utils/navigator/navigator_global.dart';
import 'package:gestop/app/features/abastecimento/data/ocpp_repository.dart';
import 'package:gestop/app/features/abastecimento/presentation/controllers/abastecimento_controller.dart';
import 'package:gestop/app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:gestop/app/features/auth/data/repositories/password_reset_repository_impl.dart';
import 'package:gestop/app/features/auth/domain/repositories/auth_repository.dart';
import 'package:gestop/app/features/auth/domain/repositories/password_reset_repository.dart';
import 'package:gestop/app/features/auth/presentation/controllers/reset_password/reset_password_controller.dart';
import 'package:gestop/app/features/auth/presentation/viewmodels/auth/auth_viewmodel.dart';
import 'package:gestop/app/features/auth/presentation/viewmodels/password_reset/password_reset_viewmodel.dart';
import 'package:gestop/app/features/home/data/repositories/bancario_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/carro_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/cartao_frota_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/categoria_tipo_documento_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/conta_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/contrato_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/extrato_acerto_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/notificacao_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/pessoa_documento_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/pessoa_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/recibos_enviados_repository_impl.dart';
import 'package:gestop/app/features/auth/data/repositories/system_unit_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/reserva_carro_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/tipo_documento_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/tipo_pessoa_repository_impl.dart';
import 'package:gestop/app/features/home/data/repositories/user_repository_impl.dart';
import 'package:gestop/app/features/home/domain/repository/bancario_repository.dart';
import 'package:gestop/app/features/home/domain/repository/carro_repository.dart';
import 'package:gestop/app/features/home/domain/repository/cartao_frota_repository.dart';
import 'package:gestop/app/features/home/domain/repository/categoria_tipo_documento_repository.dart';
import 'package:gestop/app/features/home/domain/repository/conta_repository.dart';
import 'package:gestop/app/features/home/domain/repository/contrato_repository.dart';
import 'package:gestop/app/features/home/domain/repository/extrato_acerto_repository.dart';
import 'package:gestop/app/features/home/domain/repository/notificacao_repository.dart';
import 'package:gestop/app/features/home/domain/repository/pessoa_documento_repository.dart';
import 'package:gestop/app/features/home/domain/repository/pessoa_repository.dart';
import 'package:gestop/app/features/home/domain/repository/recibos_enviados_repository.dart';
import 'package:gestop/app/features/auth/domain/repositories/system_unit_repository.dart';
import 'package:gestop/app/features/home/domain/repository/reserva_carro_repository.dart';
import 'package:gestop/app/features/home/domain/repository/tipo_documento_repository.dart';
import 'package:gestop/app/features/home/domain/repository/tipo_pessoa_repository.dart';
import 'package:gestop/app/features/home/domain/repository/user_repository.dart';
import 'package:gestop/app/core/controllers/notificacao/notificacao_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/acerto/extrato/extrato_acerto_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/bancario/bancario_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/banner/home_banner_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/carro/carro_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/cartao_frota/cartao_frota_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/categoria_tipo_documento/categoria_tipo_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/conta/conta_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/contrato/contrato_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/pessoa/pessoa_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/pessoa_documento/pessoa_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/recibos_enviados/recibos_enviados_controller.dart';
import 'package:gestop/app/features/auth/presentation/controllers/system_unit/system_unit_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/reserva_carro/reserva_carro_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/tipo_documento/tipo_documento_controller.dart';
import 'package:gestop/app/features/home/presentation/controller/tipo_pessoa/tipo_pessoa_controller.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/acerto/extrato/extrato_acerto_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/bancario/bancario_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/carro/carro_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/cartao_frota/cartao_frota_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/categoria_tipo_documento/categoria_tipo_documento_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/conta/conta_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/contrato/contrato_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/notificacao/notificacao_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/pessoa/pessoa_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/pessoa_documento/pessoa_documento_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/recibos_enviados/recibos_enviados_viewmodels.dart';
import 'package:gestop/app/features/auth/presentation/viewmodels/system_unit/system_unit_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/reserva_carro/reserva_carro_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/tipo_documento/tipo_documento_viewmodel.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/tipo_pessoa/tipo_pessoa_viewmodel.dart';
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

    Bind.singleton<OcppClient>((i) => OcppClient()),

    Bind.lazySingleton<OcppRepository>(
      (i) => OcppRepository(client: i()),
    ),

    Bind.lazySingleton(
      (i) => AbastecimentoController(
        repository: i(),
        userViewmodel: i(),
      ),
    ),

    Bind.singleton<UpgraderVersionService>((i) => UpgraderVersionServiceImpl()),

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

    Bind.lazySingleton<TipoPessoaRepository>(
      (i) => TipoPessoaRepositoryImpl(clientService: i()),
    ),

    Bind.lazySingleton<PasswordResetRepository>(
      (i) => PasswordResetRepositoryImpl(clientService: i()),
    ),

    Bind.lazySingleton<ContaRepository>(
      (i) => ContaRepositoryImpl(clientService: i()),
    ),

    Bind.lazySingleton<RecibosEnviadosRepository>(
      (i) => RecibosEnviadosRepositoryImpl(clientService: i()),
    ),

    Bind.lazySingleton<ExtratoAcertoRepository>(
      (i) => ExtratoAcertoRepositoryImpl(clientService: i()),
    ),

    Bind.lazySingleton<SystemUnitRepository>(
      (i) => SystemUnitRepositoryImpl(clientService: i()),
    ),

    Bind.lazySingleton<PessoaRepository>(
      (i) => PessoaRepositoryImpl(clientService: i()),
    ),

    Bind.singleton<CarroRepository>(
      (i) => CarroRepositoryImpl(clientService: i()),
    ),

    Bind.singleton<BancarioRepository>(
      (i) => BancarioRepositoryImpl(clientService: i()),
    ),

    Bind.lazySingleton<CartaoFrotaRepository>(
      (i) => CartaoFrotaRepositoryImpl(clientService: i()),
    ),

    Bind.lazySingleton<ContratoRepository>(
      (i) => ContratoRepositoryImpl(clientService: i()),
    ),

    Bind.lazySingleton<ReservaCarroRepository>(
      (i) => ReservaCarroRepositoryImpl(clientService: i()),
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
      (i) => TipoPessoaViewmodel(
        tipoPessoaRepository: i(),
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

    Bind.lazySingleton(
      (i) => ExtratoAcertoViewmodel(
        extratoAcertoRepository: i(),
        resultMessageService: i(),
      ),
    ),

    Bind.lazySingleton(
      (i) => ContaViewmodel(contaRepository: i(), resultMessageService: i()),
    ),

    Bind.lazySingleton(
      (i) => RecibosEnviadosViewmodels(
        recibosEnviadosRepository: i(),
        resultMessageService: i(),
      ),
    ),

    Bind.lazySingleton(
      (i) => SystemUnitViewmodel(
        systemUnitRepository: i(),
        resultMessageService: i(),
      ),
    ),

    Bind.lazySingleton(
      (i) => CartaoFrotaViewmodel(
        cartaoFrotaRepository: i(),
        resultMessageService: i(),
      ),
    ),

    Bind.lazySingleton(
      (i) => PessoaViewmodel(pessoaRepository: i(), resultMessageService: i()),
    ),
    Bind.lazySingleton(
      (i) => CarroViewmodel(carroRepository: i(), resultMessageService: i()),
    ),

    Bind.lazySingleton(
      (i) =>
          BancarioViewmodel(bancarioRepository: i(), resultMessageService: i()),
    ),

    Bind.lazySingleton(
      (i) =>
          ContratoViewmodel(contratoRepository: i(), resultMessageService: i()),
    ),

    Bind.lazySingleton(
      (i) => ReservaCarroViewmodel(
        reservaCarroRepository: i(),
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

    Bind.lazySingleton((i) => ContaController(contaViewmodel: i())),

    Bind.lazySingleton(
      (i) => RecibosEnviadosController(recibosEnviadosViewmodels: i()),
    ),

    Bind.lazySingleton((i) => SystemUnitController(systemUnitViewmodel: i())),

    Bind.lazySingleton(
      (i) => ExtratoAcertoController(extratoAcertoViewmodel: i()),
    ),

    Bind.lazySingleton((i) => PessoaController(pessoaViewmodel: i())),

    Bind.lazySingleton((i) => BancarioController(bancarioViewmodel: i())),

    Bind.lazySingleton((i) => CartaoFrotaController(cartaoFrotaViewmodel: i())),

    Bind.lazySingleton((i) => ContratoController(contratoViewmodel: i())),

    Bind.lazySingleton((i) => TipoPessoaController(tipoPessoaViewmodel: i())),

    Bind.lazySingleton<ShareService>(
      (i) => ShareServiceImpl(clientService: i(), resultMessageService: i()),
    ),

    Bind.lazySingleton((i) => CarroController(carroViewmodel: i())),

    Bind.lazySingleton((i) => ReservaCarroController(reservaCarroViewmodel: i())),

    Bind.lazySingleton((i) => LocalUploadController()),
    Bind.lazySingleton((i) => SelectInputController()),

    Bind.lazySingleton((i) => UrlFilesController()),

    Bind.lazySingleton((i) => SignatureUploadController()),

    Bind.lazySingleton((i) => HomeBannerController()),
  ];
}
