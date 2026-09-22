// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/carro/carro_viewmodel.dart';

part 'carro_controller.g.dart';

class CarroController = CarroControllerBase with _$CarroController;

abstract class CarroControllerBase with Store {
  final CarroViewmodel carroViewmodel;
  CarroControllerBase({
    required this.carroViewmodel,
  });

  @computed
  bool get isLoading => carroViewmodel.isLoading;

  @computed
  bool get isServerError => carroViewmodel.serverError;

  @computed
  CarroEntity? get car => carroViewmodel.car;

  Future<void> showCartaVerde() async {
    await carroViewmodel.showCartaVerde();
  }

  clean() {
    carroViewmodel.clean();
  }
}
