import 'package:gestop/app/core/utils/navigator/navigator_global.dart';
import 'package:gestop/app/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:gestop/app/features/auth/presentation/pages/login_page.dart';
import 'package:gestop/app/features/auth/presentation/pages/register_page.dart';
import 'package:gestop/app/features/auth/presentation/pages/reset_password_page.dart';
import 'package:gestop/app/features/auth/presentation/pages/splash_page.dart';
import 'package:gestop/app/features/auth/presentation/pages/verify_otp_page.dart';
import 'package:gestop/app/features/abastecimento/presentation/pages/abastecimento_detail_page.dart';
import 'package:gestop/app/features/abastecimento/presentation/pages/abastecimento_list_page.dart';
import 'package:gestop/app/features/abastecimento/presentation/pages/estacoes_proximas_page.dart';
import 'package:gestop/app/features/abastecimento/presentation/pages/novo_abastecimento_page.dart';
import 'package:gestop/app/features/home/presentation/pages/cars_page.dart';
import 'package:gestop/app/features/home/presentation/pages/cartao_tvde_page.dart';
import 'package:gestop/app/features/home/presentation/pages/contract_page.dart';
import 'package:gestop/app/features/home/presentation/pages/declaracao_amigavel_page.dart';
import 'package:gestop/app/features/home/presentation/pages/distico_tvde_document_page.dart';
import 'package:gestop/app/features/home/presentation/pages/document_page.dart';
import 'package:gestop/app/features/home/presentation/pages/document_status_page.dart';
import 'package:gestop/app/features/home/presentation/pages/extract_page.dart';
import 'package:gestop/app/features/home/presentation/pages/green_card_document_page.dart';
import 'package:gestop/app/features/home/presentation/pages/my_data_page.dart';
import 'package:gestop/app/features/home/presentation/pages/home_page.dart';
import 'package:gestop/app/features/home/presentation/pages/my_reservation_cars_page.dart';
import 'package:gestop/app/features/home/presentation/pages/notification_page.dart';
import 'package:gestop/app/features/home/presentation/pages/register_filter_document_page.dart';
import 'package:gestop/app/features/home/presentation/pages/register_green_receipts_invoice_page.dart';
import 'package:gestop/app/features/home/presentation/pages/shortly_page.dart';
import 'package:gestop/app/features/home/presentation/pages/company_data_page.dart';
import 'package:gestop/app/features/home/presentation/widgets/details/extrato_detail_widget.dart';
import 'package:go_router/go_router.dart';

sealed class AppRoutes {
  static String? initialDeepLinkRoute;

  static final GoRouter route = GoRouter(
    navigatorKey: NavigatorGlobal.navigatorKey,
    redirect: (context, state) {
      String location = state.uri.toString();

      if (location.startsWith('gestop://')) {
        location = location.replaceFirst('gestop://', '/');
      }

      if (location.length > 1 && location.endsWith('/')) {
        location = location.substring(0, location.length - 1);
      }

      if (location != '/' && location != '/login' && location.isNotEmpty) {
        initialDeepLinkRoute = location;
      }

      if (location != state.uri.toString()) {
        return location;
      }

      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashPage()),
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/verify-opt',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return VerifyOtpPage(email: extra?['email'], unit: extra?['unit']);
        },
      ),
      GoRoute(
        path: '/reset-password',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return ResetPasswordPage(
            email: extra?['email'] as String?,
            code: extra?['code'] as String?,
            unit: extra?['unit'] as int?,
          );
        },
      ),
      GoRoute(path: '/home', builder: (context, state) => const HomePage()),
      GoRoute(path: '/me', builder: (context, state) => const MyDataPage()),
      GoRoute(
        path: '/abastecimento',
        builder: (context, state) => const AbastecimentoListPage(),
      ),
      GoRoute(
        path: '/abastecimento/novo',
        builder: (context, state) => const NovoAbastecimentoPage(),
      ),
      GoRoute(
        path: '/abastecimento/estacoes',
        builder: (context, state) => const EstacoesProximasPage(),
      ),
      GoRoute(
        path: '/abastecimento/:id',
        builder: (context, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
          return AbastecimentoDetailPage(transactionId: id);
        },
      ),

      GoRoute(
        path: '/notification',
        builder: (context, state) => const NotificationPage(),
      ),
      GoRoute(
        path: '/document',
        builder: (context, state) => const DocumentPage(),
      ),
      GoRoute(
        path: '/document/register/filter',
        builder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>? ?? {};

          final expectedIds =
              (extraData['expectedIds'] as List<dynamic>?)
                  ?.map((e) => e as int)
                  .toList() ??
              [];

          final insurance = extraData['insurance'] as bool? ?? false;

          return RegisterFilterDocumentPage(
            expectedIds: expectedIds,
            insurance: insurance,
          );
        },
      ),
      GoRoute(
        path: '/document/register/green-receipts-invoice',
        builder: (context, state) => const RegisterGreenReceiptsInvoicePage(),
      ),
      GoRoute(
        path: '/document/register/green-receipts-invoice/:id',
        builder: (context, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '');
          return RegisterGreenReceiptsInvoicePage(id: id);
        },
      ),
      GoRoute(
        path: '/document/extract',
        builder: (context, state) => const ExtractPage(),
      ),
      GoRoute(
        path: '/document/extract/detail/:id',
        builder: (context, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
          return ExtratoDetailWidget(id: id);
        },
      ),
      GoRoute(
        path: '/document/contract',
        builder: (context, state) => const ContractPage(),
      ),
      GoRoute(
        path: '/document/status',
        builder: (context, state) => const DocumentStatusPage(),
      ),
      GoRoute(
        path: '/document/company-fleet',
        builder: (context, state) => const CompanyDataPage(),
      ),
      GoRoute(
        path: '/document/green-card',
        builder: (context, state) => const GreenCardDocumentPage(),
      ),
      GoRoute(
        path: '/document/distico-tvde',
        builder: (context, state) => const DisticoTvdeDocumentPage(),
      ),
      GoRoute(
        path: '/document/friendly-declaration',
        builder: (context, state) => const DeclaracaoAmigavelPage(),
      ),
      GoRoute(
        path: '/document/tvde-card',
        builder: (context, state) => const CartaoTvdePage(),
      ),
      GoRoute(
        path: '/shortly',
        builder: (context, state) => const ShortlyPage(),
      ),
      GoRoute(path: '/car', builder: (context, state) => const CarsPage()),

      GoRoute(
        path: '/reservation-car/me',
        builder: (context, state) {
          final status = state.extra as String?;
          return MyReservationCarsPage(initialStatus: status);
        },
      ),

      GoRoute(
        path: '/reservation-car/me/:status',
        builder: (context, state) {
          final rawStatus = state.pathParameters['status'];
          final status = rawStatus != null && rawStatus.isNotEmpty
              ? Uri.decodeComponent(rawStatus)
              : (state.extra as String?);
          return MyReservationCarsPage(initialStatus: status);
        },
      ),
    ],
  );
}
