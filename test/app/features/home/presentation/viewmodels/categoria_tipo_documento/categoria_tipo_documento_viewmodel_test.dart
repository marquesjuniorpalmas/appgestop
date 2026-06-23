import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/categoria_tipo_documento_entity.dart';
import 'package:gestop/app/features/home/domain/repository/categoria_tipo_documento_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/categoria_tipo_documento/categoria_tipo_documento_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class CategoriaTipoDocumentoRepositoryMock extends Mock
    implements CategoriaTipoDocumentoRepository {}

class ResultMessageServiceMock extends Mock
    implements ResultMessageService {}

void main() {
  late CategoriaTipoDocumentoRepositoryMock repositoryMock;
  late ResultMessageServiceMock messageMock;
  late CategoriaTipoDocumentoViewmodel viewmodel;

  setUp(() {
    repositoryMock = CategoriaTipoDocumentoRepositoryMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = CategoriaTipoDocumentoViewmodel(
      categoriaTipoDocumentoRepository: repositoryMock,
      resultMessageService: messageMock,
    );
  });

  group('CategoriaTipoDocumentoViewmodel', () {
    group('listAllActive', () {
      test(
        'deve listar categorias de tipos de documentos ativos com sucesso',
        () async {
          final categoryDocumentTypes = [
            const CategoriaTipoDocumentoEntity(
              id: 1,
              nome: 'Documentos Pessoais',
              ativo: true,
            ),
            const CategoriaTipoDocumentoEntity(
              id: 2,
              nome: 'Veículos',
              ativo: true,
            ),
          ];

          when(
            () => repositoryMock.listAllActive(),
          ).thenAnswer(
            (_) async => Success(categoryDocumentTypes),
          );

          await viewmodel.listAllActive();

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.categoryDocumentTypes, isNotNull);
          expect(viewmodel.categoryDocumentTypes!.length, 2);

          expect(viewmodel.categoryDocumentTypes![0].id, 1);
          expect(
            viewmodel.categoryDocumentTypes![0].nome,
            'Documentos Pessoais',
          );
          expect(
            viewmodel.categoryDocumentTypes![0].ativo,
            true,
          );

          expect(viewmodel.categoryDocumentTypes![1].id, 2);
          expect(
            viewmodel.categoryDocumentTypes![1].nome,
            'Veículos',
          );
          expect(
            viewmodel.categoryDocumentTypes![1].ativo,
            true,
          );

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
                message:
                    TextConstant.errorCategoryDocumentTypeListMessage,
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
              TextConstant.errorCategoryDocumentTypeListMessage,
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
            (_) async => Success(
              <CategoriaTipoDocumentoEntity>[],
            ),
          );

          await viewmodel.listAllActive();

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.categoryDocumentTypes, isEmpty);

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