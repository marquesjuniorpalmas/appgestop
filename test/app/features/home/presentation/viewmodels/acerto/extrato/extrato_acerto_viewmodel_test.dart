import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/entities/extrato_acerto_entity.dart';
import 'package:gestop/app/features/home/domain/entities/extrato_acerto_geral_entity.dart';
import 'package:gestop/app/features/home/domain/entities/paginacao_entity.dart';
import 'package:gestop/app/features/home/domain/repository/extrato_acerto_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/acerto/extrato/extrato_acerto_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class ExtratoAcertoRepositoryMock extends Mock
    implements ExtratoAcertoRepository {}

class ResultMessageServiceMock extends Mock implements ResultMessageService {}

class ExtratoAcertoEntityMock extends Mock implements ExtratoAcertoEntity {}

class ExtratoAcertoGeralEntityMock extends Mock
    implements ExtratoAcertoGeralEntity {}

class PaginacaoEntityMock extends Mock implements PaginacaoEntity {}

void main() {
  late ExtratoAcertoRepositoryMock extratoAcertoRepositoryMock;
  late ResultMessageServiceMock resultMessageServiceMock;
  late ExtratoAcertoViewmodel viewmodel;

  setUp(() {
    extratoAcertoRepositoryMock = ExtratoAcertoRepositoryMock();
    resultMessageServiceMock = ResultMessageServiceMock();

    viewmodel = ExtratoAcertoViewmodel(
      extratoAcertoRepository: extratoAcertoRepositoryMock,
      resultMessageService: resultMessageServiceMock,
    );
  });

  group('ExtratoAcertoViewmodel', () {
    group('listMe', () {
      final tExtratosList = [ExtratoAcertoEntityMock()];
      late ExtratoAcertoGeralEntityMock tGeralEntity;
      late PaginacaoEntityMock tPaginacao;

      setUp(() {
        tGeralEntity = ExtratoAcertoGeralEntityMock();
        tPaginacao = PaginacaoEntityMock();

        when(() => tGeralEntity.data).thenReturn(tExtratosList);
        when(() => tGeralEntity.pagination).thenReturn(tPaginacao);
        when(() => tPaginacao.currentPage).thenReturn(2);
        when(() => tPaginacao.totalPages).thenReturn(5);
      });

      test(
        'deve atualizar extratos, currentPage, totalPages, definir serverError como false e desligar isLoading ao listar com sucesso',
        () async {
          when(() => extratoAcertoRepositoryMock.listMe(page: any(named: 'page')))
              .thenAnswer((_) async => Success(tGeralEntity));

          final future = viewmodel.listMe(page: 2);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isFalse);
          expect(viewmodel.extratos, equals(tExtratosList));
          expect(viewmodel.currentPage, equals(2));
          expect(viewmodel.totalPages, equals(5));

          verify(() => extratoAcertoRepositoryMock.listMe(page: 2)).called(1);
          verifyNever(() => resultMessageServiceMock.showMessageError(any()));
        },
      );

      test(
        'deve usar valores padrao para currentPage e totalPages quando pagination for nulo no resultado',
        () async {
          when(() => tGeralEntity.pagination).thenReturn(null);
          when(() => extratoAcertoRepositoryMock.listMe(page: any(named: 'page')))
              .thenAnswer((_) async => Success(tGeralEntity));

          await viewmodel.listMe(page: 3);

          expect(viewmodel.currentPage, equals(3));
          expect(viewmodel.totalPages, equals(1));
          expect(viewmodel.extratos, equals(tExtratosList));
        },
      );

      test(
        'deve definir serverError como true, exibir mensagem de erro e desligar isLoading em caso de falha',
        () async {
          final tException = RestException(
            message: 'Erro ao carregar extratos',
            statusCode: 400,
          );

          when(() => extratoAcertoRepositoryMock.listMe(page: any(named: 'page')))
              .thenAnswer((_) async => Failure(tException));

          when(() => resultMessageServiceMock.showMessageError(any()))
              .thenAnswer((_) async {});

          final future = viewmodel.listMe(page: 1);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.extratos, isNull);

          verify(() => extratoAcertoRepositoryMock.listMe(page: 1)).called(1);
          verify(
            () => resultMessageServiceMock.showMessageError(
              RestException.getErrorMessage(tException),
            ),
          ).called(1);
        },
      );
    });

    group('getPdfByAcertoId', () {
      const tAcertoId = 1;
      final tPdfBytes = Uint8List.fromList([37, 80, 68, 70]);

      test(
        'deve atualizar pdfFile, definir serverError como false e desligar isLoading ao obter PDF com sucesso',
        () async {
          when(() => extratoAcertoRepositoryMock.getPdfByAcertoId(tAcertoId))
              .thenAnswer((_) async => Success(tPdfBytes));

          final future = viewmodel.getPdfByAcertoId(tAcertoId);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isFalse);
          expect(viewmodel.pdfFile, equals(tPdfBytes));

          verify(() => extratoAcertoRepositoryMock.getPdfByAcertoId(tAcertoId))
              .called(1);
          verifyNever(() => resultMessageServiceMock.showMessageError(any()));
        },
      );

      test(
        'deve definir serverError como true, exibir mensagem de erro e desligar isLoading em caso de falha',
        () async {
          final tException = RestException(
            message: 'Erro ao carregar o arquivo PDF',
            statusCode: 500,
          );

          when(() => extratoAcertoRepositoryMock.getPdfByAcertoId(tAcertoId))
              .thenAnswer((_) async => Failure(tException));

          when(() => resultMessageServiceMock.showMessageError(any()))
              .thenAnswer((_) async {});

          final future = viewmodel.getPdfByAcertoId(tAcertoId);

          expect(viewmodel.isLoading, isTrue);

          await future;

          expect(viewmodel.isLoading, isFalse);
          expect(viewmodel.serverError, isTrue);
          expect(viewmodel.pdfFile, isNull);

          verify(() => extratoAcertoRepositoryMock.getPdfByAcertoId(tAcertoId))
              .called(1);
          verify(
            () => resultMessageServiceMock.showMessageError(
              RestException.getErrorMessage(tException),
            ),
          ).called(1);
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