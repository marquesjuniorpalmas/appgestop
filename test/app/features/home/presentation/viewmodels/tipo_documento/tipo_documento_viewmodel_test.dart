import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/tipo_documento_entity.dart';
import 'package:gestop/app/features/home/domain/repository/tipo_documento_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/tipo_documento/tipo_documento_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class TipoDocumentoRepositoryMock extends Mock
    implements TipoDocumentoRepository {}

class ResultMessageServiceMock extends Mock
    implements ResultMessageService {}

void main() {
  late TipoDocumentoRepositoryMock repositoryMock;
  late ResultMessageServiceMock messageMock;
  late TipoDocumentoViewmodel viewmodel;

  setUp(() {
    repositoryMock = TipoDocumentoRepositoryMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = TipoDocumentoViewmodel(
      tipoDocumentoRepository: repositoryMock,
      resultMessageService: messageMock,
    );
  });

  group('TipoDocumentoViewmodel', () {
    group('listAllActive', () {
      test(
        'deve listar tipos de documentos ativos com sucesso',
        () async {
          final documentTypes = [
            const TipoDocumentoEntity(
              id: 1,
              nome: 'CPF',
              ativo: true,
            ),
            const TipoDocumentoEntity(
              id: 2,
              nome: 'RG',
              ativo: true,
            ),
          ];

          when(
            () => repositoryMock.listAllActive(),
          ).thenAnswer(
            (_) async => Success(documentTypes),
          );

          await viewmodel.listAllActive();

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.documentTypes, isNotNull);
          expect(viewmodel.documentTypes!.length, 2);

          expect(viewmodel.documentTypes![0].id, 1);
          expect(viewmodel.documentTypes![0].nome, 'CPF');
          expect(viewmodel.documentTypes![0].ativo, true);

          expect(viewmodel.documentTypes![1].id, 2);
          expect(viewmodel.documentTypes![1].nome, 'RG');
          expect(viewmodel.documentTypes![1].ativo, true);

          verify(
            () => repositoryMock.listAllActive(),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageError(any()),
          );
        },
      );

      test(
        'deve exibir erro quando listAllActive retornar RestException',
        () async {
          when(
            () => repositoryMock.listAllActive(),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorDocumentTypeListMessage,
                statusCode: 422,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.listAllActive();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorDocumentTypeListMessage,
            ),
          ).called(1);

          verify(
            () => repositoryMock.listAllActive(),
          ).called(1);
        },
      );

      test(
        'deve exibir erro inesperado quando listAllActive falhar',
        () async {
          when(
            () => repositoryMock.listAllActive(),
          ).thenAnswer(
            (_) async => Failure(
              Exception(),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.listAllActive();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.unexpectedError,
            ),
          ).called(1);

          verify(
            () => repositoryMock.listAllActive(),
          ).called(1);
        },
      );

      test(
        'deve retornar lista vazia com sucesso',
        () async {
          when(
            () => repositoryMock.listAllActive(),
          ).thenAnswer(
            (_) async => Success(<TipoDocumentoEntity>[]),
          );

          await viewmodel.listAllActive();

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.documentTypes, isEmpty);

          verify(
            () => repositoryMock.listAllActive(),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageError(any()),
          );
        },
      );
    });
  });
}