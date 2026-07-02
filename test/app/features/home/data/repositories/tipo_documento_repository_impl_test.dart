import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/repositories/tipo_documento_repository_impl.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late TipoDocumentoRepositoryImpl repository;

  const category = 'documentos-pessoais';

  setUp(() {
    clientService = ClientServiceMock();

    repository = TipoDocumentoRepositoryImpl(
      clientService: clientService,
    );
  });

  group('listAllActiveByCategory', () {
    test(
      'deve retornar Success quando listar tipos de documentos ativos com sucesso',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.documentType}/listar-ativos-categoria/$category',
            requiresAuth: true,
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            data: {
              'data': [
                {
                  'id': 1,
                  'nome': 'CPF',
                  'ativo': true,
                  'enviado': true,
                },
                {
                  'id': 2,
                  'nome': 'RG',
                  'ativo': true,
                  'enviado': true,
                },
              ],
            },
          ),
        );

        final result = await repository.listAllActiveByCategory(
          category,
        );

        expect(result.isSuccess(), isTrue);

        final list = result.getOrNull();

        expect(list, isNotNull);
        expect(list!.length, 2);

        expect(list[0].id, 1);
        expect(list[0].nome, 'CPF');
        expect(list[0].ativo, true);
        expect(list[0].enviado, true);

        expect(list[1].id, 2);
        expect(list[1].nome, 'RG');
        expect(list[1].ativo, true);
        expect(list[1].enviado, true);

        verify(
          () => clientService.get(
            '${ApiBackend.documentType}/listar-ativos-categoria/$category',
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
            '${ApiBackend.documentType}/listar-ativos-categoria/$category',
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

        final result = await repository.listAllActiveByCategory(
          category,
        );

        expect(result.isSuccess(), isTrue);

        final list = result.getOrNull();

        expect(list, isNotNull);
        expect(list, isEmpty);

        verify(
          () => clientService.get(
            '${ApiBackend.documentType}/listar-ativos-categoria/$category',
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
            '${ApiBackend.documentType}/listar-ativos-categoria/$category',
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

        final result = await repository.listAllActiveByCategory(
          category,
        );

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 422);
        expect(
          error.message,
          TextConstant.errorDocumentTypeListMessage,
        );
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 401',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.documentType}/listar-ativos-categoria/$category',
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

        final result = await repository.listAllActiveByCategory(
          category,
        );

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
            '${ApiBackend.documentType}/listar-ativos-categoria/$category',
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

        final result = await repository.listAllActiveByCategory(
          category,
        );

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
      'deve enviar a categoria corretamente para a api',
      () async {
        const customCategory = 'cnh';

        when(
          () => clientService.get(
            '${ApiBackend.documentType}/listar-ativos-categoria/$customCategory',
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

        await repository.listAllActiveByCategory(
          customCategory,
        );

        verify(
          () => clientService.get(
            '${ApiBackend.documentType}/listar-ativos-categoria/$customCategory',
            requiresAuth: true,
          ),
        ).called(1);
      },
    );
  });
}