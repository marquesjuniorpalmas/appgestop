import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/client/client_service.dart';
import 'package:gestop/app/core/utils/apis/api_backend.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/data/mappers/reserva_carro_mapper.dart';
import 'package:gestop/app/features/home/data/models/reserva_carro_model.dart';
import 'package:gestop/app/features/home/data/repositories/reserva_carro_repository_impl.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_register.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_proof.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_return_data.dart';
import 'package:mocktail/mocktail.dart';

class ClientServiceMock extends Mock implements ClientService {}

void main() {
  late ClientServiceMock clientServiceMock;
  late ReservaCarroRepositoryImpl repository;
  late File tempProofFile;

  setUpAll(() {
    registerFallbackValue(CancelToken());
    registerFallbackValue(<String, dynamic>{});
  });

  final tCarroJson = <String, dynamic>{
    'id': 5,
    'data_cobranca_aluguer': '2026-10-01',
    'data_prevista_disponibilidade': '2026-10-05',
    'ano': 2024,
    'entrega_imediata': true,
    'marca': 'Toyota',
    'matricula': 'AA-00-AA',
    'modelo': 'Corolla',
    'status_reserva': 'Disponível',
    'tipo_caixa': 'Automática',
    'tipo_combustivel': 'Gasolina',
    'valor_aluguer': 150.0,
    'valor_caucao': 150.0,
    'reservou_carro': false,
    'tem_carro_reservado': false,
    'status': 'ativo',
  };

  final tReservaJson = <String, dynamic>{
    'id': 1,
    'pessoa_id': 10,
    'carro_id': 5,
    'data_devolucao_aceita': '2026-10-10',
    'tipo_reserva': 'Padrão',
    'comprovante_transferencia': 'comprovante.pdf',
    'data_criacao': '2026-10-01 10:00:00',
    'data_atualizacao': '2026-10-02 12:00:00',
    'data_devolucao': null,
    'motivo_reprovacao_data_devolucao': null,
    'status_reserva': 'Confirmada',
    'carro': tCarroJson,
  };

  final tListAllMeResponseJson = <String, dynamic>{
    'data': [tReservaJson],
    'pagination': <String, dynamic>{
      'current_page': 1,
      'per_page': 10,
      'total_items': 1,
      'total_pages': 1,
    },
  };

  setUp(() async {
    clientServiceMock = ClientServiceMock();
    repository = ReservaCarroRepositoryImpl(clientService: clientServiceMock);

    final tempDir = await Directory.systemTemp.createTemp('gestop_test_');
    tempProofFile = File('${tempDir.path}/comprovante.pdf');
    await tempProofFile.writeAsBytes([1, 2, 3, 4]);
  });

  tearDown(() async {
    if (await tempProofFile.parent.exists()) {
      await tempProofFile.parent.delete(recursive: true);
    }
  });

  group('ReservaCarroRepositoryImpl', () {
    group('cancel', () {
      test('deve retornar Success(unit) quando o PATCH concluir', () async {
        when(
          () => clientServiceMock.patch(
            '${ApiBackend.carReservation}/cancelar/1',
            null,
            requiresAuth: true,
          ),
        ).thenAnswer(
          (_) async => Response(
            data: <String, dynamic>{},
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.cancel(1);

        expect(result.isSuccess(), isTrue);
        verify(
          () => clientServiceMock.patch(
            '${ApiBackend.carReservation}/cancelar/1',
            null,
            requiresAuth: true,
          ),
        ).called(1);
      });

      test('deve retornar Failure quando lançar DioException', () async {
        when(
          () => clientServiceMock.patch(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              statusCode: 400,
              data: {'message': TextConstant.errorReservedCarCancelMessage},
              requestOptions: RequestOptions(path: ''),
            ),
            type: DioExceptionType.badResponse,
          ),
        );

        final result = await repository.cancel(1);

        expect(result.isError(), isTrue);
        result.fold(
          (_) => fail('Esperava Failure'),
          (failure) => expect(failure, isA<RestException>()),
        );
      });
    });

    group('detail', () {
      test(
        'deve retornar Success com ReservaCarroModel quando GET concluir',
        () async {
          when(
            () => clientServiceMock.get(
              '${ApiBackend.carReservation}/detalhes',
              requiresAuth: true,
            ),
          ).thenAnswer(
            (_) async => Response(
              data: <String, dynamic>{'data': tReservaJson},
              statusCode: 200,
              requestOptions: RequestOptions(path: ''),
            ),
          );

          final result = await repository.detail(1);

          expect(result.isSuccess(), isTrue);
          result.fold((entity) {
            expect(entity, isA<ReservaCarroModel>());
            expect(entity.id, 1);
            expect(entity.statusReserva, 'Confirmada');
            expect(entity.carro.id, 5);
          }, (_) => fail('Esperava Success'));
        },
      );

      test('deve retornar Failure quando lançar DioException', () async {
        when(
          () => clientServiceMock.get(
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              statusCode: 404,
              data: {'message': TextConstant.erroReservedCarsDetailMessage},
              requestOptions: RequestOptions(path: ''),
            ),
            type: DioExceptionType.badResponse,
          ),
        );

        final result = await repository.detail(1);

        expect(result.isError(), isTrue);
        result.fold(
          (_) => fail('Esperava Failure'),
          (failure) => expect(failure, isA<RestException>()),
        );
      });
    });

    group('listAllMe', () {
      test(
        'deve retornar Success com ReservaCarroGeralEntity e repassar query e cancelToken',
        () async {
          final token = CancelToken();
          when(
            () => clientServiceMock.get(
              any(),
              requiresAuth: true,
              cancelToken: token,
            ),
          ).thenAnswer(
            (_) async => Response(
              data: tListAllMeResponseJson,
              statusCode: 200,
              requestOptions: RequestOptions(path: ''),
            ),
          );

          final result = await repository.listAllMe(
            page: 2,
            tipoReserva: 'Padrão',
            statusReserva: 'Confirmada',
            cancelToken: token,
          );

          expect(result.isSuccess(), isTrue);
          result.fold((geral) {
            expect(geral.data, hasLength(1));
            expect(geral.data.first.id, 1);
            expect(geral.pagination?.currentPage, 1);
          }, (_) => fail('Esperava Success'));

          verify(
            () => clientServiceMock.get(
              any(),
              requiresAuth: true,
              cancelToken: token,
            ),
          ).called(1);
        },
      );

      test(
        'deve retornar Success com lista vazia quando requisição for cancelada',
        () async {
          final token = CancelToken()..cancel('cancelado no teste');

          when(
            () => clientServiceMock.get(
              any(),
              requiresAuth: any(named: 'requiresAuth'),
              cancelToken: any(named: 'cancelToken'),
            ),
          ).thenThrow(
            DioException(
              requestOptions: RequestOptions(path: ''),
              type: DioExceptionType.cancel,
            ),
          );

          final result = await repository.listAllMe(cancelToken: token);

          expect(result.isSuccess(), isTrue);
          result.fold((geral) {
            expect(geral.data, isEmpty);
            expect(geral.pagination, isNull);
          }, (_) => fail('Esperava Success'));
        },
      );

      test(
        'deve retornar Failure quando lançar DioException não cancelada',
        () async {
          when(
            () => clientServiceMock.get(
              any(),
              requiresAuth: any(named: 'requiresAuth'),
              cancelToken: any(named: 'cancelToken'),
            ),
          ).thenThrow(
            DioException(
              requestOptions: RequestOptions(path: ''),
              response: Response(
                statusCode: 400,
                data: {'message': TextConstant.erroReservedCarsListMessage},
                requestOptions: RequestOptions(path: ''),
              ),
              type: DioExceptionType.badResponse,
            ),
          );

          final result = await repository.listAllMe();

          expect(result.isError(), isTrue);
          result.fold(
            (_) => fail('Esperava Failure'),
            (failure) => expect(failure, isA<RestException>()),
          );
        },
      );
    });

    group('updateProof', () {
      test(
        'deve retornar Success(unit) quando POST multipart concluir',
        () async {
          final param = ReservaCarroUpdateProof(
            id: 1,
            comprovante: tempProofFile,
          );

          when(
            () => clientServiceMock.post(
              any(),
              any(),
              requiresAuth: true,
              contentType: 'multipart/form-data',
            ),
          ).thenAnswer(
            (_) async => Response(
              data: <String, dynamic>{},
              statusCode: 200,
              requestOptions: RequestOptions(path: ''),
            ),
          );

          final result = await repository.updateProof(param);

          expect(result.isSuccess(), isTrue);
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

      test('deve retornar Failure quando lançar DioException', () async {
        final param = ReservaCarroUpdateProof(
          id: 1,
          comprovante: tempProofFile,
        );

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
              statusCode: 500,
              data: {
                'message': TextConstant.errorReservedCarUpdateProofMessage,
              },
              requestOptions: RequestOptions(path: ''),
            ),
            type: DioExceptionType.badResponse,
          ),
        );

        final result = await repository.updateProof(param);

        expect(result.isError(), isTrue);
        result.fold(
          (_) => fail('Esperava Failure'),
          (failure) => expect(failure, isA<RestException>()),
        );
      });
    });

    group('updateReturnDate', () {
      const param = ReservaCarroUpdateReturnData(
        id: 1,
        dataDevolucao: '2026-10-20',
      );

      test('deve retornar Success(unit) quando PATCH concluir', () async {
        when(
          () => clientServiceMock.patch(
            '${ApiBackend.carReservation}/data-devolucao/1',
            {'data_devolucao': '2026-10-20'},
            requiresAuth: true,
          ),
        ).thenAnswer(
          (_) async => Response(
            data: <String, dynamic>{},
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.updateReturnDate(param);

        expect(result.isSuccess(), isTrue);
        verify(
          () => clientServiceMock.patch(
            '${ApiBackend.carReservation}/data-devolucao/1',
            {'data_devolucao': '2026-10-20'},
            requiresAuth: true,
          ),
        ).called(1);
      });

      test('deve retornar Failure quando lançar DioException', () async {
        when(
          () => clientServiceMock.patch(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              statusCode: 422,
              data: {
                'message': TextConstant.errorReservedCarUpdateReturnDateMessage,
              },
              requestOptions: RequestOptions(path: ''),
            ),
            type: DioExceptionType.badResponse,
          ),
        );

        final result = await repository.updateReturnDate(param);

        expect(result.isError(), isTrue);
        result.fold(
          (_) => fail('Esperava Failure'),
          (failure) => expect(failure, isA<RestException>()),
        );
      });
    });

    group('register', () {
      const param = ReservaCarroRegister(carroId: 5, tipoReserva: 'Padrão');

      test('deve retornar Success(unit) quando POST concluir', () async {
        when(
          () => clientServiceMock.post(
            '${ApiBackend.carReservation}/registro',
            param.toMap(),
            requiresAuth: true,
          ),
        ).thenAnswer(
          (_) async => Response(
            data: <String, dynamic>{},
            statusCode: 201,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.register(param);

        expect(result.isSuccess(), isTrue);
        verify(
          () => clientServiceMock.post(
            '${ApiBackend.carReservation}/registro',
            param.toMap(),
            requiresAuth: true,
          ),
        ).called(1);
      });

      test('deve retornar Failure quando lançar DioException', () async {
        when(
          () => clientServiceMock.post(
            any(),
            any(),
            requiresAuth: any(named: 'requiresAuth'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              statusCode: 422,
              data: {'message': TextConstant.errorReservedCarRegisterMessage},
              requestOptions: RequestOptions(path: ''),
            ),
            type: DioExceptionType.badResponse,
          ),
        );

        final result = await repository.register(param);

        expect(result.isError(), isTrue);
        result.fold(
          (_) => fail('Esperava Failure'),
          (failure) => expect(failure, isA<RestException>()),
        );
      });
    });
  });
}
