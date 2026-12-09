import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/mappers/user_player_id_mapper.dart';
import 'package:gestop/app/features/home/data/repositories/user_repository_impl.dart';
import 'package:gestop/app/features/home/domain/entities/user_entity.dart';
import 'package:gestop/app/features/home/domain/params/user/update_player_id_param.dart';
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
          final responseData = <String, dynamic>{
            'data': <String, dynamic>{
              'id': 1,
              'name': 'Lázaro Alexandre',
              'email': 'test@email.com',
              'created_at': '04/06/2026 12:00:00',
              'player_id': 'player-123',
              'reserva_ativa': true,
            },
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
          expect(user?.id, 1);
          expect(user?.name, 'Lázaro Alexandre');
          expect(user?.email, 'test@email.com');
          expect(user?.playerId, 'player-123');
          expect(user?.createdAt, '04/06/2026 12:00:00');
          expect(user?.reservaAtiva, isTrue);

          verify(() => clientService.get(any(), requiresAuth: true)).called(1);
        },
      );

      test('deve retornar Failure com status 401', () async {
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
              statusCode: 401,
            ),
          ),
        );

        final result = await repository.getUser();

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
      });

      test('deve retornar Failure com status 403', () async {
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
              statusCode: 403,
            ),
          ),
        );

        final result = await repository.getUser();

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 403);
        expect(error.message, TextConstant.errorForbiddenMessage);
      });

      test(
        'deve retornar Failure com mensagem customizada quando status for 422',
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
                statusCode: 422,
              ),
            ),
          );

          final result = await repository.getUser();

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 422);
          expect(error.message, TextConstant.errorUserDetailMessage);
        },
      );

      test('deve retornar Failure com status 500', () async {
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
              statusCode: 500,
            ),
          ),
        );

        final result = await repository.getUser();

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);
      });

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

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 500);
          expect(error.message, TextConstant.errorServerMessage);
        },
      );
    });

    group('updatePlayerId', () {
      late UpdatePlayerIdParam param;

      setUp(() {
        param = const UpdatePlayerIdParam(playerId: 'player-456');
      });

      test(
        'deve retornar Success<UserEntity> quando atualizar playerId com sucesso',
        () async {
          final responseData = <String, dynamic>{
            'data': <String, dynamic>{
              'id': 1,
              'name': 'Lázaro Alexandre',
              'email': 'test@email.com',
              'created_at': '04/06/2026 12:00:00',
              'player_id': 'player-456',
              'reserva_ativa': false,
            },
          };

          when(
            () => clientService.patch(
              any(),
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenAnswer(
            (_) async => Response(
              requestOptions: RequestOptions(path: ''),
              data: responseData,
            ),
          );

          final result = await repository.updatePlayerId(param);

          expect(result.isSuccess(), isTrue);

          final user = result.getOrNull();

          expect(user, isA<UserEntity>());
          expect(user?.playerId, 'player-456');
          expect(user?.reservaAtiva, isFalse);

          verify(
            () => clientService.patch(any(), param.toMap(), requiresAuth: true),
          ).called(1);
        },
      );

      test('deve retornar Failure com status 401', () async {
        when(
          () => clientService.patch(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 401,
            ),
          ),
        );

        final result = await repository.updatePlayerId(param);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
      });

      test('deve retornar Failure com status 403', () async {
        when(
          () => clientService.patch(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 403,
            ),
          ),
        );

        final result = await repository.updatePlayerId(param);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 403);
        expect(error.message, TextConstant.errorForbiddenMessage);
      });

      test(
        'deve retornar Failure com mensagem customizada quando status for 422',
        () async {
          when(
            () => clientService.patch(
              any(),
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenThrow(
            DioException(
              requestOptions: RequestOptions(path: ''),
              response: Response(
                requestOptions: RequestOptions(path: ''),
                statusCode: 422,
              ),
            ),
          );

          final result = await repository.updatePlayerId(param);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 422);
          expect(error.message, TextConstant.errorUpdatePlayerIdMessage);
        },
      );

      test('deve retornar Failure com status 500', () async {
        when(
          () => clientService.patch(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 500,
            ),
          ),
        );

        final result = await repository.updatePlayerId(param);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);
      });

      test(
        'deve retornar Failure com status 500 quando DioException não possuir response',
        () async {
          when(
            () => clientService.patch(
              any(),
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenThrow(DioException(requestOptions: RequestOptions(path: '')));

          final result = await repository.updatePlayerId(param);

          final error = result.exceptionOrNull() as RestException;

          expect(error.statusCode, 500);
          expect(error.message, TextConstant.errorServerMessage);
        },
      );
    });
  });
}