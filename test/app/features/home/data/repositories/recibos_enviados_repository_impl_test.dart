import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/repositories/recibos_enviados_repository_impl.dart';
import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_register_param.dart';
import 'package:gestop/app/features/home/domain/params/recibos_enviados/recibos_enviados_update_file_param.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientServiceMock;
  late RecibosEnviadosRepositoryImpl repository;
  late RecibosEnviadosRegisterParam registerParam;
  late RecibosEnviadosUpdateFileParam updateParam;
  late File documento;

  setUp(() async {
    clientServiceMock = ClientServiceMock();

    repository = RecibosEnviadosRepositoryImpl(
      clientService: clientServiceMock,
    );

    final tempDir = await Directory.systemTemp.createTemp();
    documento = File('${tempDir.path}/recibo.pdf');
    await documento.writeAsBytes([1, 2, 3, 4]);

    registerParam = RecibosEnviadosRegisterParam(
      documento: documento,
      valor: 150.00,
      descricao: 'Recibo de Alimentação',
      dateCreated: '2026-09-04',
      iva: 23.00,
      tipo: 'Fatura',
      contribuinte: '123456789',
      qrcode: 'https://exemplo.com/qrcode',
    );

    updateParam = RecibosEnviadosUpdateFileParam(
      id: 1,
      documento: documento,
    );
  });

  group('RecibosEnviadosRepositoryImpl', () {
    group('registerMe', () {
      test(
        'deve retornar Success quando o recibo for registrado com sucesso',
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
              data: {'message': 'Recibo salvo com sucesso'},
            ),
          );

          final result = await repository.registerMe(registerParam);

          expect(result.isSuccess(), isTrue);

          verify(
            () => clientServiceMock.post(
              "${ApiBackend.receiptsSent}/registro",
              any(),
              requiresAuth: true,
              contentType: 'multipart/form-data',
            ),
          ).called(1);
        },
      );

      test('deve retornar Failure quando ocorrer erro 401', () async {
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

        final result = await repository.registerMe(registerParam);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 401);
      });

      test('deve retornar Failure quando ocorrer erro 403', () async {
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

        final result = await repository.registerMe(registerParam);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 403);
        expect(
          error.message,
          TextConstant.errorForbiddenMessage,
        );
      });

      test('deve retornar Failure quando ocorrer erro 422', () async {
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

        final result = await repository.registerMe(registerParam);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 422);
        expect(
          error.message,
          TextConstant.errorReceiptsInvoiceSaveMessage,
        );
      });

      test('deve retornar Failure quando ocorrer erro 500', () async {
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

        final result = await repository.registerMe(registerParam);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 500);
        expect(
          error.message,
          TextConstant.errorServerMessage,
        );
      });

      test(
        'deve retornar Failure com status 500 quando DioException não possuir response',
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
            ),
          );

          final result = await repository.registerMe(registerParam);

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

    group('updateDocumento', () {
      test(
        'deve retornar Success quando o arquivo do recibo for atualizado com sucesso',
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
              data: {'message': 'Arquivo atualizado com sucesso'},
            ),
          );

          final result = await repository.updateDocumento(updateParam);

          expect(result.isSuccess(), isTrue);

          verify(
            () => clientServiceMock.post(
              "${ApiBackend.receiptsSent}/atualizar-arquivo/${updateParam.id}",
              any(),
              requiresAuth: true,
              contentType: 'multipart/form-data',
            ),
          ).called(1);
        },
      );

      test('deve retornar Failure quando ocorrer erro 401', () async {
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

        final result = await repository.updateDocumento(updateParam);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 401);
      });

      test('deve retornar Failure quando ocorrer erro 403', () async {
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

        final result = await repository.updateDocumento(updateParam);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 403);
        expect(
          error.message,
          TextConstant.errorForbiddenMessage,
        );
      });

      test('deve retornar Failure quando ocorrer erro 422', () async {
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

        final result = await repository.updateDocumento(updateParam);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 422);
        expect(
          error.message,
          TextConstant.errorReceiptsInvoiceSaveMessage,
        );
      });

      test('deve retornar Failure quando ocorrer erro 500', () async {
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

        final result = await repository.updateDocumento(updateParam);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;
        expect(error.statusCode, 500);
        expect(
          error.message,
          TextConstant.errorServerMessage,
        );
      });

      test(
        'deve retornar Failure com status 500 quando DioException não possuir response',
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
            ),
          );

          final result = await repository.updateDocumento(updateParam);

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
  });
}