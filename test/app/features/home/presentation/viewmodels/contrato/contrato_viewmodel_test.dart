import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/contrato_entity.dart';
import 'package:gestop/app/features/home/domain/entities/contrato_geral_entity.dart';
import 'package:gestop/app/features/home/domain/entities/paginacao_entity.dart';
import 'package:gestop/app/features/home/domain/params/contrato/contrato_register_signature_param.dart';
import 'package:gestop/app/features/home/domain/repository/contrato_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/contrato/contrato_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class ContratoRepositoryMock extends Mock implements ContratoRepository {}

class ResultMessageServiceMock extends Mock implements ResultMessageService {}

class ContratoEntityMock extends Mock implements ContratoEntity {}

class ContratoGeralEntityMock extends Mock implements ContratoGeralEntity {}

class PaginacaoEntityMock extends Mock implements PaginacaoEntity {}

class ContratoRegisterSignatureParamMock extends Mock
    implements ContratoRegisterSignatureParam {}

void main() {
  late ContratoRepositoryMock repositoryMock;
  late ResultMessageServiceMock messageMock;
  late ContratoViewmodel viewmodel;

  setUp(() {
    repositoryMock = ContratoRepositoryMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = ContratoViewmodel(
      contratoRepository: repositoryMock,
      resultMessageService: messageMock,
    );
  });

  group('ContratoViewmodel', () {
    group('listMe', () {
      final tContratosList = [ContratoEntityMock()];
      late ContratoGeralEntityMock tGeralEntityMock;
      late PaginacaoEntityMock tPaginacaoMock;

      setUp(() {
        tGeralEntityMock = ContratoGeralEntityMock();
        tPaginacaoMock = PaginacaoEntityMock();

        when(() => tGeralEntityMock.data).thenReturn(tContratosList);
        when(() => tGeralEntityMock.pagination).thenReturn(tPaginacaoMock);
        when(() => tPaginacaoMock.currentPage).thenReturn(1);
        when(() => tPaginacaoMock.totalPages).thenReturn(3);
      });

      test(
        'deve atualizar contratos, currentPage, totalPages, definir serverError como false e desligar isLoading ao listar com sucesso',
        () async {
          when(() => repositoryMock.listMe(page: any(named: 'page')))
              .thenAnswer((_) async => Success(tGeralEntityMock));

          final future = viewmodel.listMe(page: 1);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isFalse);
          expect(viewmodel.contratos, equals(tContratosList));
          expect(viewmodel.currentPage, equals(1));
          expect(viewmodel.totalPages, equals(3));

          verify(() => repositoryMock.listMe(page: 1)).called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve usar valores padrao para currentPage e totalPages quando pagination for nulo no resultado',
        () async {
          when(() => tGeralEntityMock.pagination).thenReturn(null);
          when(() => repositoryMock.listMe(page: any(named: 'page')))
              .thenAnswer((_) async => Success(tGeralEntityMock));

          await viewmodel.listMe(page: 2);

          expect(viewmodel.serverError, isFalse);
          expect(viewmodel.contratos, equals(tContratosList));
          expect(viewmodel.currentPage, equals(2));
          expect(viewmodel.totalPages, equals(1));
        },
      );

      test(
        'deve definir serverError como true, exibir mensagem de erro e desligar isLoading em caso de falha com RestException',
        () async {
          final tException = RestException(
            message: 'Erro ao carregar contratos',
            statusCode: 400,
          );

          when(() => repositoryMock.listMe(page: any(named: 'page')))
              .thenAnswer((_) async => Failure(tException));

          when(() => messageMock.showMessageError(any()))
              .thenAnswer((_) async {});

          final future = viewmodel.listMe(page: 1);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.contratos, isNull);

          verify(() => repositoryMock.listMe(page: 1)).called(1);
          verify(
            () => messageMock.showMessageError(
              RestException.getErrorMessage(tException),
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir erro inesperado quando listMe falhar com excecao nao mapeada',
        () async {
          when(() => repositoryMock.listMe(page: any(named: 'page')))
              .thenAnswer((_) async => Failure(Exception()));

          when(() => messageMock.showMessageError(any()))
              .thenAnswer((_) async {});

          await viewmodel.listMe(page: 1);

          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.isLoading, isFalse);

          verify(
            () => messageMock.showMessageError(
              TextConstant.unexpectedError,
            ),
          ).called(1);
        },
      );
    });

    group('getPdfByContratoId', () {
      const tContratoId = 10;
      final tPdfBytes = Uint8List.fromList([37, 80, 68, 70]);

      test(
        'deve atualizar pdfFile, definir serverError como false e desligar isLoading ao obter PDF com sucesso',
        () async {
          when(() => repositoryMock.getPdfByContratoId(tContratoId))
              .thenAnswer((_) async => Success(tPdfBytes));

          final future = viewmodel.getPdfByContratoId(tContratoId);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isFalse);
          expect(viewmodel.pdfFile, equals(tPdfBytes));

          verify(() => repositoryMock.getPdfByContratoId(tContratoId))
              .called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve definir serverError como true, exibir mensagem de erro e desligar isLoading em caso de falha',
        () async {
          final tException = RestException(
            message: 'Erro ao carregar o arquivo PDF',
            statusCode: 500,
          );

          when(() => repositoryMock.getPdfByContratoId(tContratoId))
              .thenAnswer((_) async => Failure(tException));

          when(() => messageMock.showMessageError(any()))
              .thenAnswer((_) async {});

          final future = viewmodel.getPdfByContratoId(tContratoId);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.pdfFile, isNull);

          verify(() => repositoryMock.getPdfByContratoId(tContratoId))
              .called(1);
          verify(
            () => messageMock.showMessageError(
              RestException.getErrorMessage(tException),
            ),
          ).called(1);
        },
      );
    });

    group('registerSignatureMe', () {
      final tParam = ContratoRegisterSignatureParamMock();

      test(
        'deve exibir mensagem de sucesso, definir serverError como false e desligar isLoading ao registrar assinatura com sucesso',
        () async {
          when(() => repositoryMock.registerSignatureMe(tParam))
              .thenAnswer((_) async => Success(unit));

          when(() => messageMock.showMessageSuccess(any(), any()))
              .thenReturn(null);

          final future = viewmodel.registerSignatureMe(tParam);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isFalse);

          verify(() => repositoryMock.registerSignatureMe(tParam)).called(1);
          verify(
            () => messageMock.showMessageSuccess(
              TextConstant.sucessSignatureContractTitle,
              TextConstant.sucessSignatureContractMessage,
            ),
          ).called(1);
          verifyNever(() => messageMock.showMessageError(any()));
        },
      );

      test(
        'deve definir serverError como true, exibir mensagem de erro e desligar isLoading em caso de falha com RestException',
        () async {
          final tException = RestException(
            message: 'Erro ao assinar contrato',
            statusCode: 422,
          );

          when(() => repositoryMock.registerSignatureMe(tParam))
              .thenAnswer((_) async => Failure(tException));

          when(() => messageMock.showMessageError(any()))
              .thenAnswer((_) async {});

          final future = viewmodel.registerSignatureMe(tParam);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isTrue);

          verify(() => repositoryMock.registerSignatureMe(tParam)).called(1);
          verify(
            () => messageMock.showMessageError(
              RestException.getErrorMessage(tException),
            ),
          ).called(1);
          verifyNever(() => messageMock.showMessageSuccess(any(), any()));
        },
      );
    });

    group('cleanPDF', () {
      test('deve redefinir pdfFile para null quando executado', () {
        viewmodel.pdfFile = Uint8List.fromList([1, 2, 3]);

        viewmodel.cleanPDF();

        expect(viewmodel.pdfFile, isNull);
      });
    });
  });
}