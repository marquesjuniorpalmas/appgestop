// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/features/home/domain/entities/categoria_tipo_documento_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/repository/categoria_tipo_documento_repository.dart';

part 'categoria_tipo_documento_viewmodel.g.dart';

class CategoriaTipoDocumentoViewmodel = CategoriaTipoDocumentoViewmodelBase
    with _$CategoriaTipoDocumentoViewmodel;

abstract class CategoriaTipoDocumentoViewmodelBase with Store {
  final ResultMessageService resultMessageService;
  final CategoriaTipoDocumentoRepository categoriaTipoDocumentoRepository;
  CategoriaTipoDocumentoViewmodelBase({
    required this.resultMessageService,
    required this.categoriaTipoDocumentoRepository,
  });

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  List<CategoriaTipoDocumentoEntity>? categoryDocumentTypes;

  @action
  Future<void> listAllActive() async {
    isLoading = true;

    final result = await categoriaTipoDocumentoRepository.listAllActive();

    result.fold(
      (success) {
        serverError = false;
        categoryDocumentTypes = success;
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
