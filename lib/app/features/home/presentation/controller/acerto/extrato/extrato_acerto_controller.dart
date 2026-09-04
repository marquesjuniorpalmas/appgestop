// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:typed_data';

import 'package:gestop/app/features/home/domain/entities/extrato_acerto_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/acerto/extrato/extrato_acerto_viewmodel.dart';

part 'extrato_acerto_controller.g.dart';

class ExtratoAcertoController = ExtratoAcertoControllerBase
    with _$ExtratoAcertoController;

abstract class ExtratoAcertoControllerBase with Store {
  final ExtratoAcertoViewmodel extratoAcertoViewmodel;
  ExtratoAcertoControllerBase({required this.extratoAcertoViewmodel});

  @computed
  bool get isLoading => extratoAcertoViewmodel.isLoading;

  @computed
  bool get isServerError => extratoAcertoViewmodel.serverError;

  @computed
  List<ExtratoAcertoEntity>? get extratos => extratoAcertoViewmodel.extratos;

  @computed
  Uint8List? get pdfFile => extratoAcertoViewmodel.pdfFile;

  @action
  Future<void> listAllMe() async {
    await extratoAcertoViewmodel.listMe();
  }

  @action
  Future<void> getPdfByAcertoId(int param) async {
    await extratoAcertoViewmodel.getPdfByAcertoId(param);
  }

  
  @action
  Future<void> cleanPDF() async {
    await extratoAcertoViewmodel.cleanPDF();
  }
}
