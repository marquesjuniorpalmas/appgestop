import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/local/local_storage_service.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/local/local_storage_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/value_objects/code_value_object.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/core/value_objects/password_value_object.dart';
import 'package:gestop/app/features/auth/domain/params/forgot_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/reset_password_param.dart';
import 'package:gestop/app/features/auth/domain/params/verify_email_param.dart';
import 'package:gestop/app/features/auth/domain/repositories/password_reset_repository.dart';
import 'package:gestop/app/features/auth/presentation/viewmodels/password_reset/password_reset_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class PasswordResetRepositoryMock extends Mock implements PasswordResetRepository {}
class LocalStorageServiceMock extends Mock implements LocalStorageService {}
class ResultMessageServiceMock extends Mock implements ResultMessageService {}

void main() {
  late PasswordResetRepositoryMock repositoryMock;
  late LocalStorageServiceMock localStorageMock;
  late ResultMessageServiceMock messageMock;
  late PasswordResetViewmodel viewmodel;

  setUp(() {
    repositoryMock = PasswordResetRepositoryMock();
    localStorageMock = LocalStorageServiceMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = PasswordResetViewmodel(
      passwordResetRepository: repositoryMock,
      localStorageService: localStorageMock,
      resultMessageService: messageMock,
    );
  });

  group('PasswordResetViewmodel', () {
    const validEmail = 'teste@email.com';
    const validCode = '123456';
    const validPassword = 'Password123!';

    group('forgotPassword', () {
      late ForgotPasswordParam param;

      setUp(() {
        param = ForgotPasswordParam(
          email: EmailValueObject(validEmail),
          systemUnitId: 2
        );
      });

      test('deve enviar email de recuperação com sucesso e iniciar countdown', () async {
        when(() => repositoryMock.forgotPassword(param)).thenAnswer((_) async => const Success(unit));
        when(() => localStorageMock.put(any(), any())).thenAnswer((_) async {});
        when(() => messageMock.showMessageSuccess(any(), any())).thenReturn(null);

        await viewmodel.forgotPassword(param);

        expect(viewmodel.isLoading, false);
        expect(viewmodel.serverError, false);
        expect(viewmodel.canResend, false);

        verify(() => repositoryMock.forgotPassword(param)).called(1);
        verify(() => localStorageMock.put(LocalStorageConstant.timeSendCodeEmailresetPassword, any())).called(1);
        verify(() => messageMock.showMessageSuccess(
          TextConstant.sucessSendCodEmailTitle,
          TextConstant.sucessSendCodEmailMessage,
        )).called(1);
      });

      test('deve tratar falha ao tentar enviar email de recuperação', () async {
        final exception = RestException(message: 'E-mail não encontrado', statusCode: 404);
        
        when(() => repositoryMock.forgotPassword(param)).thenAnswer((_) async => Failure(exception));
        when(() => messageMock.showMessageError(any())).thenReturn(null);
        when(() => localStorageMock.delete(any())).thenAnswer((_) async {});

        await viewmodel.forgotPassword(param);

        expect(viewmodel.isLoading, false);
        expect(viewmodel.serverError, true);
        expect(viewmodel.canResend, true);

        verify(() => repositoryMock.forgotPassword(param)).called(1);
        verify(() => messageMock.showMessageError(RestException.getErrorMessage(exception))).called(1);
        verify(() => localStorageMock.delete(LocalStorageConstant.timeSendCodeEmailresetPassword)).called(1);
      });
    });

    group('verifyOtp', () {
      late VerifyEmailParam param;

      setUp(() {
        param = VerifyEmailParam(
          email: EmailValueObject(validEmail),
          code: CodeValueObject(validCode),
          systemUnitId: 2
        );
      });

      test('deve verificar OTP com sucesso e resetar timer', () async {
        when(() => repositoryMock.verifyOtp(param)).thenAnswer((_) async => const Success(unit));
        when(() => localStorageMock.delete(any())).thenAnswer((_) async {});
        when(() => messageMock.showMessageSuccess(any(), any())).thenReturn(null);

        await viewmodel.verifyOtp(param);

        expect(viewmodel.isLoading, false);
        expect(viewmodel.serverError, false);
        expect(viewmodel.canResend, true);

        verify(() => repositoryMock.verifyOtp(param)).called(1);
        verify(() => localStorageMock.delete(LocalStorageConstant.timeSendCodeEmailresetPassword)).called(1);
        verify(() => messageMock.showMessageSuccess(
          TextConstant.sucessVerifyCodTitle,
          TextConstant.sucessVerifyCodMessage,
        )).called(1);
      });

      test('deve tratar falha na verificação do OTP', () async {
        final exception = RestException(message: 'Código inválido', statusCode: 400);

        when(() => repositoryMock.verifyOtp(param)).thenAnswer((_) async => Failure(exception));
        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.verifyOtp(param);

        expect(viewmodel.isLoading, false);
        expect(viewmodel.serverError, true);

        verify(() => repositoryMock.verifyOtp(param)).called(1);
        verify(() => messageMock.showMessageError(RestException.getErrorMessage(exception))).called(1);
      });
    });

    group('resetPassword', () {
      late ResetPasswordParam param;

      setUp(() {
        param = ResetPasswordParam(
          email: EmailValueObject(validEmail),
          code: CodeValueObject(validCode),
          password: PasswordValueObject(validPassword),
          passwordConfirmation: PasswordValueObject(validPassword),
          systemUnitId: 2
        );
      });

      test('deve redefinir senha com sucesso e limpar dados', () async {
        when(() => repositoryMock.resetPassword(param)).thenAnswer((_) async => const Success(unit));
        when(() => localStorageMock.delete(any())).thenAnswer((_) async {});
        when(() => messageMock.showMessageSuccess(any(), any())).thenReturn(null);

        await viewmodel.resetPassword(param);

        expect(viewmodel.isLoading, false);
        expect(viewmodel.serverError, false);

        verify(() => repositoryMock.resetPassword(param)).called(1);
        verify(() => localStorageMock.delete(LocalStorageConstant.timeSendCodeEmailresetPassword)).called(1);
        verify(() => messageMock.showMessageSuccess(
          TextConstant.sucessResetPasswordTitle,
          TextConstant.sucessResetPasswordMessage,
        )).called(1);
      });

      test('deve tratar falha na redefinição de senha', () async {
        final exception = RestException(message: 'As senhas não coincidem', statusCode: 422);

        when(() => repositoryMock.resetPassword(param)).thenAnswer((_) async => Failure(exception));
        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.resetPassword(param);

        expect(viewmodel.isLoading, false);
        expect(viewmodel.serverError, true);

        verify(() => repositoryMock.resetPassword(param)).called(1);
        verify(() => messageMock.showMessageError(RestException.getErrorMessage(exception))).called(1);
      });
    });

    group('loadTime', () {
      test('deve parar timer e resetar propriedades se não houver tempo salvo', () async {
        when(() => localStorageMock.get(any())).thenAnswer((_) async => null);
        when(() => localStorageMock.delete(any())).thenAnswer((_) async {});

        await viewmodel.loadTime();

        expect(viewmodel.time, "00:00");
        expect(viewmodel.canResend, true);
        verify(() => localStorageMock.delete(LocalStorageConstant.timeSendCodeEmailresetPassword)).called(1);
      });

      test('deve carregar tempo salvo e iniciar countdown', () async {
        final savedTimeStr = DateTime.now().toIso8601String();
        when(() => localStorageMock.get(any())).thenAnswer((_) async => savedTimeStr);

        await viewmodel.loadTime();

        expect(viewmodel.canResend, false);
        verify(() => localStorageMock.get(LocalStorageConstant.timeSendCodeEmailresetPassword)).called(1);
      });
    });
  });
}