import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';
import 'package:gestop/app/features/home/domain/params/pessoa_documento/pessoa_documento_register_param.dart';
import 'package:gestop/app/features/home/domain/repository/pessoa_documento_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/pessoa_documento/pessoa_documento_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class PessoaDocumentoRepositoryMock extends Mock
    implements PessoaDocumentoRepository {}

class ResultMessageServiceMock extends Mock
    implements ResultMessageService {}

void main() {
  late PessoaDocumentoRepositoryMock repositoryMock;
  late ResultMessageServiceMock messageMock;
  late PessoaDocumentoViewmodel viewmodel;
  late PessoaDocumentoRegisterParam param;

  setUp(() {
    repositoryMock = PessoaDocumentoRepositoryMock();
    messageMock = ResultMessageServiceMock();

    viewmodel = PessoaDocumentoViewmodel(
      pessoaDocumentoRepository: repositoryMock,
      resultMessageService: messageMock,
    );

    param = PessoaDocumentoRegisterParam(
      tipoDocumento: 'CNH - Frente',
      documento: File('teste.pdf'),
      observacao: 'Documento teste',
    );
  });

  group('PessoaDocumentoViewmodel', () {
    group('registerMe', () {
      test(
        'deve cadastrar documento com sucesso',
        () async {
          final documento = PessoaDocumentoEntity(
            id: 1,
            pessoaId: 10,
            pessoaDocumentosId: 5,
            caminho: '/storage/documentos/teste.pdf',
            status: 'iniciado',
            observacao: 'Documento teste',
          );

          when(
            () => repositoryMock.registerMe(param),
          ).thenAnswer(
            (_) async => Success(documento),
          );

          when(
            () => messageMock.showMessageSuccess(
              any(),
              any(),
            ),
          ).thenReturn(null);

          await viewmodel.registerMe(param);

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);

          verify(
            () => repositoryMock.registerMe(param),
          ).called(1);

          verify(
            () => messageMock.showMessageSuccess(
              TextConstant.sucessRegisterPessoaDocumentoTitle,
              TextConstant.sucessRegisterPessoaDocumentoMessage,
            ),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageError(any()),
          );
        },
      );

      test(
        'deve exibir erro customizado quando receber RestException 422',
        () async {
          when(
            () => repositoryMock.registerMe(param),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorPessoaDocumentoSaveMessage,
                statusCode: 422,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.registerMe(param);

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorPessoaDocumentoSaveMessage,
            ),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageSuccess(
              any(),
              any(),
            ),
          );
        },
      );

      test(
        'deve exibir mensagem genérica quando receber RestException 500',
        () async {
          when(
            () => repositoryMock.registerMe(param),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: 'erro interno',
                statusCode: 500,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.registerMe(param);

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.serverError,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir erro inesperado quando não receber RestException',
        () async {
          when(
            () => repositoryMock.registerMe(param),
          ).thenAnswer(
            (_) async => Failure(
              Exception(),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.registerMe(param);

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.unexpectedError,
            ),
          ).called(1);
        },
      );
    });
  });
}