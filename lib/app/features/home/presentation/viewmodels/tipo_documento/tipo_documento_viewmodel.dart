// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/features/home/domain/entities/tipo_documento_entity.dart';
import 'package:gestop/app/features/home/domain/entities/tipo_documento_geral_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/repository/tipo_documento_repository.dart';

part 'tipo_documento_viewmodel.g.dart';

class TipoDocumentoViewmodel = TipoDocumentoViewmodelBase
    with _$TipoDocumentoViewmodel;

abstract class TipoDocumentoViewmodelBase with Store {
  final ResultMessageService resultMessageService;
  final TipoDocumentoRepository tipoDocumentoRepository;
  TipoDocumentoViewmodelBase({
    required this.resultMessageService,
    required this.tipoDocumentoRepository,
  });

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  bool searched = false;

  @observable
  List<TipoDocumentoEntity>? documentTypes;

  @observable
  TipoDocumentoGeralEntity? generalDocumentType;

  @action
  void clear() {
    searched = false;
    documentTypes = null;
    generalDocumentType = null;
  }

  @action
  Future<void> listAllActiveByCategory(String param) async {
    isLoading = true;
    searched = false;
    documentTypes = null;

    final result = await tipoDocumentoRepository.listAllActiveByCategory(param);

    result.fold(
      (success) {
        serverError = false;
        documentTypes = success;
        searched = true;
      },
      (failure) {
        serverError = true;
        searched = true;
        resultMessageService.showMessageError(
          RestException.getErrorMessage(failure),
        );
      },
    );

    isLoading = false;
  }

  @action
  Future<void> generalInformations() async {
    isLoading = true;

    final result = await tipoDocumentoRepository.generalInformations();

    result.fold(
      (success) {
        serverError = false;
        generalDocumentType = success;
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
