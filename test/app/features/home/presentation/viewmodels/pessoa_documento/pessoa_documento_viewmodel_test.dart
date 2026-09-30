import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/paginacao_entity.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_documento_geral_entity.dart';
import 'package:gestop/app/features/home/domain/params/pessoa_documento/pessoa_documento_register_param.dart';
import 'package:gestop/app/features/home/domain/repository/pessoa_documento_repository.dart';
import 'package:gestop/app/features/home/presentation/viewmodels/pessoa_documento/pessoa_documento_viewmodel.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class PessoaDocumentoRepositoryMock extends Mock
    implements PessoaDocumentoRepository {}

class ResultMessageServiceMock extends Mock
    implements ResultMessageService {}

class PessoaDocumentoGeralEntityMock extends Mock
    implements PessoaDocumentoGeralEntity {}

class PaginacaoEntityMock extends Mock implements PaginacaoEntity {}

void main() {
  late PessoaDocumentoRepositoryMock repositoryMock;
  late ResultMessageServiceMock messageMock;
  late PessoaDocumentoViewmodel viewmodel;
  late PessoaDocumentoRegisterParam param;

  final tPessoaDocumentos = [
    const PessoaDocumentoEntity(
      id: 705,
      pessoaId: 10646,
      tipoDocumentosId: 5,
      tipoDocumentoNome: 'Condutor-anexo cartão tvde',
      caminho: 'app/output/2/condutor/10646/doc1.pdf',
      status: 'Iniciado - Aguardando Parceiro',
      statusId: 1,
      observacao: 'Qualquer Coisa',
    ),
    const PessoaDocumentoEntity(
      id: 701,
      pessoaId: 10646,
      tipoDocumentosId: 7,
      tipoDocumentoNome: 'Viatura-carta cedência',
      caminho: 'app/output/2/condutor/10646/doc2.pdf',
      status: 'Iniciado - Aguardando Parceiro',
      statusId: 1,
      observacao: null,
    ),
  ];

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
        'deve cadastrar documento com sucesso retornando Unit',
        () async {
          when(
            () => repositoryMock.registerMe(param),
          ).thenAnswer(
            (_) async => Success(unit),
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
              TextConstant.sucessRegisterDocumentTitle(param.tipoDocumento),
              TextConstant.sucessRegisterDocumentMessage(param.tipoDocumento),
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
                message: TextConstant.errorPersonDocumentSaveMessage,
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
              TextConstant.errorPersonDocumentSaveMessage,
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

    group('listMe', () {
      late PessoaDocumentoGeralEntityMock tGeralEntityMock;
      late PaginacaoEntityMock tPaginacaoMock;

      setUp(() {
        tGeralEntityMock = PessoaDocumentoGeralEntityMock();
        tPaginacaoMock = PaginacaoEntityMock();

        when(() => tGeralEntityMock.data).thenReturn(tPessoaDocumentos);
        when(() => tGeralEntityMock.pagination).thenReturn(tPaginacaoMock);
        when(() => tPaginacaoMock.currentPage).thenReturn(2);
        when(() => tPaginacaoMock.totalPages).thenReturn(4);
      });

      test(
        'deve buscar e carregar lista de documentos, currentPage e totalPages com sucesso',
        () async {
          when(
            () => repositoryMock.listMe(page: any(named: 'page')),
          ).thenAnswer(
            (_) async => Success(tGeralEntityMock),
          );

          await viewmodel.listMe(page: 2);

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.personDocuments, equals(tPessoaDocumentos));
          expect(viewmodel.currentPage, equals(2));
          expect(viewmodel.totalPages, equals(4));

          verify(
            () => repositoryMock.listMe(page: 2),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageError(any()),
          );
        },
      );

      test(
        'deve usar valores padrao para currentPage e totalPages quando pagination for nulo',
        () async {
          when(() => tGeralEntityMock.pagination).thenReturn(null);

          when(
            () => repositoryMock.listMe(page: any(named: 'page')),
          ).thenAnswer(
            (_) async => Success(tGeralEntityMock),
          );

          await viewmodel.listMe(page: 3);

          expect(viewmodel.serverError, false);
          expect(viewmodel.personDocuments, equals(tPessoaDocumentos));
          expect(viewmodel.currentPage, equals(3));
          expect(viewmodel.totalPages, equals(1));
        },
      );

      test(
        'deve exibir erro customizado ao falhar na listagem com RestException 400/422',
        () async {
          when(
            () => repositoryMock.listMe(page: any(named: 'page')),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorPersonDocumentListMessage,
                statusCode: 400,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.listMe(page: 1);

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorPersonDocumentListMessage,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir mensagem genérica de servidor quando listMe retornar erro 500',
        () async {
          when(
            () => repositoryMock.listMe(page: any(named: 'page')),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: 'Erro no servidor',
                statusCode: 500,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.listMe(page: 1);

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
        'deve exibir erro inesperado quando listMe falhar com exceção não mapeada',
        () async {
          when(
            () => repositoryMock.listMe(page: any(named: 'page')),
          ).thenAnswer(
            (_) async => Failure(
              Exception(),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.listMe(page: 1);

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

    group('listMeActived', () {
      test(
        'deve buscar e carregar lista de documentos ativos com sucesso',
        () async {
          when(
            () => repositoryMock.listMeActived(),
          ).thenAnswer(
            (_) async => Success(tPessoaDocumentos),
          );

          await viewmodel.listMeActived();

          expect(viewmodel.serverError, false);
          expect(viewmodel.isLoading, false);
          expect(viewmodel.personDocumentsActived, equals(tPessoaDocumentos));

          verify(
            () => repositoryMock.listMeActived(),
          ).called(1);

          verifyNever(
            () => messageMock.showMessageError(any()),
          );
        },
      );

      test(
        'deve exibir erro customizado ao falhar na listagem de ativos com RestException',
        () async {
          when(
            () => repositoryMock.listMeActived(),
          ).thenAnswer(
            (_) async => Failure(
              RestException(
                message: TextConstant.errorPersonDocumentListMessage,
                statusCode: 422,
              ),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.listMeActived();

          expect(viewmodel.serverError, true);
          expect(viewmodel.isLoading, false);

          verify(
            () => messageMock.showMessageError(
              TextConstant.errorPersonDocumentListMessage,
            ),
          ).called(1);
        },
      );

      test(
        'deve exibir erro inesperado quando listMeActived falhar com exceção não mapeada',
        () async {
          when(
            () => repositoryMock.listMeActived(),
          ).thenAnswer(
            (_) async => Failure(
              Exception(),
            ),
          );

          when(
            () => messageMock.showMessageError(any()),
          ).thenReturn(null);

          await viewmodel.listMeActived();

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