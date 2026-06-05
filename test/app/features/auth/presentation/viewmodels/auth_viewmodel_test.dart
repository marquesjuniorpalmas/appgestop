import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/local/local_storage_service.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/features/auth/domain/params/auth_login_param.dart';
import 'package:gestop/app/features/auth/domain/repositories/auth_repository.dart';
import 'package:gestop/app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class AuthRepositoryMock extends Mock implements AuthRepository {}

class LocalStorageServiceMock extends Mock implements LocalStorageService {}

class ResultMessageServiceMock extends Mock implements ResultMessageService {}

void main() {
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
          senha: '123456',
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

      test('deve exibir erro de login quando receber RestException 422', () async {
        when(
          () => repositoryMock.login(param),
        ).thenAnswer(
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
        expect(viewmodel.isLoading, false);

        verify(() => repositoryMock.login(param)).called(1);

        verify(
          () => messageMock.showMessageError(
            TextConstant.errorLoginMessage,
          ),
        ).called(1);

        verifyNever(() => localStorageMock.put(any(), any()));
      });

      test(
        'deve exibir mensagem genérica quando receber RestException 500',
        () async {
          when(
            () => repositoryMock.login(param),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: 'erro interno',
                statusCode: 500,
              ),
            ),
          );

          when(() => messageMock.showMessageError(any())).thenReturn(null);

          await viewmodel.login(param);

          expect(viewmodel.serverError, true);
          expect(viewmodel.token, isNull);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.serverError,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir mensagem de erro inesperado quando não receber RestException',
        () async {
          when(
            () => repositoryMock.login(param),
          ).thenAnswer(
            (_) async => Failure(Exception()),
          );

          when(() => messageMock.showMessageError(any())).thenReturn(null);

          await viewmodel.login(param);

          expect(viewmodel.serverError, true);
          expect(viewmodel.token, isNull);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.unexpectedError,
            ),
          ).called(1);
        },
      );
    });

    group('loadToken', () {
      test('deve carregar token salvo', () async {
        when(
          () => localStorageMock.get(any()),
        ).thenAnswer((_) async => 'token123');

        await viewmodel.loadToken();

        expect(viewmodel.token, 'token123');

        verify(() => localStorageMock.get(any())).called(1);
      });

      test(
        'deve definir token como null quando storage retornar vazio',
        () async {
          when(() => localStorageMock.get(any())).thenAnswer((_) async => '');

          await viewmodel.loadToken();

          expect(viewmodel.token, isNull);

          verify(() => localStorageMock.get(any())).called(1);
        },
      );

      test(
        'deve definir token como null quando storage retornar apenas espaços',
        () async {
          when(
            () => localStorageMock.get(any()),
          ).thenAnswer((_) async => '   ');

          await viewmodel.loadToken();

          expect(viewmodel.token, isNull);

          verify(() => localStorageMock.get(any())).called(1);
        },
      );

      test('não deve sobrescrever token já existente', () async {
        viewmodel.token = 'token_antigo';

        when(
          () => localStorageMock.get(any()),
        ).thenAnswer((_) async => 'token_novo');

        await viewmodel.loadToken();

        expect(viewmodel.token, 'token_antigo');

        verify(() => localStorageMock.get(any())).called(1);
      });
    });

    group('logout', () {
      test('deve realizar logout com sucesso', () async {
        viewmodel.token = 'token123';

        when(
          () => repositoryMock.logout(),
        ).thenAnswer((_) async => Success(unit));

        when(() => localStorageMock.delete(any())).thenAnswer((_) async {});

        await viewmodel.logout();

        expect(viewmodel.serverError, false);
        expect(viewmodel.token, isNull);
        expect(viewmodel.isLoading, false);

        verify(() => repositoryMock.logout()).called(1);

        verify(() => localStorageMock.delete(any())).called(1);

        verifyNever(() => messageMock.showMessageError(any()));
      });

      test('deve exibir erro de logout quando receber RestException 422', () async {
        viewmodel.token = 'token123';

        when(
          () => repositoryMock.logout(),
        ).thenAnswer(
          (_) async => Failure(
            RestException(
              message: TextConstant.errorLogoutMessage,
              statusCode: 422,
            ),
          ),
        );

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.logout();

        expect(viewmodel.serverError, true);
        expect(viewmodel.token, 'token123');
        expect(viewmodel.isLoading, false);

        verify(() => repositoryMock.logout()).called(1);

        verify(
          () => messageMock.showMessageError(
            TextConstant.errorLogoutMessage,
          ),
        ).called(1);

        verifyNever(() => localStorageMock.delete(any()));
      });

      test(
        'deve exibir mensagem genérica quando logout retornar erro 500',
        () async {
          viewmodel.token = 'token123';

          when(
            () => repositoryMock.logout(),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: 'erro interno',
                statusCode: 500,
              ),
            ),
          );

          when(() => messageMock.showMessageError(any())).thenReturn(null);

          await viewmodel.logout();

          verify(
            () => messageMock.showMessageError(
              TextConstant.serverError,
            ),
          ).called(1);

          verifyNever(() => localStorageMock.delete(any()));
        },
      );

      test(
        'deve exibir mensagem de erro inesperado quando logout falhar com Exception',
        () async {
          viewmodel.token = 'token123';

          when(
            () => repositoryMock.logout(),
          ).thenAnswer(
            (_) async => Failure(Exception()),
          );

          when(() => messageMock.showMessageError(any())).thenReturn(null);

          await viewmodel.logout();

          verify(
            () => messageMock.showMessageError(
              TextConstant.unexpectedError,
            ),
          ).called(1);

          verifyNever(() => localStorageMock.delete(any()));
        },
      );
    });
  });
}