import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/repositories/tipo_documento_repository_impl.dart';
import 'package:gestop/app/features/home/domain/entities/tipo_documento_geral_entity.dart';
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
                  'reenvio': false,
                },
                {
                  'id': 2,
                  'nome': 'RG',
                  'ativo': true,
                  'enviado': true,
                  'reenvio': true,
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
        expect(list[0].reenvio, false);

        expect(list[1].id, 2);
        expect(list[1].nome, 'RG');
        expect(list[1].ativo, true);
        expect(list[1].enviado, true);
        expect(list[1].reenvio, true);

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

  group('generalInformations', () {
    test(
      'deve retornar Success quando obter informações gerais dos tipos de documentos com sucesso',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.documentType}/listar-me',
            requiresAuth: true,
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            data: {
              'data': {
                'total': 19,
                'sent': 4,
                'validated': 0,
                'under_review': 4,
                'expired': 0,
                'pending': 15,
                'person_type': 1, 
                'has_morada': false,
                'has_carro': false,
              },
            },
          ),
        );

        final result = await repository.generalInformations();

        expect(result.isSuccess(), isTrue);

        final entity = result.getOrNull();

        expect(entity, isNotNull);
        expect(entity, isA<TipoDocumentoGeralEntity>());
        expect(entity?.total, 19);
        expect(entity?.sent, 4);
        expect(entity?.personType, 1);

        verify(
          () => clientService.get(
            '${ApiBackend.documentType}/listar-me',
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 401 em generalInformations',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.documentType}/listar-me',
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

        final result = await repository.generalInformations();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 401);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 500 em generalInformations',
      () async {
        when(
          () => clientService.get(
            '${ApiBackend.documentType}/listar-me',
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

        final result = await repository.generalInformations();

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