// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/home/domain/entities/pessoa_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/pessoa/pessoa_viewmodel.dart';

part 'pessoa_controller.g.dart';

class PessoaController = PessoaControllerBase with _$PessoaController;

abstract class PessoaControllerBase with Store {
  final PessoaViewmodel pessoaViewmodel;
  PessoaControllerBase({required this.pessoaViewmodel});

  @computed
  bool get isLoading => pessoaViewmodel.isLoading;

  @computed
  bool get isServerError => pessoaViewmodel.serverError;

  @computed
  PessoaEntity? get person => pessoaViewmodel.person;

  @computed
  PessoaEntity? get fleetPerson => pessoaViewmodel.fleetPerson;

  Future<void> showTvdeCard() async {
    await pessoaViewmodel.showTvdeCard();
  }

  Future<void> showGeneralInformation() async {
    await pessoaViewmodel.showGeneralInformation();
  }

  Future<void> showGestaoFrota() async {
    await pessoaViewmodel.showGestaoFrota();
  }

  Future<void> updatePersonType(int param) async {
    await pessoaViewmodel.updatePersonType(param);
  }

  clean() {
    pessoaViewmodel.clean();
  }
}
