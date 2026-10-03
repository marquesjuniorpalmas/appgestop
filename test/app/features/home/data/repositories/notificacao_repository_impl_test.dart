import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/repositories/notificacao_repository_impl.dart';
import 'package:gestop/app/features/home/domain/entities/notificacao_geral_entity.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late NotificacaoRepositoryImpl repository;

  setUp(() {
    clientService = ClientServiceMock();

    repository = NotificacaoRepositoryImpl(
      clientService: clientService,
    );
  });

  group('listMe', () {
    test(
      'deve retornar Success com NotificacaoGeralEntity quando listar notificações com sucesso',
      () async {
        when(
          () => clientService.get(
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            data: {
              'data': [
                {
                  'id': 1,
                  'subject': 'Título',
                  'message': 'Mensagem',
                  'dt_message': '14:50 15/06/2026',
                  'action_url': '/rota',
                  'checked': 'N',
                },
              ],
              'pagination': {
                'current_page': 1,
                'per_page': 10,
                'total_items': 1,
                'total_pages': 1,
              },
            },
          ),
        );

        final result = await repository.listMe();

        expect(result.isSuccess(), isTrue);

        final entity = result.getOrNull();

        expect(entity, isA<NotificacaoGeralEntity>());
        expect(entity, isNotNull);
        expect(entity!.data.length, 1);
        expect(entity.data.first.id, 1);
        expect(entity.data.first.subject, 'Título');
        expect(entity.data.first.message, 'Mensagem');
        expect(entity.data.first.dtMessage, '14:50 15/06/2026');
        expect(entity.data.first.actionUrl, '/rota');
        expect(entity.data.first.checked, 'N');
        expect(entity.pagination?.currentPage, 1);

        verify(
          () => clientService.get(
            any(),
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 422',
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

        final result = await repository.listMe();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 422);
        expect(
          error.message,
          TextConstant.errorNofticationListMessage,
        );
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 401',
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
              statusCode: 401,
            ),
          ),
        );

        final result = await repository.listMe();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 500',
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
              statusCode: 500,
            ),
          ),
        );

        final result = await repository.listMe();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(
          error.message,
          TextConstant.errorServerMessage,
        );
      },
    );
  });

  group('markAllAsRead', () {
    test(
      'deve retornar Success com NotificacaoGeralEntity quando marcar todas notificações como lidas',
      () async {
        when(
          () => clientService.patch(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            data: {
              'data': [
                {
                  'id': 1,
                  'subject': 'Título',
                  'message': 'Mensagem',
                  'dt_message': '14:50 15/06/2026',
                  'action_url': null,
                  'checked': 'Y',
                },
              ],
            },
          ),
        );

        final result = await repository.markAllAsRead();

        expect(result.isSuccess(), isTrue);

        final entity = result.getOrNull();

        expect(entity, isA<NotificacaoGeralEntity>());
        expect(entity, isNotNull);
        expect(entity!.data.length, 1);
        expect(entity.data.first.id, 1);
        expect(entity.data.first.checked, 'Y');

        verify(
          () => clientService.patch(
            any(),
            any(),
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 422',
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

        final result = await repository.markAllAsRead();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 422);
        expect(
          error.message,
          TextConstant.errorNofticationUpdateMessage,
        );
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 401',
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
              statusCode: 401,
            ),
          ),
        );

        final result = await repository.markAllAsRead();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 500',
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
              statusCode: 500,
            ),
          ),
        );

        final result = await repository.markAllAsRead();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(
          error.message,
          TextConstant.errorServerMessage,
        );
      },
    );
  });

  group('markAsRead', () {
    test(
      'deve retornar Success quando marcar notificação como lida',
      () async {
        when(
          () => clientService.patch(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            data: {
              'data': {
                'id': 1,
                'subject': 'Título',
                'message': 'Mensagem',
                'dt_message': '14:50 15/06/2026',
                'action_url': null,
                'checked': 'Y',
              },
            },
          ),
        );

        final result = await repository.markAsRead(1);

        expect(result.isSuccess(), isTrue);

        final notificacao = result.getOrNull();

        expect(notificacao, isNotNull);
        expect(notificacao!.id, 1);
        expect(notificacao.subject, 'Título');
        expect(notificacao.message, 'Mensagem');
        expect(notificacao.dtMessage, '14:50 15/06/2026');
        expect(notificacao.actionUrl, isNull);
        expect(notificacao.checked, 'Y');

        verify(
          () => clientService.patch(
            any(),
            any(),
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 422',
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

        final result = await repository.markAsRead(1);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 422);
        expect(
          error.message,
          TextConstant.errorNofticationUpdateMessage,
        );
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 401',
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
              statusCode: 401,
            ),
          ),
        );

        final result = await repository.markAsRead(1);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 500',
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
              statusCode: 500,
            ),
          ),
        );

        final result = await repository.markAsRead(1);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(
          error.message,
          TextConstant.errorServerMessage,
        );
      },
    );
  });
}