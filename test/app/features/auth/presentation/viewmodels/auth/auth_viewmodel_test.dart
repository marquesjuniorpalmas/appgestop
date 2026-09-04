import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/local/local_storage_service.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/local/local_storage_constant.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/core/value_objects/password_value_object.dart';
import 'package:gestop/app/core/value_objects/phone_value_object.dart';
import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_register_param.dart';
import 'package:gestop/app/features/auth/domain/params/auth_token_param.dart';
import 'package:gestop/app/features/auth/domain/repositories/auth_repository.dart';
import 'package:gestop/app/features/auth/presentation/viewmodels/auth/auth_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class AuthRepositoryMock extends Mock implements AuthRepository {}

class LocalStorageServiceMock extends Mock implements LocalStorageService {}

class ResultMessageServiceMock extends Mock implements ResultMessageService {}

class AuthTokenParamFake extends Fake implements AuthTokenParam {}

void main() {
  setUpAll(() {
    registerFallbackValue(AuthTokenParamFake());
  });

  late AuthRepositoryMock repositoryMock;
  late LocalStorageServiceMock localStorageMock;
  late ResultMessageServiceMock messageMock;
  late AuthViewmodel viewmodel;

  setUp(() {
    repositoryMock = AuthRepositoryMock();
    localStorageMock = LocalStorageServiceMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = AuthViewmodel(
      authRepository: repositoryMock,
      localStorageService: localStorageMock,
      resultMessageService: messageMock,
    );
  });

  group('AuthViewmodel', () {
    group('login', () {
      late AuthLoginParam param;

      setUp(() {
        param = AuthLoginParam(
          email: EmailValueObject('teste@email.com'),
          password: '123456',
          systemUnitId: 2
        );
      });

      test('deve logar com sucesso', () async {
        const token = 'token123';

        when(
          () => repositoryMock.login(param),
        ).thenAnswer((_) async => Success(token));

        when(() => localStorageMock.put(any(), token)).thenAnswer((_) async {});

        when(
          () => messageMock.showMessageSuccess(any(), any()),
        ).thenReturn(null);

        await viewmodel.login(param);

        expect(viewmodel.serverError, false);
        expect(viewmodel.token, token);
        expect(viewmodel.isLoading, false);

        verify(() => repositoryMock.login(param)).called(1);
        verify(() => localStorageMock.put(any(), token)).called(1);
        verify(() => messageMock.showMessageSuccess(any(), any())).called(1);
      });

      test('deve exibir erro 422 no login', () async {
        when(() => repositoryMock.login(param)).thenAnswer(
          (_) async => Failure(
            RestException(
              message: TextConstant.errorLoginMessage,
              statusCode: 422,
            ),
          ),
        );

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.login(param);

        expect(viewmodel.serverError, true);
        expect(viewmodel.token, isNull);

        verify(
          () => messageMock.showMessageError(TextConstant.errorLoginMessage),
        ).called(1);
      });

      test('deve exibir erro 500 no login', () async {
        when(() => repositoryMock.login(param)).thenAnswer(
          (_) async =>
              Failure(RestException(message: 'erro interno', statusCode: 500)),
        );

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.login(param);

        verify(
          () => messageMock.showMessageError(TextConstant.serverError),
        ).called(1);
      });

      test('deve exibir erro inesperado no login', () async {
        when(
          () => repositoryMock.login(param),
        ).thenAnswer((_) async => Failure(Exception()));

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.login(param);

        verify(
          () => messageMock.showMessageError(TextConstant.unexpectedError),
        ).called(1);
      });
    });

    group('loadToken', () {
      test(
        'deve carregar token e manter válido quando backend aprova',
        () async {
          when(
            () => localStorageMock.get(any()),
          ).thenAnswer((_) async => 'token123');

          when(
            () => repositoryMock.validatingToken(any()),
          ).thenAnswer((_) async => const Success(true));

          await viewmodel.loadToken();

          expect(viewmodel.token, 'token123');
          expect(viewmodel.serverError, false);

          verify(() => repositoryMock.validatingToken(any())).called(1);
        },
      );

      test('deve remover token quando backend rejeita', () async {
        when(
          () => localStorageMock.get(any()),
        ).thenAnswer((_) async => 'token123');

        when(
          () => repositoryMock.validatingToken(any()),
        ).thenAnswer((_) async => const Success(false));

        when(() => localStorageMock.delete(any())).thenAnswer((_) async {});

        await viewmodel.loadToken();

        expect(viewmodel.token, isNull);

        verify(
          () => localStorageMock.delete(LocalStorageConstant.token),
        ).called(1);
      });

      test('deve tratar erro do backend na validação', () async {
        when(
          () => localStorageMock.get(any()),
        ).thenAnswer((_) async => 'token123');

        when(() => repositoryMock.validatingToken(any())).thenAnswer(
          (_) async => Failure(RestException(message: 'erro', statusCode: 500)),
        );

        await viewmodel.loadToken();

        expect(viewmodel.serverError, true);

        verify(() => localStorageMock.get(any())).called(1);
      });

      test('não deve validar token vazio', () async {
        when(() => localStorageMock.get(any())).thenAnswer((_) async => '');

        await viewmodel.loadToken();

        verifyNever(() => repositoryMock.validatingToken(any()));
      });

      test('não deve validar token só espaços', () async {
        when(() => localStorageMock.get(any())).thenAnswer((_) async => '   ');

        await viewmodel.loadToken();

        verifyNever(() => repositoryMock.validatingToken(any()));
      });

      test('não deve validar token null', () async {
        when(() => localStorageMock.get(any())).thenAnswer((_) async => null);

        await viewmodel.loadToken();

        verifyNever(() => repositoryMock.validatingToken(any()));
      });
    });

    group('logout', () {
      test('deve fazer logout com sucesso', () async {
        viewmodel.token = 'token123';

        when(
          () => repositoryMock.logout(),
        ).thenAnswer((_) async => const Success(unit));

        when(() => localStorageMock.delete(any())).thenAnswer((_) async {});

        await viewmodel.logout();

        expect(viewmodel.token, isNull);
        expect(viewmodel.serverError, false);
        expect(viewmodel.isLoading, false);

        verify(() => repositoryMock.logout()).called(1);
        verify(
          () => localStorageMock.delete(LocalStorageConstant.token),
        ).called(1);
      });

      test('deve limpar token mesmo quando logout retorna 422', () async {
        viewmodel.token = 'token123';

        when(() => repositoryMock.logout()).thenAnswer(
          (_) async => Failure(
            RestException(
              message: TextConstant.errorLogoutMessage,
              statusCode: 422,
            ),
          ),
        );

        when(() => localStorageMock.delete(any())).thenAnswer((_) async {});

        await viewmodel.logout();

        expect(viewmodel.token, isNull);
        expect(viewmodel.serverError, false);
        expect(viewmodel.isLoading, false);
        expect(viewmodel.hasTokenBeenValidated, false);

        verify(() => repositoryMock.logout()).called(1);
        verify(
          () => localStorageMock.delete(LocalStorageConstant.token),
        ).called(1);

        verifyNever(() => messageMock.showMessageError(any()));
        verifyNever(() => messageMock.showMessageSuccess(any(), any()));
      });

      test('deve limpar token mesmo quando logout retorna 500', () async {
        viewmodel.token = 'token123';

        when(() => repositoryMock.logout()).thenAnswer(
          (_) async => Failure(RestException(message: 'erro', statusCode: 500)),
        );

        when(() => localStorageMock.delete(any())).thenAnswer((_) async {});

        await viewmodel.logout();

        expect(viewmodel.token, isNull);
        expect(viewmodel.serverError, false);
        expect(viewmodel.isLoading, false);
        expect(viewmodel.hasTokenBeenValidated, false);

        verify(() => repositoryMock.logout()).called(1);
        verify(
          () => localStorageMock.delete(LocalStorageConstant.token),
        ).called(1);

        verifyNever(() => messageMock.showMessageError(any()));
        verifyNever(() => messageMock.showMessageSuccess(any(), any()));
      });

      test(
        'deve limpar token quando ocorre erro inesperado no logout',
        () async {
          viewmodel.token = 'token123';

          when(
            () => repositoryMock.logout(),
          ).thenAnswer((_) async => Failure(Exception()));

          when(() => localStorageMock.delete(any())).thenAnswer((_) async {});

          await viewmodel.logout();

          expect(viewmodel.token, isNull);
          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.hasTokenBeenValidated, false);

          verify(() => repositoryMock.logout()).called(1);
          verify(
            () => localStorageMock.delete(LocalStorageConstant.token),
          ).called(1);

          verifyNever(() => messageMock.showMessageError(any()));
          verifyNever(() => messageMock.showMessageSuccess(any(), any()));
        },
      );
    });
    group('register', () {
      late AuthRegisterParam param;

      setUp(() {
        param = AuthRegisterParam(
          name: 'Lázaro',
          surname: 'Alexandre',
          email: EmailValueObject('teste@email.com'),
          telemovel: PhoneValueObject('+5584992017118'),
          password: PasswordValueObject('123456'),
          systemUnitId: 2
        );
      });

      test('deve registrar com sucesso', () async {
        when(
          () => repositoryMock.register(param),
        ).thenAnswer((_) async => const Success(unit));

        when(
          () => messageMock.showMessageSuccess(any(), any()),
        ).thenReturn(null);

        await viewmodel.register(param);

        expect(viewmodel.serverError, false);
        expect(viewmodel.isLoading, false);

        verify(() => repositoryMock.register(param)).called(1);

        verify(
          () => messageMock.showMessageSuccess(
            TextConstant.sucessRegisterAccountTitle,
            TextConstant.sucessRegisterAccountMessage,
          ),
        ).called(1);

        verifyNever(() => messageMock.showMessageError(any()));
      });

      test('deve exibir erro 422 no registro', () async {
        when(() => repositoryMock.register(param)).thenAnswer(
          (_) async => Failure(
            RestException(
              message: TextConstant.errorRegisterMessage,
              statusCode: 422,
            ),
          ),
        );

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.register(param);

        expect(viewmodel.serverError, true);
        expect(viewmodel.isLoading, false);

        verify(() => repositoryMock.register(param)).called(1);

        verify(
          () => messageMock.showMessageError(TextConstant.errorRegisterMessage),
        ).called(1);

        verifyNever(() => messageMock.showMessageSuccess(any(), any()));
      });

      test('deve exibir erro 500 no registro', () async {
        when(() => repositoryMock.register(param)).thenAnswer(
          (_) async => Failure(RestException(message: 'erro', statusCode: 500)),
        );

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.register(param);

        expect(viewmodel.serverError, true);
        expect(viewmodel.isLoading, false);

        verify(
          () => messageMock.showMessageError(TextConstant.serverError),
        ).called(1);

        verifyNever(() => messageMock.showMessageSuccess(any(), any()));
      });

      test('deve exibir erro inesperado no registro', () async {
        when(
          () => repositoryMock.register(param),
        ).thenAnswer((_) async => Failure(Exception()));

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.register(param);

        expect(viewmodel.serverError, true);
        expect(viewmodel.isLoading, false);

        verify(
          () => messageMock.showMessageError(TextConstant.unexpectedError),
        ).called(1);

        verifyNever(() => messageMock.showMessageSuccess(any(), any()));
      });
    });
  });

  group('deleteAccount', () {
    test('deve deletar a conta com sucesso', () async {
      viewmodel.token = 'token123';

      when(
        () => repositoryMock.deleteAccount(),
      ).thenAnswer((_) async => const Success(unit));

      when(() => localStorageMock.delete(any())).thenAnswer((_) async {});

      when(() => messageMock.showMessageSuccess(any(), any())).thenReturn(null);

      await viewmodel.deleteAccount();

      expect(viewmodel.token, isNull);
      expect(viewmodel.serverError, false);
      expect(viewmodel.isLoading, false);
      expect(viewmodel.hasTokenBeenValidated, false);

      verify(() => repositoryMock.deleteAccount()).called(1);
      verify(
        () => localStorageMock.delete(LocalStorageConstant.token),
      ).called(1);
      verify(
        () => messageMock.showMessageSuccess(
          TextConstant.sucessDeleteAccountTitle,
          TextConstant.sucessDeleteAccountMessage,
        ),
      ).called(1);

      verifyNever(() => messageMock.showMessageError(any()));
    });

    test('deve exibir erro ao falhar em deletar a conta', () async {
      when(() => repositoryMock.deleteAccount()).thenAnswer(
        (_) async => Failure(
          RestException(
            message: TextConstant.errorDeleteAccountMessage,
            statusCode: 422,
          ),
        ),
      );

      when(() => messageMock.showMessageError(any())).thenReturn(null);

      await viewmodel.deleteAccount();

      expect(viewmodel.serverError, true);
      expect(viewmodel.isLoading, false);

      verify(() => repositoryMock.deleteAccount()).called(1);
      verify(
        () => messageMock.showMessageError(
          TextConstant.errorDeleteAccountMessage,
        ),
      ).called(1);

      verifyNever(() => messageMock.showMessageSuccess(any(), any()));
    });
  });
}
