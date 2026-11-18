import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/models/reserva_carro_geral_model.dart';
import 'package:gestop/app/features/home/data/models/reserva_carro_model.dart';
import 'package:gestop/app/features/home/data/repositories/reserva_carro_repository_impl.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_entity.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_geral_entity.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_register.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_proof.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_return_data.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientService;
  late ReservaCarroRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(FormData());
  });

  setUp(() {
    clientService = ClientServiceMock();
    repository = ReservaCarroRepositoryImpl(clientService: clientService);
  });

  group('listAllMe', () {
    test(
      'deve retornar Success com ReservaCarroGeralEntity quando a listagem for realizada com sucesso',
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
                  'id': 1,
                  'pessoa_id': 10,
                  'carro_id': 5,
                  'data_devolucao_aceita': '2026-10-10',
                  'tipo_reserva': 'Padrão',
                  'comprovante_transferencia': 'comprovante.pdf',
                  'data_criacao': '2026-10-01 10:00:00',
                  'data_atualizacao': '2026-10-02 12:00:00',
                  'carros': [],
                }
              ],
              'pagination': {
                'current_page': 1,
                'per_page': 10,
                'total_items': 1,
                'total_pages': 1,
              },
            },
          ),
        );

        final result = await repository.listAllMe(page: 1, tipoReserva: 'Padrão');

        expect(result.isSuccess(), isTrue);

        final resposta = result.getOrNull();

        expect(resposta, isA<ReservaCarroGeralEntity>());
        expect(resposta, isA<ReservaCarroGeralModel>());
        expect(resposta?.data.length, 1);
        expect(resposta?.data.first.id, 1);
        expect(resposta?.pagination?.currentPage, 1);

        verify(
          () => clientService.get(
            any(),
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro na listagem de reservas',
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

        final result = await repository.listAllMe();

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
      },
    );
  });

  group('detail', () {
    test(
      'deve retornar Success com ReservaCarroEntity quando o detalhamento for realizado com sucesso',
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
              'data': {
                'id': 1,
                'pessoa_id': 10,
                'carro_id': 5,
                'data_devolucao_aceita': '2026-10-10',
                'tipo_reserva': 'Padrão',
                'comprovante_transferencia': 'comprovante.pdf',
                'data_criacao': '2026-10-01 10:00:00',
                'data_atualizacao': '2026-10-02 12:00:00',
                'carros': [],
              }
            },
          ),
        );

        final result = await repository.detail(1);

        expect(result.isSuccess(), isTrue);

        final resposta = result.getOrNull();

        expect(resposta, isA<ReservaCarroEntity>());
        expect(resposta, isA<ReservaCarroModel>());
        expect(resposta?.id, 1);

        verify(
          () => clientService.get(
            any(),
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro no detalhamento',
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
              statusCode: 404,
            ),
          ),
        );

        final result = await repository.detail(1);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 404);
      },
    );
  });

  group('register', () {
    test(
      'deve retornar Success(unit) quando o registro for realizado com sucesso',
      () async {
        when(
          () => clientService.post(
            any(),
            requiresAuth: any(named: 'requiresAuth'),
            any(),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 200,
            data: {},
          ),
        );

        const param = ReservaCarroRegister(
          carroId: 5,
          tipoReserva: 'Padrão',
        );

        final result = await repository.register(param);

        expect(result.isSuccess(), isTrue);
        expect(result.getOrNull(), equals(unit));

        verify(
          () => clientService.post(
            any(),
            requiresAuth: true,
            any(),
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro no registro',
      () async {
        when(
          () => clientService.post(
            any(),
            requiresAuth: any(named: 'requiresAuth'),
            any(),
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

        const param = ReservaCarroRegister(
          carroId: 5,
          tipoReserva: 'Padrão',
        );

        final result = await repository.register(param);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 422);
        expect(error.message, TextConstant.errorReservedCarRegisterMessage);
      },
    );
  });

  group('cancel', () {
    test(
      'deve retornar Success(unit) quando o cancelamento for realizado com sucesso',
      () async {
        when(
          () => clientService.patch(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 200,
            data: {},
          ),
        );

        final result = await repository.cancel(1);

        expect(result.isSuccess(), isTrue);
        expect(result.getOrNull(), equals(unit));

        verify(
          () => clientService.patch(
            any(),
            null,
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro no cancelamento',
      () async {
        when(
          () => clientService.patch(
            any(),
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

        final result = await repository.cancel(1);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 400);
      },
    );
  });

  group('updateProof', () {
    test(
      'deve retornar Success(unit) quando a atualização do comprovante for realizada com sucesso',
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

        final tempDir = await Directory.systemTemp.createTemp();
        final comprovante = File('${tempDir.path}/comprovante.pdf');
        await comprovante.writeAsBytes([1, 2, 3, 4]);

        final param = ReservaCarroUpdateProof(
          id: 1,
          comprovante: comprovante,
        );

        final result = await repository.updateProof(param);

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
      'deve retornar Failure quando ocorrer erro na atualização do comprovante',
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

        final tempDir = await Directory.systemTemp.createTemp();
        final comprovante = File('${tempDir.path}/comprovante.pdf');
        await comprovante.writeAsBytes([1, 2, 3, 4]);

        final param = ReservaCarroUpdateProof(
          id: 1,
          comprovante: comprovante,
        );

        final result = await repository.updateProof(param);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 500);
      },
    );
  });

  group('updateReturnDate', () {
    test(
      'deve retornar Success(unit) quando a data de devolução for atualizada com sucesso',
      () async {
        when(
          () => clientService.patch(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 200,
            data: {},
          ),
        );

        const param = ReservaCarroUpdateReturnData(
          id: 1,
          dataDevolucao: '2026-10-20',
        );

        final result = await repository.updateReturnDate(param);

        expect(result.isSuccess(), isTrue);
        expect(result.getOrNull(), equals(unit));

        verify(
          () => clientService.patch(
            any(),
            {'data_devolucao': '2026-10-20'},
            requiresAuth: true,
          ),
        ).called(1);
      },
    );

    test(
      'deve retornar Failure quando ocorrer erro na atualização da data de devolução',
      () async {
        when(
          () => clientService.patch(
            any(),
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

        const param = ReservaCarroUpdateReturnData(
          id: 1,
          dataDevolucao: '2026-10-20',
        );

        final result = await repository.updateReturnDate(param);

        expect(result.isError(), isTrue);

        final error = result.exceptionOrNull() as RestException;

        expect(error.statusCode, 422);
        expect(error.message, TextConstant.errorReservedCarUpdateReturnDateMessage);
      },
    );
  });
}