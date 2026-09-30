import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/contrato_geral_model.dart';
import 'package:gestop/app/features/home/data/models/contrato_model.dart';
import 'package:gestop/app/features/home/data/repositories/contrato_repository_impl.dart';
import 'package:gestop/app/features/home/domain/entities/contrato_geral_entity.dart';
import 'package:gestop/app/features/home/domain/params/contrato/contrato_register_signature_param.dart';
import 'package:gestop/app/features/home/domain/repository/contrato_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientServiceMock;
  late ContratoRepository repository;
  late ContratoRegisterSignatureParam paramSignature;
  late File arquivoAssinatura;

  setUp(() async {
    clientServiceMock = ClientServiceMock();
    repository = ContratoRepositoryImpl(clientService: clientServiceMock);

    final tempDir = await Directory.systemTemp.createTemp();
    arquivoAssinatura = File('${tempDir.path}/assinatura.png');
    await arquivoAssinatura.writeAsBytes([1, 2, 3, 4]);

    paramSignature = ContratoRegisterSignatureParam(
      id: 10,
      assinatura: arquivoAssinatura,
    );
  });

  group('ContratoRepositoryImpl', () {
    group('getPdfByContratoId', () {
      const tContratoId = 1;
      final tPdfBytes = [37, 80, 68, 70]; 

      test(
        'deve retornar Success<Uint8List> com os bytes do PDF quando obtido com sucesso',
        () async {
          when(
            () => clientServiceMock.get(
              any(),
              requiresAuth: any(named: 'requiresAuth'),
              responseType: any(named: 'responseType'),
            ),
          ).thenAnswer(
            (_) async => Response(
              requestOptions: RequestOptions(path: ''),
              data: tPdfBytes,
            ),
          );

          final result = await repository.getPdfByContratoId(tContratoId);

          expect(result.isSuccess(), isTrue);

          final bytes = result.getOrNull();
          expect(bytes, isA<Uint8List>());
          expect(bytes, equals(Uint8List.fromList(tPdfBytes)));

          verify(
            () => clientServiceMock.get(
              any(),
              requiresAuth: true,
              responseType: ResponseType.bytes,
            ),
          ).called(1);
        },
      );

      test(
        'deve retornar Failure com mensagem customizada de arquivo quando ocorrer erro 422',
        () async {
          when(
            () => clientServiceMock.get(
              any(),
              requiresAuth: any(named: 'requiresAuth'),
              responseType: any(named: 'responseType'),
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

          final result = await repository.getPdfByContratoId(tContratoId);

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;
          expect(error.statusCode, 422);
          expect(error.message, TextConstant.errorLoadingFileMessage);
        },
      );

      test('deve retornar Failure com status 500 no getPdfByContratoId', () async {
        when(
          () => clientServiceMock.get(
            any(),
            requiresAuth: any(named: 'requiresAuth'),
            responseType: any(named: 'responseType'),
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

        final result = await repository.getPdfByContratoId(tContratoId);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);
      });
    });

    group('listMe', () {
      final tContratoGeralJson = {
        'data': [
          {
            'id': 10,
            'situacao_contrato_id': 1,
            'caminhocontrato': '/storage/contratos/10.pdf',
            'data_assinatura': '2026-09-30',
            'vigencia_inicio': '2026-01-01',
            'vigencia_final': '2026-12-31',
            'situacao': {
              'id': 1,
              'nome': 'Ativo',
            },
            'template': {
              'id': 5,
              'nome': 'Contrato Padrão',
              'codigo': 500,
            },
          },
        ],
        'pagination': {
          'current_page': 1,
          'per_page': 10,
          'total_items': 1,
          'total_pages': 1,
        },
      };

      test(
        'deve retornar Success<ContratoGeralEntity> quando a listagem for realizada com sucesso',
        () async {
          when(
            () => clientServiceMock.get(
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenAnswer(
            (_) async => Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 200,
              data: tContratoGeralJson,
            ),
          );

          final result = await repository.listMe();

          expect(result.isSuccess(), isTrue);

          final resposta = result.getOrNull();
          expect(resposta, isA<ContratoGeralEntity>());
          expect(resposta, isA<ContratoGeralModel>());
          expect(resposta?.data.length, 1);

          final firstItem = resposta?.data.first;
          expect(firstItem, isA<ContratoModel>());
          expect(firstItem?.id, 10);
          expect(firstItem?.situacaoContratoId, 1);
          expect(firstItem?.situacao.nome, 'Ativo');
          expect(firstItem?.template.nome, 'Contrato Padrão');
          expect(resposta?.pagination?.currentPage, 1);

          verify(
            () => clientServiceMock.get(
              any(),
              requiresAuth: true,
            ),
          ).called(1);
        },
      );

      test(
        'deve retornar Success com lista data vazia e pagination nula quando a API retornar json sem data e pagination',
        () async {
          when(
            () => clientServiceMock.get(
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenAnswer(
            (_) async => Response(
              requestOptions: RequestOptions(path: ''),
              statusCode: 200,
              data: <String, dynamic>{},
            ),
          );

          final result = await repository.listMe();

          expect(result.isSuccess(), isTrue);

          final resposta = result.getOrNull();
          expect(resposta?.data, isEmpty);
          expect(resposta?.pagination, isNull);

          verify(
            () => clientServiceMock.get(
              any(),
              requiresAuth: true,
            ),
          ).called(1);
        },
      );

      test('deve retornar Failure com status 401 na listagem', () async {
        when(
          () => clientServiceMock.get(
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
      });

      test(
        'deve retornar Failure com mensagem customizada da listagem quando ocorrer erro 422',
        () async {
          when(
            () => clientServiceMock.get(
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

          final result = await repository.listMe();

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;
          expect(error.statusCode, 422);
          expect(error.message, TextConstant.errorContractListMessage);
        },
      );

      test('deve retornar Failure com status 500 na listagem', () async {
        when(
          () => clientServiceMock.get(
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
        expect(error.message, TextConstant.errorServerMessage);
      });
    });

    group('registerSignatureMe', () {
      test(
        'deve retornar Success(unit) quando a assinatura for registrada com sucesso',
        () async {
          when(
            () => clientServiceMock.post(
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

          final result = await repository.registerSignatureMe(paramSignature);

          expect(result.isSuccess(), isTrue);
          expect(result.getOrNull(), equals(unit));

          verify(
            () => clientServiceMock.post(
              any(),
              any(),
              requiresAuth: true,
              contentType: 'multipart/form-data',
            ),
          ).called(1);
        },
      );

      test(
        'deve retornar Failure com mensagem customizada de assinatura quando ocorrer erro 422',
        () async {
          when(
            () => clientServiceMock.post(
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

          final result = await repository.registerSignatureMe(paramSignature);

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;
          expect(error.statusCode, 422);
          expect(error.message, TextConstant.errorContractSignatureMessage);
        },
      );

      test('deve retornar Failure com status 401 no registro de assinatura', () async {
        when(
          () => clientServiceMock.post(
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

        final result = await repository.registerSignatureMe(paramSignature);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 401);
      });

      test('deve retornar Failure com status 500 no registro de assinatura', () async {
        when(
          () => clientServiceMock.post(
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

        final result = await repository.registerSignatureMe(paramSignature);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);
      });
    });
  });
}