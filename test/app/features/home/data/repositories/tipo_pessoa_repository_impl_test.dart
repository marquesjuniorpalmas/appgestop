import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/repositories/tipo_pessoa_repository_impl.dart';
import 'package:gestop/app/features/home/domain/entities/tipo_pessoa_entity.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late TipoPessoaRepositoryImpl repository;

  setUp(() {
    clientService = ClientServiceMock();
    repository = TipoPessoaRepositoryImpl(
      clientService: clientService,
    );
  });

  group('listAllActive', () {
    test(
      'deve retornar Success com lista de TipoPessoaEntity quando a requisição for bem-sucedida',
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
                  'nome': 'Pessoa Física',
                },
                {
                  'id': 2,
                  'nome': 'Pessoa Jurídica',
                },
              ],
            },
          ),
        );

        final result = await repository.listAllActive();

        expect(result.isSuccess(), isTrue);

        final lista = result.getOrNull();

        expect(lista, isNotNull);
        expect(lista, isA<List<TipoPessoaEntity>>());
        expect(lista!.length, 2);
        expect(lista[0].id, 1);
        expect(lista[0].nome, 'Pessoa Física');
        expect(lista[1].id, 2);
        expect(lista[1].nome, 'Pessoa Jurídica');

        verify(
          () => clientService.get(
            '${ApiBackend.personType}/listar-ativos',
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro de requisição com DioException (status 400)',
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
              statusCode: 400,
            ),
          ),
        );

        final result = await repository.listAllActive();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 400);

        verify(
          () => clientService.get(
            '${ApiBackend.personType}/listar-ativos',
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 500 no servidor',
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

        final result = await repository.listAllActive();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);
      },
    );
  });
}