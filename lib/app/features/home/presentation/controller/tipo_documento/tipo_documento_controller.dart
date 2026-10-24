// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/home/domain/entities/tipo_documento_entity.dart';
import 'package:gestop/app/features/home/domain/entities/tipo_documento_geral_entity.dart';
import 'package:gestop/app/features/home/domain/entities/tipo_pessoa_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/tipo_documento/tipo_documento_viewmodel.dart';

part 'tipo_documento_controller.g.dart';

class TipoDocumentoController = TipoDocumentoControllerBase
    with _$TipoDocumentoController;

abstract class TipoDocumentoControllerBase with Store {
  final TipoDocumentoViewmodel tipoDocumentoViewmodel;
  TipoDocumentoControllerBase({required this.tipoDocumentoViewmodel});

  @computed
  bool get isLoading => tipoDocumentoViewmodel.isLoading;

  @computed
  bool get isServerError => tipoDocumentoViewmodel.serverError;

  @computed
  bool get searched => tipoDocumentoViewmodel.searched;

  @computed
  List<TipoDocumentoEntity>? get documentTypes =>
      tipoDocumentoViewmodel.documentTypes;

  @computed
  TipoDocumentoGeralEntity? get generalDocumentType =>
      tipoDocumentoViewmodel.generalDocumentType;

  @observable
  int? selectedTipoPessoaId;

  @observable
  String? selectedTipoPessoaNome;

  @action
  void getPersonTypeDefault(List<TipoPessoaEntity> tipoPessoas) {
    final personType = generalDocumentType?.personType;
    if (personType != null &&
        tipoPessoas.isNotEmpty &&
        selectedTipoPessoaId == null) {
      final match = tipoPessoas.where((t) => t.id == personType).firstOrNull;
      if (match != null) {
        selectedTipoPessoaId = match.id;
        selectedTipoPessoaNome = match.nome;
      }
    }
  }

  @action
  Future<void> listAllActiveByCategory(String param) async {
    await tipoDocumentoViewmodel.listAllActiveByCategory(param);
  }

  @action
  Future<void> generalInformations() async {
    await tipoDocumentoViewmodel.generalInformations();
  }

  @action
  void clear() {
    tipoDocumentoViewmodel.clear();
  }
}
