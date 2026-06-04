
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/entities/user_entity.dart';
import 'package:gestop/app/features/home/domain/repository/user_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/user_viewmodel.dart';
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
          id: '1',
          nome: 'Lázaro Alexandre',
          email: 'test@email.com',
          playerId: 'player-123',
          dtCadastro: DateTime(2026, 6, 4, 12, 0, 0),
        );

        when(
          () => repositoryMock.getUser(),
        ).thenAnswer((_) async => Success(user));

        await viewmodel.details();

        expect(viewmodel.serverError, false);
        expect(viewmodel.isLoading, false);

        expect(viewmodel.user, isNotNull);
        expect(viewmodel.user?.id, '1');
        expect(viewmodel.user?.nome, 'Lázaro Alexandre');
        expect(viewmodel.user?.email, 'test@email.com');
        expect(viewmodel.user?.playerId, 'player-123');

        verify(() => repositoryMock.getUser()).called(1);

        verifyNever(() => messageMock.showMessageError(any()));
      });

      test('deve exibir erro quando busca do usuário falhar', () async {
        when(
          () => repositoryMock.getUser(),
        ).thenAnswer((_) async => Failure(Exception()));

        when(() => messageMock.showMessageError(any())).thenReturn(null);

        await viewmodel.details();

        expect(viewmodel.serverError, true);
        expect(viewmodel.user, isNull);
        expect(viewmodel.isLoading, false);

        verify(() => repositoryMock.getUser()).called(1);

        verify(() => messageMock.showMessageError(any())).called(1);
      });
    });
  });
}