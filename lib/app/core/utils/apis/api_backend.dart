import 'package:gestop/app/core/utils/envied/env.dart';

final class ApiBackend {
  static final String baseUrl = Env.baseUrl;
  static final String user = "$baseUrl/usuario";
  static final String pessoaDocumento = "$baseUrl/pessoa-documento";
}
