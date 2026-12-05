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

class ResultMessageServiceMock extends Mock implements ResultMessageService {}

class UserEntityMock extends Mock implements UserEntity {}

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
      test(
        'deve carregar usuário com sucesso e gerenciar isLoading corretamente',
        () async {
          const user = UserEntity(
            id: 1,
            name: 'Lázaro Alexandre',
            email: 'test@email.com',
            playerId: 'player-123',
            createdAt: '22:58 08/06/2026',
            reservaAtiva: true,
          );

          when(
            () => repositoryMock.getUser(),
          ).thenAnswer((_) async => const Success(user));

          final future = viewmodel.details();

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.serverError, isFalse);
          expect(viewmodel.isLoading, isFalse);

          expect(viewmodel.user, isNotNull);
          expect(viewmodel.user?.id, 1);
          expect(viewmodel.user?.name, 'Lázaro Alexandre');
          expect(viewmodel.user?.email, 'test@email.com');
          expect(viewmodel.user?.playerId, 'player-123');
          expect(viewmodel.user?.reservaAtiva, isTrue);

          verify(() => repositoryMock.getUser()).called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve exibir erro customizado quando receber RestException 422',
        () async {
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

          when(
            () => messageMock.showMessageError(any()),
          ).thenAnswer((_) async {});

          final future = viewmodel.details();

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.user, isNull);
          expect(viewmodel.isLoading, isFalse);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorUserDetailMessage,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir mensagem genérica quando receber RestException 500',
        () async {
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

          when(
            () => messageMock.showMessageError(any()),
          ).thenAnswer((_) async {});

          final future = viewmodel.details();

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.isLoading, isFalse);

          verify(
            () => messageMock.showMessageError(
              TextConstant.serverError,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir erro inesperado quando não receber RestException',
        () async {
          when(
            () => repositoryMock.getUser(),
          ).thenAnswer(
            (_) async => Failure(Exception()),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenAnswer((_) async {});

          final future = viewmodel.details();

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.isLoading, isFalse);

          verify(
            () => messageMock.showMessageError(
              TextConstant.unexpectedError,
            ),
          ).called(1);
        },
      );
    });

    group('updatePlayerId', () {
      late UpdatePlayerIdParam param;

      setUp(() {
        param = const UpdatePlayerIdParam(
          playerId: 'player-999',
        );
      });

      test(
        'deve atualizar playerId com sucesso e gerenciar isLoading corretamente',
        () async {
          const user = UserEntity(
            id: 1,
            name: 'Lázaro Alexandre',
            email: 'test@email.com',
            playerId: 'player-999',
            createdAt: '22:58 08/06/2026',
            reservaAtiva: false,
          );

          when(
            () => repositoryMock.updatePlayerId(param),
          ).thenAnswer((_) async => const Success(user));

          final future = viewmodel.updatePlayerId(param);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.serverError, isFalse);
          expect(viewmodel.isLoading, isFalse);

          expect(viewmodel.user, isNotNull);
          expect(viewmodel.user?.playerId, 'player-999');
          expect(viewmodel.user?.reservaAtiva, isFalse);

          verify(() => repositoryMock.updatePlayerId(param)).called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve exibir erro customizado quando receber RestException 422',
        () async {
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

          when(
            () => messageMock.showMessageError(any()),
          ).thenAnswer((_) async {});

          final future = viewmodel.updatePlayerId(param);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.isLoading, isFalse);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorUpdatePlayerIdMessage,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir mensagem genérica quando receber RestException 500',
        () async {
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

          when(
            () => messageMock.showMessageError(any()),
          ).thenAnswer((_) async {});

          final future = viewmodel.updatePlayerId(param);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.isLoading, isFalse);

          verify(
            () => messageMock.showMessageError(
              TextConstant.serverError,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir erro inesperado quando não receber RestException',
        () async {
          when(
            () => repositoryMock.updatePlayerId(param),
          ).thenAnswer(
            (_) async => Failure(Exception()),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenAnswer((_) async {});

          final future = viewmodel.updatePlayerId(param);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.isLoading, isFalse);

          verify(
            () => messageMock.showMessageError(
              TextConstant.unexpectedError,
            ),
          ).called(1);
        },
      );
    });

    group('clean', () {
      test('deve redefinir o objeto user para null quando executado', () {
        viewmodel.user = UserEntityMock();

        viewmodel.clean();

        expect(viewmodel.user, isNull);
      });
    });
  });
}