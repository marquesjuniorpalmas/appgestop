import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/repositories/cartao_frota_repository_impl.dart';
import 'package:gestop/app/features/home/domain/entities/cartao_frota_entity.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late CartaoFrotaRepositoryImpl repository;

  setUp(() {
    clientService = ClientServiceMock();
    repository = CartaoFrotaRepositoryImpl(
      clientService: clientService,
    );
  });

  group('listMe', () {
    test(
      'deve retornar Success com List<CartaoFrotaEntity> quando listar os cartões de frota com sucesso',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.fleetCard}/listar',
            requiresAuth: true,
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 200,
            data: {
              'data': [
                {
                  'id': 1,
                  'administradora': 'Visa',
                  'cartao': '1234567890123456',
                  'validade': '12/28',
                  'pin': '1234',
                  'frota': 'Frota A',
                  'situacao': 'Ativo',
                },
                {
                  'id': 2,
                  'administradora': 'Mastercard',
                  'cartao': '9876543210987654',
                  'validade': '10/27',
                  'pin': '4321',
                  'frota': 'Frota B',
                  'situacao': 'Inativo',
                },
              ],
            },
          ),
        );

        final result = await repository.listMe();

        expect(result.isSuccess(), isTrue);

        final list = result.getOrNull();

        expect(list, isNotNull);
        expect(list, isA<List<CartaoFrotaEntity>>());
        expect(list!.length, 2);

        expect(list[0].id, 1);
        expect(list[0].administradora, 'Visa');
        expect(list[0].cartao, '1234567890123456');
        expect(list[0].validade, '12/28');
        expect(list[0].pin, '1234');
        expect(list[0].frota, 'Frota A');
        expect(list[0].situacao, 'Ativo');

        expect(list[1].id, 2);
        expect(list[1].administradora, 'Mastercard');
        expect(list[1].situacao, 'Inativo');

        verify(
          () => clientService.get(
            '${ApiBackend.fleetCard}/listar',
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Success com lista vazia quando não houver cartões de frota',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.fleetCard}/listar',
            requiresAuth: true,
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 200,
            data: {
              'data': [],
            },
          ),
        );

        final result = await repository.listMe();

        expect(result.isSuccess(), isTrue);

        final list = result.getOrNull();

        expect(list, isNotNull);
        expect(list, isEmpty);

        verify(
          () => clientService.get(
            '${ApiBackend.fleetCard}/listar',
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 401',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.fleetCard}/listar',
            requiresAuth: true,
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
      'deve retornar Failure quando ocorrer erro 422',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.fleetCard}/listar',
            requiresAuth: true,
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
          TextConstant.errorDocumentFleetCardListMessage,
        );
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 500',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.fleetCard}/listar',
            requiresAuth: true,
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
}