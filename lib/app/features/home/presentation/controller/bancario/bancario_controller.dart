// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/home/domain/entities/bancario_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/bancario/bancario_viewmodel.dart';

part 'bancario_controller.g.dart';

class BancarioController = BancarioControllerBase with _$BancarioController;

abstract class BancarioControllerBase with Store {
  final BancarioViewmodel bancarioViewmodel;
  BancarioControllerBase({
    required this.bancarioViewmodel,
  });

   @computed
  bool get isLoading => bancarioViewmodel.isLoading;

  @computed
  bool get isServerError => bancarioViewmodel.serverError;

  @computed
  BancarioEntity? get bank => bancarioViewmodel.bank;

  Future<void> showMe() async {
    await bancarioViewmodel.showMe();
  }

  clean() {
    bancarioViewmodel.clean();
  }
}
