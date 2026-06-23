// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/home/domain/entities/categoria_tipo_documento_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/categoria_tipo_documento/categoria_tipo_documento_viewmodel.dart';

part 'categoria_tipo_documento_controller.g.dart';

class CategoriaTipoDocumentoController = CategoriaTipoDocumentoControllerBase
    with _$CategoriaTipoDocumentoController;

abstract class CategoriaTipoDocumentoControllerBase with Store {
  final CategoriaTipoDocumentoViewmodel categoriaTipoDocumentoViewmodel;
  CategoriaTipoDocumentoControllerBase({
    required this.categoriaTipoDocumentoViewmodel,
  });

  @computed
  bool get isLoading => categoriaTipoDocumentoViewmodel.isLoading;

  @computed
  bool get isServerError => categoriaTipoDocumentoViewmodel.serverError;

  @computed
  List<CategoriaTipoDocumentoEntity>? get categoryDocumentTypes =>
      categoriaTipoDocumentoViewmodel.categoryDocumentTypes;

  @action
  Future<void> listAllActive() async {
    await categoriaTipoDocumentoViewmodel.listAllActive();
  }
}
