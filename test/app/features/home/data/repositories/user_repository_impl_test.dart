import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/features/home/data/repositories/user_repository_impl.dart';
import 'package:gestop/app/features/home/domain/entities/user_entity.dart';
import 'package:gestop/app/features/home/domain/repository/user_repository.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late UserRepository repository;

  setUp(() {
    clientService = ClientServiceMock();
    repository = UserRepositoryImpl(clientService: clientService);
  });

  group('UserRepositoryImpl', () {
    group('getUser', () {
      test(
        'deve retornar Success<UserEntity> quando buscar usuário com sucesso',
        () async {
          final responseData = {
            'id': '1',
            'nome': 'Lázaro Alexandre',
            'email': 'test@email.com',
            'dt_cadastro': '04/06/2026 12:00:00',
            'player_id': 'player-123',
          };

          when(
            () => clientService.get(
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenAnswer(
            (_) async => Response(
              requestOptions: RequestOptions(path: ''),
              data: responseData,
            ),
          );

          final result = await repository.getUser();

          expect(result.isSuccess(), isTrue);

          final user = result.getOrNull();

          expect(user, isA<UserEntity>());
          expect(user?.id, '1');
          expect(user?.nome, 'Lázaro Alexandre');
          expect(user?.email, 'test@email.com');
          expect(user?.playerId, 'player-123');

          expect(user?.dtCadastro, DateTime(2026, 6, 4, 12, 0, 0));

          verify(() => clientService.get(any(), requiresAuth: true)).called(1);
        },
      );
      test(
        'deve retornar Failure<RestException> quando ocorrer DioException com response',
        () async {
          when(
            () => clientService.get(
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenThrow(
            DioException(
              requestOptions: RequestOptions(path: ''),
              response: Response(
                requestOptions: RequestOptions(path: ''),
                statusCode: 404,
              ),
            ),
          );

          final result = await repository.getUser();

          expect(result.isError(), isTrue);
          expect(result.exceptionOrNull(), isA<RestException>());

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 404);

          verify(() => clientService.get(any(), requiresAuth: true)).called(1);
        },
      );

      test(
        'deve retornar Failure com status 500 quando DioException não possuir response',
        () async {
          when(
            () => clientService.get(
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenThrow(DioException(requestOptions: RequestOptions(path: '')));

          final result = await repository.getUser();

          expect(result.isError(), isTrue);
          expect(result.exceptionOrNull(), isA<RestException>());

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 500);

          verify(() => clientService.get(any(), requiresAuth: true)).called(1);
        },
      );
    });
  });
}
