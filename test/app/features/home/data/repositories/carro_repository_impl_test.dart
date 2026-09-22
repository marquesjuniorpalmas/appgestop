import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/repositories/carro_repository_impl.dart';
import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';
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
      'deve retornar Success com CarroEntity quando obtiver a carta verde com sucesso',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.car}/carta-verde',
            requiresAuth: true,
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 200,
            data: {
              'data': {
                'carta_verde': 'app/output/2/carro/carta_verde.png',
              },
            },
          ),
        );

        final result = await repository.showCartaVerde();

        expect(result.isSuccess(), isTrue);

        final carro = result.getOrNull();

        expect(carro, isNotNull);
        expect(carro, isA<CarroEntity>());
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
      'deve retornar Failure quando ocorrer erro 401',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.car}/carta-verde',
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

        final result = await repository.showCartaVerde();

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
            '${ApiBackend.car}/carta-verde',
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
      'deve retornar Failure quando ocorrer erro 500',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.car}/carta-verde',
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
}