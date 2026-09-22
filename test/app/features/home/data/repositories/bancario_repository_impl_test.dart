import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/repositories/bancario_repository_impl.dart';
import 'package:gestop/app/features/home/domain/entities/bancario_entity.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late BancarioRepositoryImpl repository;

  setUp(() {
    clientService = ClientServiceMock();
    repository = BancarioRepositoryImpl(
      clientService: clientService,
    );
  });

  group('showMe', () {
    test(
      'deve retornar Success com BancarioEntity quando obtiver os dados bancários com sucesso',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.banking}/detalhar',
            requiresAuth: true,
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 200,
            data: {
              'data': {
                'id': 1,
                'pessoa_id': 10646,
                'mbway': '+351912345678',
                'iban': 'PT50123456789012345678901',
                'beneficiario': 'Lázaro Martins',
              },
            },
          ),
        );

        final result = await repository.showMe();

        expect(result.isSuccess(), isTrue);

        final bancario = result.getOrNull();

        expect(bancario, isNotNull);
        expect(bancario, isA<BancarioEntity>());
        expect(bancario?.id, 1);
        expect(bancario?.pessoaId, 10646);
        expect(bancario?.mbway, '+351912345678');
        expect(bancario?.iban, 'PT50123456789012345678901');
        expect(bancario?.beneficiario, 'Lázaro Martins');

        verify(
          () => clientService.get(
            '${ApiBackend.banking}/detalhar',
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
            '${ApiBackend.banking}/detalhar',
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

        final result = await repository.showMe();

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
            '${ApiBackend.banking}/detalhar',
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

        final result = await repository.showMe();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 422);
        expect(
          error.message,
          TextConstant.errorDataDetailMessagem,
        );
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 500',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.banking}/detalhar',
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

        final result = await repository.showMe();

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