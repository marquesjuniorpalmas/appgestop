import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/services/local/local_storage_service.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/value_objects/email_value_object.dart';
import 'package:gestop/app/features/auth/domain/params/user_login_param.dart';
import 'package:gestop/app/features/auth/domain/repositories/user_repository.dart';
import 'package:gestop/app/features/auth/presentation/viewmodels/user_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class UserRepositoryMock extends Mock implements UserRepository {}

class LocalStorageServiceMock extends Mock implements LocalStorageService {}

class ResultMessageServiceMock extends Mock implements ResultMessageService {}

void main() {
  late UserRepositoryMock repositoryMock;
  late LocalStorageServiceMock localStorageMock;
  late ResultMessageServiceMock messageMock;
  late UserViewmodel viewmodel;

  setUp(() {
    repositoryMock = UserRepositoryMock();
    localStorageMock = LocalStorageServiceMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = UserViewmodel(
      userRepository: repositoryMock,
      localStorageService: localStorageMock,
      resultMessageService: messageMock,
    );
  });

  group('UserViewmodel', () {
    group('login', () {
      late UserLoginParam param;

      setUp(() {
        param = UserLoginParam(
          email: EmailValueObject('teste@email.com'),
          password: '123456',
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

      test('deve retornar erro quando login falhar', () async {
        when(
          () => repositoryMock.login(param),
        ).thenAnswer((_) async => Failure(Exception()));

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.login(param);

        expect(viewmodel.serverError, true);
        expect(viewmodel.token, isNull);
        expect(viewmodel.isLoading, false);

        verify(() => repositoryMock.login(param)).called(1);

        verify(() => messageMock.showMessageError(any())).called(1);

        verifyNever(() => localStorageMock.put(any(), any()));
      });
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

      test('deve exibir erro quando logout falhar', () async {
        viewmodel.token = 'token123';

        when(
          () => repositoryMock.logout(),
        ).thenAnswer((_) async => Failure(Exception()));

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.logout();

        expect(viewmodel.serverError, true);

        // mantém o token porque o logout falhou
        expect(viewmodel.token, 'token123');

        expect(viewmodel.isLoading, false);

        verify(() => repositoryMock.logout()).called(1);

        verify(() => messageMock.showMessageError(any())).called(1);

        verifyNever(() => localStorageMock.delete(any()));
      });
    });
  });
}
