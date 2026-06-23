import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/repositories/categoria_tipo_documento_repository_impl.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late CategoriaTipoDocumentoRepositoryImpl repository;

  setUp(() {
    clientService = ClientServiceMock();

    repository = CategoriaTipoDocumentoRepositoryImpl(
      clientService: clientService,
    );
  });

  group('listAllActive', () {
    test(
      'deve retornar Success quando listar categorias ativas com sucesso',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.categoryDocumentType}/listar-ativos',
            requiresAuth: true,
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            data: {
              'data': [
                {
                  'id': 1,
                  'nome': 'Documentos Pessoais',
                  'ativo': true,
                },
                {
                  'id': 2,
                  'nome': 'Veículos',
                  'ativo': true,
                },
              ],
            },
          ),
        );

        final result = await repository.listAllActive();

        expect(result.isSuccess(), isTrue);

        final list = result.getOrNull();

        expect(list, isNotNull);
        expect(list!.length, 2);

        expect(list[0].id, 1);
        expect(list[0].nome, 'Documentos Pessoais');
        expect(list[0].ativo, true);

        expect(list[1].id, 2);
        expect(list[1].nome, 'Veículos');
        expect(list[1].ativo, true);

        verify(
          () => clientService.get(
            '${ApiBackend.categoryDocumentType}/listar-ativos',
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Success quando lista estiver vazia',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.categoryDocumentType}/listar-ativos',
            requiresAuth: true,
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            data: {
              'data': [],
            },
          ),
        );

        final result = await repository.listAllActive();

        expect(result.isSuccess(), isTrue);

        final list = result.getOrNull();

        expect(list, isNotNull);
        expect(list, isEmpty);

        verify(
          () => clientService.get(
            '${ApiBackend.categoryDocumentType}/listar-ativos',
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
            '${ApiBackend.categoryDocumentType}/listar-ativos',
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

        final result = await repository.listAllActive();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 422);
        expect(
          error.message,
          TextConstant.errorCategoryDocumentTypeListMessage,
        );
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 401',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.categoryDocumentType}/listar-ativos',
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

        final result = await repository.listAllActive();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
        expect(
          error.message,
          TextConstant.errorSessionLoginMessage,
        );
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 500',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.categoryDocumentType}/listar-ativos',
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

        final result = await repository.listAllActive();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
        expect(
          error.message,
          TextConstant.errorServerMessage,
        );
      },
    );

    test(
      'deve chamar endpoint correto uma única vez',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.categoryDocumentType}/listar-ativos',
            requiresAuth: true,
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            data: {
              'data': [],
            },
          ),
        );

        await repository.listAllActive();

        verify(
          () => clientService.get(
            '${ApiBackend.categoryDocumentType}/listar-ativos',
            requiresAuth: true,
          ),
        ).called(1);
      },
    );
  });
}