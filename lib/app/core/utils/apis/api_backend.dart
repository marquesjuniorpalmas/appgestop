import 'package:gestop/app/core/utils/envied/env.dart';

final class ApiBackend {
  static final String baseUrl = Env.baseUrl;
  static final String baseWebApp = "https://app.gestop.pt/admin";
  static final String categoryDocumentType =
      "$baseUrl/categoria-tipo-documento";
  static final String documentType = "$baseUrl/tipo-documento";
  static final String financialAccount = "$baseUrl/conta";
  static final String hits = "$baseUrl/acerto";
  static final String notification = "$baseUrl/notificacao";
  static final String password = "$baseUrl/password";
  static final String person = "$baseUrl/pessoa";
  static final String personDocument = "$baseUrl/pessoa-documento";
  static final String receiptsSent = "$baseUrl/recibos-enviados";
  static final String systemUnit = "$baseUrl/empresa";
  static final String user = "$baseUrl/usuario";
}
