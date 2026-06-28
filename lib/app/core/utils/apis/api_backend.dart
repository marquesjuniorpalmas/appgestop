import 'package:gestop/app/core/utils/envied/env.dart';

final class ApiBackend {
  static final String baseUrl = Env.baseUrl;
  static final String user = "$baseUrl/usuario";
  static final String personDocument = "$baseUrl/pessoa-documento";
  static final String notification = "$baseUrl/notificacao";
  static final String documentType = "$baseUrl/tipo-documento";
  static final String categoryDocumentType = "$baseUrl/categoria-tipo-documento";
  static final String password = "$baseUrl/password";
}
