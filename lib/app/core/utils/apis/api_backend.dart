import 'package:gestop/app/core/utils/envied/env.dart';

final class ApiBackend {
  static final String baseUrl = Env.baseUrl;
  static final String baseWebAppAdmin = "https://app.gestop.pt/admin";
  static final String baseWebAppOld = "https://app.gestop.pt";

  // static final String baseWebAppAdmin = "https://conceptsconsultoria.com.br/gestop/admin";
  // static final String baseWebAppOld = "https://conceptsconsultoria.com.br/gestop";

  static final String banking = "$baseUrl/bancario";
  static final String categoryDocumentType =
      "$baseUrl/categoria-tipo-documento";
  static final String car = "$baseUrl/carro";
  static final String carReservation = "$baseUrl/reserva-carro";
  static final String contract = "$baseUrl/contrato";
  static final String documentType = "$baseUrl/tipo-documento";
  static final String financialAccount = "$baseUrl/conta";
  static final String fleetCard = "$baseUrl/cartao-frota";
  static final String hits = "$baseUrl/acerto";
  static final String notification = "$baseUrl/notificacao";
  static final String password = "$baseUrl/password";
  static final String person = "$baseUrl/pessoa";
  static final String personDocument = "$baseUrl/pessoa-documento";
  static final String personType = "$baseUrl/tipo-pessoa";
  static final String receiptsSent = "$baseUrl/recibos-enviados";
  static final String systemUnit = "$baseUrl/empresa";
  static final String user = "$baseUrl/usuario";
}
