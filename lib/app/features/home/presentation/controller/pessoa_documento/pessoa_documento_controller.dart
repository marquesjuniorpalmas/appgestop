// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/home/domain/entities/pessoa_documento_entity.dart';
import 'package:gestop/app/features/home/domain/params/pessoa_documento/pessoa_documento_register_param.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/pessoa_documento/pessoa_documento_viewmodel.dart';

part 'pessoa_documento_controller.g.dart';

class PessoaDocumentoController = PessoaDocumentoControllerBase
    with _$PessoaDocumentoController;

abstract class PessoaDocumentoControllerBase with Store {
  final PessoaDocumentoViewmodel pessoaDocumentoViewmodel;
  PessoaDocumentoControllerBase({required this.pessoaDocumentoViewmodel});

  @computed
  bool get isLoading => pessoaDocumentoViewmodel.isLoading;

  @computed
  bool get isServerError => pessoaDocumentoViewmodel.serverError;

  @computed
  List<PessoaDocumentoEntity>? get personDocuments =>
      pessoaDocumentoViewmodel.personDocuments;

  @computed
  List<PessoaDocumentoEntity>? get personDocumentsActived =>
      pessoaDocumentoViewmodel.personDocumentsActived;

  Future<void> registerMe(PessoaDocumentoRegisterParam params) async {
    await pessoaDocumentoViewmodel.registerMe(params);
  }

  Future<void> listMe() async {
    await pessoaDocumentoViewmodel.listMe();
  }

  Future<void> listMeActived() async {
    await pessoaDocumentoViewmodel.listMeActived();
  }
}
