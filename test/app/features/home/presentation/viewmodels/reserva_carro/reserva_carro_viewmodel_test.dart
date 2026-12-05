import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';
import 'package:gestop/app/features/home/domain/entities/paginacao_entity.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_entity.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_geral_entity.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_register.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_proof.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_return_data.dart';
import 'package:gestop/app/features/home/domain/repository/reserva_carro_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/reserva_carro/reserva_carro_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class ReservaCarroRepositoryMock extends Mock
    implements ReservaCarroRepository {}

class ResultMessageServiceMock extends Mock
    implements ResultMessageService {}

class ReservaCarroGeralEntityMock extends Mock
    implements ReservaCarroGeralEntity {}

class PaginacaoEntityMock extends Mock implements PaginacaoEntity {}

class CarroEntityMock extends Mock implements CarroEntity {}

void main() {
  late ReservaCarroRepositoryMock repositoryMock;
  late ResultMessageServiceMock messageMock;
  late ReservaCarroViewmodel viewmodel;

  setUpAll(() {
    registerFallbackValue(CancelToken());
  });

  final tCarro = CarroEntityMock();

  final tReservas = [
    ReservaCarroEntity(
      id: 1,
      pessoaId: 10,
      carroId: 5,
      dataDevolucaoAceita: '2026-10-10',
      tipoReserva: 'Padrão',
      comprovanteTransferencia: 'comprovante1.pdf',
      dataCriacao: '2026-10-01 10:00:00',
      dataAtualizacao: '2026-10-02 12:00:00',
      statusReserva: 'Confirmada',
      carro: tCarro,
    ),
    ReservaCarroEntity(
      id: 2,
      pessoaId: 10,
      carroId: 8,
      dataDevolucaoAceita: '2026-10-15',
      tipoReserva: 'Especial',
      comprovanteTransferencia: 'comprovante2.pdf',
      dataCriacao: '2026-10-03 10:00:00',
      dataAtualizacao: '2026-10-04 12:00:00',
      statusReserva: 'Pendente',
      carro: tCarro,
    ),
  ];

  setUp(() {
    repositoryMock = ReservaCarroRepositoryMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = ReservaCarroViewmodel(
      reservaCarroRepository: repositoryMock,
      resultMessageService: messageMock,
    );
  });

  group('ReservaCarroViewmodel', () {
    group('listAllMe', () {
      late ReservaCarroGeralEntityMock tGeralEntityMock;
      late PaginacaoEntityMock tPaginacaoMock;

      setUp(() {
        tGeralEntityMock = ReservaCarroGeralEntityMock();
        tPaginacaoMock = PaginacaoEntityMock();

        when(() => tGeralEntityMock.data).thenReturn(tReservas);
        when(() => tGeralEntityMock.pagination).thenReturn(tPaginacaoMock);
        when(() => tPaginacaoMock.currentPage).thenReturn(2);
        when(() => tPaginacaoMock.totalPages).thenReturn(4);
      });

      test(
        'deve buscar e carregar lista de reservas, currentPage e totalPages com sucesso',
        () async {
          when(
            () => repositoryMock.listAllMe(
              page: any(named: 'page'),
              tipoReserva: any(named: 'tipoReserva'),
              statusReserva: any(named: 'statusReserva'),
              cancelToken: any(named: 'cancelToken'),
            ),
          ).thenAnswer(
            (_) async => Success(tGeralEntityMock),
          );

          await viewmodel.listAllMe(
            page: 2,
            tipoReserva: 'Padrão',
            statusReserva: 'Confirmada',
          );

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.reservas, equals(tReservas));
          expect(viewmodel.currentPage, equals(2));
          expect(viewmodel.totalPages, equals(4));

          verify(
            () => repositoryMock.listAllMe(
              page: 2,
              tipoReserva: 'Padrão',
              statusReserva: 'Confirmada',
              cancelToken: any(named: 'cancelToken'),
            ),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageError(any()),
          );
        },
      );

      test(
        'deve usar valores padrão para currentPage e totalPages quando pagination for nulo',
        () async {
          when(() => tGeralEntityMock.pagination).thenReturn(null);

          when(
            () => repositoryMock.listAllMe(
              page: any(named: 'page'),
              tipoReserva: any(named: 'tipoReserva'),
              statusReserva: any(named: 'statusReserva'),
              cancelToken: any(named: 'cancelToken'),
            ),
          ).thenAnswer(
            (_) async => Success(tGeralEntityMock),
          );

          await viewmodel.listAllMe(page: 3);

          expect(viewmodel.serverError, false);
          expect(viewmodel.reservas, equals(tReservas));
          expect(viewmodel.currentPage, equals(3));
          expect(viewmodel.totalPages, equals(1));
        },
      );

      test(
        'deve cancelar requisição anterior quando um novo listAllMe for chamado antes de concluir',
        () async {
          final completer1 = Completer<Result<ReservaCarroGeralEntity>>();
          final completer2 = Completer<Result<ReservaCarroGeralEntity>>();

          CancelToken? firstToken;
          CancelToken? secondToken;
          var callCount = 0;

          when(
            () => repositoryMock.listAllMe(
              page: any(named: 'page'),
              tipoReserva: any(named: 'tipoReserva'),
              statusReserva: any(named: 'statusReserva'),
              cancelToken: any(named: 'cancelToken'),
            ),
          ).thenAnswer((invocation) {
            callCount++;
            if (callCount == 1) {
              firstToken = invocation.namedArguments[#cancelToken] as CancelToken?;
              return completer1.future;
            }
            secondToken = invocation.namedArguments[#cancelToken] as CancelToken?;
            return completer2.future;
          });

          final future1 = viewmodel.listAllMe(page: 1);
          final future2 = viewmodel.listAllMe(page: 2);

          expect(firstToken?.isCancelled, isTrue);
          expect(secondToken?.isCancelled, isFalse);

          completer1.complete(Success(tGeralEntityMock));
          await future1;

          expect(viewmodel.reservas, isNull);

          completer2.complete(Success(tGeralEntityMock));
          await future2;

          expect(viewmodel.reservas, equals(tReservas));
          expect(viewmodel.isLoading, isFalse);
        },
      );

      test(
        'deve exibir erro ao falhar na listagem com RestException',
        () async {
          when(
            () => repositoryMock.listAllMe(
              page: any(named: 'page'),
              tipoReserva: any(named: 'tipoReserva'),
              statusReserva: any(named: 'statusReserva'),
              cancelToken: any(named: 'cancelToken'),
            ),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.erroReservedCarsListMessage,
                statusCode: 400,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.listAllMe(page: 1);

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.erroReservedCarsListMessage,
            ),
          ).called(1);
        },
      );
    });

    group('detail', () {
      test(
        'deve buscar e carregar os detalhes da reserva com sucesso',
        () async {
          final reserva = tReservas.first;

          when(
            () => repositoryMock.detail(any()),
          ).thenAnswer(
            (_) async => Success(reserva),
          );

          await viewmodel.detail(1);

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.reserva, equals(reserva));

          verify(
            () => repositoryMock.detail(1),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageError(any()),
          );
        },
      );

      test(
        'deve exibir erro ao falhar no detalhamento da reserva com RestException',
        () async {
          when(
            () => repositoryMock.detail(any()),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.erroReservedCarsDetailMessage,
                statusCode: 404,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.detail(1);

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.erroReservedCarsDetailMessage,
            ),
          ).called(1);
        },
      );
    });

    group('register', () {
      const param = ReservaCarroRegister(
        carroId: 5,
        tipoReserva: 'Padrão',
      );

      test(
        'deve registrar reserva com sucesso e exibir mensagem de sucesso',
        () async {
          when(
            () => repositoryMock.register(param),
          ).thenAnswer(
            (_) async => Success(unit),
          );

          when(
            () => messageMock.showMessageSuccess(any(), any()),
          ).thenReturn(null);

          await viewmodel.register(param);

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);

          verify(
            () => repositoryMock.register(param),
          ).called(1);

          verify(
            () => messageMock.showMessageSuccess(
              TextConstant.sucessRegisterReservedCarTitle,
              TextConstant.sucessRegisterReservedCarMessage,
            ),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageError(any()),
          );
        },
      );

      test(
        'deve exibir erro ao falhar no registro da reserva com RestException',
        () async {
          when(
            () => repositoryMock.register(param),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorReservedCarRegisterMessage,
                statusCode: 422,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.register(param);

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorReservedCarRegisterMessage,
            ),
          ).called(1);
        },
      );
    });

    group('updateProof', () {
      final param = ReservaCarroUpdateProof(
        id: 1,
        comprovante: File('comprovante.pdf'),
      );

      test(
        'deve atualizar comprovante com sucesso e exibir mensagem de sucesso',
        () async {
          when(
            () => repositoryMock.updateProof(param),
          ).thenAnswer(
            (_) async => Success(unit),
          );

          when(
            () => messageMock.showMessageSuccess(any(), any()),
          ).thenReturn(null);

          await viewmodel.updateProof(param);

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);

          verify(
            () => repositoryMock.updateProof(param),
          ).called(1);

          verify(
            () => messageMock.showMessageSuccess(
              TextConstant.sucessUpdateProofReservedCarTitle,
              TextConstant.sucessUpdateProofReservedCarMessage,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir erro ao falhar na atualização do comprovante com RestException',
        () async {
          when(
            () => repositoryMock.updateProof(param),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorReservedCarUpdateProofMessage,
                statusCode: 500,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.updateProof(param);

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

      
        },
      );
    });

    group('updateReturnDate', () {
      const param = ReservaCarroUpdateReturnData(
        id: 1,
        dataDevolucao: '2026-10-20',
      );

      test(
        'deve atualizar data de devolução com sucesso e exibir mensagem de sucesso',
        () async {
          when(
            () => repositoryMock.updateReturnDate(param),
          ).thenAnswer(
            (_) async => Success(unit),
          );

          when(
            () => messageMock.showMessageSuccess(any(), any()),
          ).thenReturn(null);

          await viewmodel.updateReturnDate(param);

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);

          verify(
            () => repositoryMock.updateReturnDate(param),
          ).called(1);

          verify(
            () => messageMock.showMessageSuccess(
              TextConstant.sucessUpdateReturnDataReservedCarTitle,
              TextConstant.sucessUpdateReturnDataReservedCarMessage,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir erro ao falhar na atualização da data de devolução com RestException',
        () async {
          when(
            () => repositoryMock.updateReturnDate(param),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorReservedCarUpdateReturnDateMessage,
                statusCode: 422,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.updateReturnDate(param);

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorReservedCarUpdateReturnDateMessage,
            ),
          ).called(1);
        },
      );
    });

    group('cancel', () {
      test(
        'deve cancelar reserva com sucesso e exibir mensagem de sucesso',
        () async {
          when(
            () => repositoryMock.cancel(any()),
          ).thenAnswer(
            (_) async => Success(unit),
          );

          when(
            () => messageMock.showMessageSuccess(any(), any()),
          ).thenReturn(null);

          await viewmodel.cancel(1);

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);

          verify(
            () => repositoryMock.cancel(1),
          ).called(1);

          verify(
            () => messageMock.showMessageSuccess(
              TextConstant.sucessCancelReservedCarTitle,
              TextConstant.sucessCancelReservedCarMessage,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir erro ao falhar no cancelamento com RestException',
        () async {
          when(
            () => repositoryMock.cancel(any()),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorReservedCarCancelMessage,
                statusCode: 400,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.cancel(1);

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorReservedCarCancelMessage,
            ),
          ).called(1);
        },
      );
    });

    group('cleanReserve', () {
      test('deve definir a reserva como nula', () {
        viewmodel.reserva = tReservas.first;
        expect(viewmodel.reserva, isNotNull);

        viewmodel.cleanReserve();

        expect(viewmodel.reserva, isNull);
      });
    });
  });
}