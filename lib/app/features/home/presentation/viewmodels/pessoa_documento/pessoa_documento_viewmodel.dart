// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';
import 'package:gestop/app/features/home/domain/params/pessoa_documento/pessoa_documento_register_param.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/repository/pessoa_documento_repository.dart';

part 'pessoa_documento_viewmodel.g.dart';

class PessoaDocumentoViewmodel = PessoaDocumentoViewmodelBase
    with _$PessoaDocumentoViewmodel;

abstract class PessoaDocumentoViewmodelBase with Store {
  final ResultMessageService resultMessageService;
  final PessoaDocumentoRepository pessoaDocumentoRepository;
  PessoaDocumentoViewmodelBase({
    required this.resultMessageService,
    required this.pessoaDocumentoRepository,
  });

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  List<PessoaDocumentoEntity>? personDocuments;

  @observable
  List<PessoaDocumentoEntity>? personDocumentsActived;

  @observable
  int currentPage = 1;

  @observable
  int totalPages = 1;

  @action
  Future<void> registerMe(PessoaDocumentoRegisterParam data) async {
    isLoading = true;

    final result = await pessoaDocumentoRepository.registerMe(data);

    result.fold(
      (success) async {
        serverError = false;
        resultMessageService.showMessageSuccess(
          TextConstant.sucessRegisterDocumentTitle(data.tipoDocumento),
          TextConstant.sucessRegisterDocumentMessage(data.tipoDocumento),
        );
      },
      (failure) {
        serverError = true;
        resultMessageService.showMessageError(
          RestException.getErrorMessage(failure),
        );
      },
    );

    isLoading = false;
  }

  @action
  Future<void> listMe({int page = 1}) async {
    isLoading = true;

    final result = await pessoaDocumentoRepository.listMe(page: page);

    result.fold(
      (success) {
        serverError = false;
        personDocuments = success.data;
        currentPage = success.pagination?.currentPage ?? page;
        totalPages = success.pagination?.totalPages ?? 1;
      },
      (failure) {
        serverError = true;
        resultMessageService.showMessageError(
          RestException.getErrorMessage(failure),
        );
      },
    );

    isLoading = false;
  }

  @action
  Future<void> listMeActived() async {
    isLoading = true;

    final result = await pessoaDocumentoRepository.listMeActived();

    result.fold(
      (success) {
        serverError = false;
        personDocumentsActived = success;
      },
      (failure) {
        serverError = true;
        resultMessageService.showMessageError(
          RestException.getErrorMessage(failure),
        );
      },
    );

    isLoading = false;
  }
}
