// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/home/domain/entities/tipo_pessoa_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/tipo_pessoa/tipo_pessoa_viewmodel.dart';

part 'tipo_pessoa_controller.g.dart';

class TipoPessoaController = TipoPessoaControllerBase
    with _$TipoPessoaController;

abstract class TipoPessoaControllerBase with Store {
  final TipoPessoaViewmodel tipoPessoaViewmodel;
  TipoPessoaControllerBase({required this.tipoPessoaViewmodel});

  @computed
  bool get isLoading => tipoPessoaViewmodel.isLoading;

  @computed
  bool get isServerError => tipoPessoaViewmodel.serverError;

  @computed
  List<TipoPessoaEntity>? get tipoPessoas => tipoPessoaViewmodel.tipoPessoas;

  @action
  Future<void> listAllActive() async {
    await tipoPessoaViewmodel.listAllActive();
  }
}
