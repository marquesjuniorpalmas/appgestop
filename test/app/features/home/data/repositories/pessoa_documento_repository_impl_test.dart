import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/repositories/pessoa_documento_repository_impl.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';
import 'package:gestop/app/features/home/domain/params/pessoa_documento/pessoa_documento_register_param.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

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
      'deve retornar Success(unit) quando cadastro for realizado com sucesso',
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
            statusCode: 200,
            data: {},
          ),
        );

        final result = await repository.registerMe(param);

        expect(result.isSuccess(), isTrue);
        expect(result.getOrNull(), equals(unit));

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
          TextConstant.errorPersonDocumentSaveMessage,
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

  group('listMe', () {
    test(
      'deve retornar Success com a lista de PessoaDocumentoEntity quando a busca for realizada com sucesso',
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
            data: {
              'data': [
                {
                  'id': 705,
                  'pessoa_id': 10646,
                  'tipo_documentos_id': 5,
                  'tipo_documento_nome': 'Condutor-anexo cartão tvde',
                  'caminho': 'app/output/2/condutor/10646/07-09-2026_12-58-55_TCC TADS IFRN 2026 _ LÁZARO LUIS MARTINS ALEXANDRE Final.pdf',
                  'status': 'Iniciado - Aguardando Parceiro',
                  'status_id': '1',
                  'observacao': 'Qualquer Coisa',
                },
                {
                  'id': 701,
                  'pessoa_id': 10646,
                  'tipo_documentos_id': 7,
                  'tipo_documento_nome': 'Viatura-carta cedência',
                  'caminho': 'app/output/2/condutor/10646/02-09-2026_13-56-39_TCC TADS IFRN 2026 _ LÁZARO LUIS MARTINS ALEXANDRE Final.pdf',
                  'status': 'Iniciado - Aguardando Parceiro',
                  'status_id': '1',
                  'observacao': 'Qualquer Coisa',
                },
                {
                  'id': 700,
                  'pessoa_id': 10646,
                  'tipo_documentos_id': 1,
                  'tipo_documento_nome': 'Condutor-anexo cartão identificação (frente)',
                  'caminho': 'app/output/2/condutor/10646/02-09-2026_13-45-21_WhatsApp Image 2026-08-28 at 11.35.01.jpeg',
                  'status': 'Iniciado - Aguardando Parceiro',
                  'status_id': '1',
                  'observacao': null,
                },
                {
                  'id': 699,
                  'pessoa_id': 10646,
                  'tipo_documentos_id': 1,
                  'tipo_documento_nome': 'Condutor-anexo cartão identificação (frente)',
                  'caminho': 'app/output/2/condutor/10646/02-09-2026_13-26-06_WhatsApp Image 2026-08-28 at 11.35.01.jpeg',
                  'status': 'Iniciado - Aguardando Parceiro',
                  'status_id': '1',
                  'observacao': null,
                },
              ],
            },
          ),
        );

        final result = await repository.listMe();

        expect(result.isSuccess(), isTrue);

        final list = result.getOrNull();

        expect(list, isA<List<PessoaDocumentoEntity>>());
        expect(list?.length, 4);

        final firstItem = list?.first;
        expect(firstItem?.id, 705);
        expect(firstItem?.pessoaId, 10646);
        expect(firstItem?.tipoDocumentosId, 5);
        expect(firstItem?.tipoDocumentoNome, 'Condutor-anexo cartão tvde');
        expect(firstItem?.status, 'Iniciado - Aguardando Parceiro');
        expect(firstItem?.statusId, '1');
        expect(firstItem?.observacao, 'Qualquer Coisa');

        final nullObsItem = list?[2];
        expect(nullObsItem?.id, 700);
        expect(nullObsItem?.observacao, isNull);

        verify(
          () => clientService.get(
            any(),
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro 401 na listagem',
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
      'deve retornar Failure quando ocorrer erro 500 na listagem',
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
}