import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/conta_model.dart';
import 'package:gestop/app/features/home/data/repositories/conta_repository_impl.dart'; // Ajuste o import conforme seu projeto
import 'package:gestop/app/features/home/domain/params/conta/conta_read_ia_param.dart';
import 'package:gestop/app/features/home/domain/repository/conta_repository.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

class FileMock extends Mock implements File {}

void main() {
  late ClientServiceMock clientServiceMock;
  late FileMock fileMock;
  late ContaRepository repository;

  setUp(() {
    clientServiceMock = ClientServiceMock();
    fileMock = FileMock();
    repository = ContaRepositoryImpl(clientService: clientServiceMock);

    when(() => fileMock.readAsBytes()).thenAnswer(
      (_) async => Uint8List.fromList([1, 2, 3, 4]),
    );
    when(() => fileMock.path).thenReturn('/path/to/documento.pdf');
  });

  group('ContaRepositoryImpl', () {
    group('readDocsIa', () {
      final tContaModelJson = {
        'data': {
          'issuer_tax_id': '123456789',
          'customer_tax_id': '987654321',
          'invoice_date': '2026-09-04',
          'invoice_number': 'INV-2026-001',
          'total_value': '150.75',
          'vat_amount': '34.67',
          'vat_rate': '23.0',
          'tipo': 'Fatura',
          'qrcode': 'https://exemplo.com/qrcode/123456',
        }
      };

      test(
        'deve retornar Success<ContaReadIaParam> quando o arquivo for enviado e processado com sucesso pela IA',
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
              data: tContaModelJson,
            ),
          );

          final result = await repository.readDocsIa(fileMock);

          expect(result.isSuccess(), isTrue);

          final conta = result.getOrNull();
          expect(conta, isA<ContaReadIaParam>());
          expect(conta, isA<ContaModel>());
          expect(conta?.issuerTaxId, '123456789');
          expect(conta?.customerTaxId, '987654321');
          expect(conta?.invoiceNumber, 'INV-2026-001');

          verify(() => fileMock.readAsBytes()).called(1);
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

      test('deve retornar Failure com status 401 em erro de autorização', () async {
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

        final result = await repository.readDocsIa(fileMock);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 401);
        expect(error.message, isNull);

        verify(() => clientServiceMock.post(any(), any(), requiresAuth: true, contentType: 'multipart/form-data')).called(1);
      });

      test('deve retornar Failure com status 403', () async {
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
              statusCode: 403,
            ),
          ),
        );

        final result = await repository.readDocsIa(fileMock);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 403);
        expect(error.message, TextConstant.errorForbiddenMessage);
      });

      test('deve retornar Failure com status 422 ao falhar na validação do documento', () async {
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
              data: {'error': 'Não foi possível ler o documento PDF enviado.'},
            ),
          ),
        );

        final result = await repository.readDocsIa(fileMock);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 422);
        expect(error.message, 'Não foi possível ler o documento PDF enviado.');
      });

      test('deve retornar Failure com status 500 em erro interno do servidor', () async {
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

        final result = await repository.readDocsIa(fileMock);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);
      });

      test('deve retornar Failure com status 500 quando a exceção Dio não possuir response', () async {
        when(
          () => clientServiceMock.post(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
            contentType: any(named: 'contentType'),
          ),
        ).thenThrow(DioException(requestOptions: RequestOptions(path: '')));

        final result = await repository.readDocsIa(fileMock);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 500);
        expect(error.message, TextConstant.errorServerMessage);
      });
    });
  });
}