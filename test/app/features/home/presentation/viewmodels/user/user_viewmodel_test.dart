import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/user_entity.dart';
import 'package:gestop/app/features/home/domain/params/user/update_player_id_param.dart';
import 'package:gestop/app/features/home/domain/repository/user_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/user/user_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class UserRepositoryMock extends Mock implements UserRepository {}

class ResultMessageServiceMock extends Mock
    implements ResultMessageService {}

void main() {
  late UserRepositoryMock repositoryMock;
  late ResultMessageServiceMock messageMock;
  late UserViewmodel viewmodel;

  setUp(() {
    repositoryMock = UserRepositoryMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = UserViewmodel(
      userRepository: repositoryMock,
      resultMessageService: messageMock,
    );
  });

  group('UserViewmodel', () {
    group('details', () {
      test('deve carregar usuário com sucesso', () async {
        final user = UserEntity(
          id: 1,
          name: 'Lázaro Alexandre',
          email: 'test@email.com',
          playerId: 'player-123',
          createdAt: DateTime(2026, 6, 4, 12, 0, 0),
        );

        when(
          () => repositoryMock.getUser(),
        ).thenAnswer((_) async => Success(user));

        await viewmodel.details();

        expect(viewmodel.serverError, false);
        expect(viewmodel.isLoading, false);

        expect(viewmodel.user, isNotNull);
        expect(viewmodel.user?.id, 1);
        expect(viewmodel.user?.name, 'Lázaro Alexandre');
        expect(viewmodel.user?.email, 'test@email.com');
        expect(viewmodel.user?.playerId, 'player-123');

        verify(() => repositoryMock.getUser()).called(1);

        verifyNever(() => messageMock.showMessageError(any()));
      });

      test('deve exibir erro customizado quando receber RestException 422', () async {
        when(
          () => repositoryMock.getUser(),
        ).thenAnswer(
          (_) async => Failure(
            RestException(
              message: TextConstant.errorUserDetailMessage,
              statusCode: 422,
            ),
          ),
        );

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.details();

        expect(viewmodel.serverError, true);
        expect(viewmodel.user, isNull);
        expect(viewmodel.isLoading, false);

        verify(
          () => messageMock.showMessageError(
            TextConstant.errorUserDetailMessage,
          ),
        ).called(1);
      });

      test('deve exibir mensagem genérica quando receber RestException 500', () async {
        when(
          () => repositoryMock.getUser(),
        ).thenAnswer(
          (_) async => Failure(
            RestException(
              message: 'erro interno',
              statusCode: 500,
            ),
          ),
        );

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.details();

        expect(viewmodel.serverError, true);

        verify(
          () => messageMock.showMessageError(
            TextConstant.serverError,
          ),
        ).called(1);
      });

      test('deve exibir erro inesperado quando não receber RestException', () async {
        when(
          () => repositoryMock.getUser(),
        ).thenAnswer(
          (_) async => Failure(Exception()),
        );

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.details();

        expect(viewmodel.serverError, true);

        verify(
          () => messageMock.showMessageError(
            TextConstant.unexpectedError,
          ),
        ).called(1);
      });
    });

    group('updatePlayerId', () {
      late UpdatePlayerIdParam param;

      setUp(() {
        param = UpdatePlayerIdParam(
          playerId: 'player-999',
        );
      });

      test('deve atualizar playerId com sucesso', () async {
        final user = UserEntity(
          id: 1,
          name: 'Lázaro Alexandre',
          email: 'test@email.com',
          playerId: 'player-999',
          createdAt: DateTime(2026, 6, 4, 12, 0, 0),
        );

        when(
          () => repositoryMock.updatePlayerId(param),
        ).thenAnswer((_) async => Success(user));

        await viewmodel.updatePlayerId(param);

        expect(viewmodel.serverError, false);
        expect(viewmodel.isLoading, false);

        expect(viewmodel.user, isNotNull);
        expect(viewmodel.user?.playerId, 'player-999');

        verify(() => repositoryMock.updatePlayerId(param)).called(1);

        verifyNever(() => messageMock.showMessageError(any()));
      });

      test('deve exibir erro customizado quando receber RestException 422', () async {
        when(
          () => repositoryMock.updatePlayerId(param),
        ).thenAnswer(
          (_) async => Failure(
            RestException(
              message: TextConstant.errorUpdatePlayerIdMessage,
              statusCode: 422,
            ),
          ),
        );

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.updatePlayerId(param);

        expect(viewmodel.serverError, true);

        verify(
          () => messageMock.showMessageError(
            TextConstant.errorUpdatePlayerIdMessage,
          ),
        ).called(1);
      });

      test('deve exibir mensagem genérica quando receber RestException 500', () async {
        when(
          () => repositoryMock.updatePlayerId(param),
        ).thenAnswer(
          (_) async => Failure(
            RestException(
              message: 'erro interno',
              statusCode: 500,
            ),
          ),
        );

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.updatePlayerId(param);

        expect(viewmodel.serverError, true);

        verify(
          () => messageMock.showMessageError(
            TextConstant.serverError,
          ),
        ).called(1);
      });

      test('deve exibir erro inesperado quando não receber RestException', () async {
        when(
          () => repositoryMock.updatePlayerId(param),
        ).thenAnswer(
          (_) async => Failure(Exception()),
        );

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.updatePlayerId(param);

        expect(viewmodel.serverError, true);

        verify(
          () => messageMock.showMessageError(
            TextConstant.unexpectedError,
          ),
        ).called(1);
      });
    });
  });
}