// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:typed_data';

import 'package:gestop/app/features/home/domain/entities/contrato_entity.dart';
import 'package:gestop/app/features/home/domain/params/contrato/contrato_register_signature_param.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/contrato/contrato_viewmodel.dart';

part 'contrato_controller.g.dart';

class ContratoController = ContratoControllerBase with _$ContratoController;

abstract class ContratoControllerBase with Store {
  final ContratoViewmodel contratoViewmodel;
  ContratoControllerBase({required this.contratoViewmodel});

  @computed
  bool get isLoading => contratoViewmodel.isLoading;

  @computed
  bool get isServerError => contratoViewmodel.serverError;

  @computed
  List<ContratoEntity>? get contratos => contratoViewmodel.contratos;

  @computed
  Uint8List? get pdfFile => contratoViewmodel.pdfFile;

  @computed
  int get currentPage => contratoViewmodel.currentPage;

  @computed
  int get totalPages => contratoViewmodel.totalPages;

  @action
  Future<void> listAllMe({int page = 1}) async {
    await contratoViewmodel.listMe(page: page);
  }

  @action
  Future<void> changePage(int page) async {
    await listAllMe(page: page);
  }

  @action
  Future<void> getPdfByContratoId(int param) async {
    await contratoViewmodel.getPdfByContratoId(param);
  }

  @action
  Future<void> registerSignatureMe(ContratoRegisterSignatureParam param) async {
    await contratoViewmodel.registerSignatureMe(param);
  }

  @action
  Future<void> cleanPDF() async {
    await contratoViewmodel.cleanPDF();
  }
}
