import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/extrato_acerto_geral_model.dart';
import 'package:gestop/app/features/home/data/models/extrato_acerto_model.dart';
import 'package:gestop/app/features/home/data/repositories/extrato_acerto_repository_impl.dart';
import 'package:gestop/app/features/home/domain/entities/extrato_acerto_geral_entity.dart';
import 'package:gestop/app/features/home/domain/repository/extrato_acerto_repository.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientServiceMock;
  late ExtratoAcertoRepository repository;

  setUp(() {
    clientServiceMock = ClientServiceMock();
    repository = ExtratoAcertoRepositoryImpl(clientService: clientServiceMock);
  });

  group('ExtratoAcertoRepositoryImpl', () {
    group('listMe', () {
      final tExtratoAcertoGeralJson = {
        'data': [
          {
            'id': 1,
            'dataacerto': '2026-09-04',
            'codigo': 102030,
            'situacao': 'Aprovado',
            'situacao_id': 2,
          },
          {
            'id': 2,
            'dataacerto': '2026-09-03',
            'codigo': 102031,
            'situacao': 'Pendente',
            'situacao_id': 1,
          },
        ],
        'pagination': {
          'current_page': 1,
          'per_page': 10,
          'total_items': 2,
          'total_pages': 1,
        },
      };

      test(
        'deve retornar Success<ExtratoAcertoGeralEntity> quando a listagem for realizada com sucesso',
        () async {
          when(
            () => clientServiceMock.get(
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenAnswer(
            (_) async => Response(
              requestOptions: RequestOptions(path: ''),
              data: tExtratoAcertoGeralJson,
            ),
          );

          final result = await repository.listMe();

          expect(result.isSuccess(), isTrue);

          final resposta = result.getOrNull();
          expect(resposta, isA<ExtratoAcertoGeralEntity>());
          expect(resposta, isA<ExtratoAcertoGeralModel>());
          expect(resposta?.data.length, 2);
          expect(resposta?.data.first, isA<ExtratoAcertoModel>());
          expect(resposta?.data.first.id, 1);
          expect(resposta?.data.first.situacao, 'Aprovado');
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

      test('deve retornar Failure com status 401', () async {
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
        expect(error.message, isNull);

        verify(
          () => clientServiceMock.get(
            any(),
            requiresAuth: true,
          ),
        ).called(1);
      });

      test('deve retornar Failure com status 403', () async {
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
              statusCode: 403,
            ),
          ),
        );

        final result = await repository.listMe();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 403);
        expect(error.message, TextConstant.errorForbiddenMessage);
      });

      test(
        'deve retornar Failure com mensagem customizada da listagem quando status for 422',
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
          expect(error.message, TextConstant.errorExtractListMessage);
        },
      );

      test('deve retornar Failure com status 500', () async {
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

      test(
        'deve retornar Failure com status 500 quando DioException não possuir response',
        () async {
          when(
            () => clientServiceMock.get(
              any(),
              requiresAuth: any(named: 'requiresAuth'),
            ),
          ).thenThrow(DioException(requestOptions: RequestOptions(path: '')));

          final result = await repository.listMe();

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;
          expect(error.statusCode, 500);
          expect(error.message, TextConstant.errorServerMessage);
        },
      );
    });

    group('getPdfByAcertoId', () {
      const tAcertoId = 1;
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

          final result = await repository.getPdfByAcertoId(tAcertoId);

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
        'deve retornar Failure com mensagem customizada de arquivo quando status for 422',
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

          final result = await repository.getPdfByAcertoId(tAcertoId);

          expect(result.isError(), isTrue);

          final error = result.exceptionOrNull() as RestException;
          expect(error.statusCode, 422);
          expect(error.message, TextConstant.errorLoadingFileMessage);
        },
      );

      test('deve retornar Failure com status 500 no getPdfByAcertoId', () async {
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

        final result = await repository.getPdfByAcertoId(tAcertoId);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);
      });
    });
  });
}