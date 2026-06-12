import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/repositories/pessoa_documento_repository_impl.dart';
import 'package:gestop/app/features/home/domain/params/pessoa_documento/pessoa_documento_register_param.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late PessoaDocumentoRepositoryImpl repository;
  late PessoaDocumentoRegisterParam param;
  late File documento;

  setUp(() async {
    clientService = ClientServiceMock();

    repository = PessoaDocumentoRepositoryImpl(
      clientService: clientService,
    );

    final tempDir = await Directory.systemTemp.createTemp();

    documento = File('${tempDir.path}/documento.pdf');

    await documento.writeAsBytes([
      1,
      2,
      3,
      4,
    ]);

    param = PessoaDocumentoRegisterParam(
      tipoDocumento: 'CNH - Frente',
      documento: documento,
      observacao: 'Observação teste',
    );
  });

  group('registerMe', () {
    test(
      'deve retornar Success quando cadastro for realizado com sucesso',
      () async {
        when(
          () => clientService.post(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
            contentType: any(named: 'contentType'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            data: {
              'data': {
                'id': 1,
                'pessoa_id': 10,
                'pessoa_documentos_id': 5,
                'caminho': '/storage/documentos/teste.pdf',
                'status': 'iniciado',
                'observacao': 'Observação teste',
              },
            },
          ),
        );

        final result = await repository.registerMe(param);

        expect(result.isSuccess(), isTrue);

        final entity = result.getOrNull();

        expect(entity?.id, 1);
        expect(entity?.pessoaId, 10);
        expect(entity?.pessoaDocumentosId, 5);
        expect(entity?.caminho, '/storage/documentos/teste.pdf');
        expect(
          entity?.status,
          'iniciado',
        );
        expect(
          entity?.observacao,
          'Observação teste',
        );

        verify(
          () => clientService.post(
            any(),
            any(),
            requiresAuth: true,
            contentType: 'multipart/form-data',
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 422',
      () async {
        when(
          () => clientService.post(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
            contentType: any(named: 'contentType'),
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

        final result = await repository.registerMe(param);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 422);
        expect(
          error.message,
          TextConstant.errorPessoaDocumentoSaveMessage,
        );
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 401',
      () async {
        when(
          () => clientService.post(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
            contentType: any(named: 'contentType'),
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

        final result = await repository.registerMe(param);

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
          () => clientService.post(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
            contentType: any(named: 'contentType'),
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

        final result = await repository.registerMe(param);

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