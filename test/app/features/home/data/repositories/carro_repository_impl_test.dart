import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/repositories/carro_repository_impl.dart';
import 'package:gestop/app/features/home/domain/entities/carro_carta_verde_entity.dart';
import 'package:gestop/app/features/home/domain/entities/carro_geral_entity.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late CarroRepositoryImpl repository;

  setUp(() {
    clientService = ClientServiceMock();
    repository = CarroRepositoryImpl(
      clientService: clientService,
    );
  });

  group('showCartaVerde', () {
    test(
      'deve retornar Success com CarroCartaVerdeEntity quando obtiver a carta verde com sucesso',
      () async {
        when(
          () => clientService.get(
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 200,
            data: <String, dynamic>{
              'data': <String, dynamic>{
                'id': 1,
                'carta_verde': 'app/output/2/carro/carta_verde.png',
              },
            },
          ),
        );

        final result = await repository.showCartaVerde();

        expect(result.isSuccess(), isTrue);

        final carro = result.getOrNull();

        expect(carro, isNotNull);
        expect(carro, isA<CarroCartaVerdeEntity>());
        expect(carro?.cartaVerde, 'app/output/2/carro/carta_verde.png');

        verify(
          () => clientService.get(
            '${ApiBackend.car}/carta-verde',
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 401 em showCartaVerde',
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

        final result = await repository.showCartaVerde();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 422 em showCartaVerde',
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

        final result = await repository.showCartaVerde();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 422);
        expect(
          error.message,
          TextConstant.errorDocumentDetailMessage,
        );
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 500 em showCartaVerde',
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

        final result = await repository.showCartaVerde();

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

  group('listAll', () {
    final tCarroListResponseJson = <String, dynamic>{
      'data': [
        <String, dynamic>{
          'id': 1,
          'marca': 'Toyota',
          'modelo': 'Corolla',
          'reservou_carro': false,
          'tem_carro_reservado': false,
          'status': 'ativo',
        },
      ],
      'pagination': <String, dynamic>{
        'current_page': 1,
        'per_page': 10,
        'total_items': 1,
        'total_pages': 1,
      },
    };

    test(
      'deve retornar Success com CarroGeralEntity usando page e perPage padrão',
      () async {
        when(
          () => clientService.get(
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 200,
            data: tCarroListResponseJson,
          ),
        );

        final result = await repository.listAll(page: 1);

        expect(result.isSuccess(), isTrue);

        final carroGeral = result.getOrNull();

        expect(carroGeral, isNotNull);
        expect(carroGeral, isA<CarroGeralEntity>());
        expect(carroGeral?.data.length, 1);
        expect(carroGeral?.data.first.marca, 'Toyota');
        expect(carroGeral?.data.first.status, 'ativo');
        expect(carroGeral?.data.first.reservouCarro, isFalse);
        expect(carroGeral?.data.first.temCarroReservado, isFalse);

        verify(
          () => clientService.get(
            '${ApiBackend.car}/listar?page=1&per_page=10',
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve enviar page e perPage customizados na URL',
      () async {
        when(
          () => clientService.get(
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 200,
            data: tCarroListResponseJson,
          ),
        );

        final result = await repository.listAll(page: 2, perPage: 25);

        expect(result.isSuccess(), isTrue);

        verify(
          () => clientService.get(
            '${ApiBackend.car}/listar?page=2&per_page=25',
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure com mensagem customizada quando ocorrer erro 422 em listAll',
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

        final result = await repository.listAll(page: 1);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 422);
        expect(error.message, TextConstant.errorCarsListMessage);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro ao listar os carros (ex: erro 500)',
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

        final result = await repository.listAll(page: 1);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);
      },
    );
  });
}