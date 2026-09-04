// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:gestop/app/features/home/domain/params/conta/conta_read_ia_param.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/conta/conta_viewmodel.dart';

part 'conta_controller.g.dart';

class ContaController = ContaControllerBase with _$ContaController;

abstract class ContaControllerBase with Store {
  final ContaViewmodel contaViewmodel;
  ContaControllerBase({required this.contaViewmodel});

  @computed
  bool get isLoading => contaViewmodel.isLoading;

  @computed
  bool get isServerError => contaViewmodel.serverError;

  @computed
  ContaReadIaParam? get contaReadIaParam => contaViewmodel.contaReadIaParam;

  Future<void> readDocsIa(File params) async {
    await contaViewmodel.readDocsIa(params);
  }

  Future<void> clear() async {
    await contaViewmodel.clear();
  }
}
