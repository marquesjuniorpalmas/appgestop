// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/home/domain/entities/carro_carta_verde_entity.dart';
import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/carro/carro_viewmodel.dart';

part 'carro_controller.g.dart';

class CarroController = CarroControllerBase with _$CarroController;

abstract class CarroControllerBase with Store {
  final CarroViewmodel carroViewmodel;
  CarroControllerBase({required this.carroViewmodel});

  @computed
  bool get isLoading => carroViewmodel.isLoading;

  @computed
  bool get isServerError => carroViewmodel.serverError;

  @computed
  CarroCartaVerdeEntity? get carCard => carroViewmodel.carCard;

  @computed
  List<CarroEntity>? get cars => carroViewmodel.cars;

  @computed
  int get currentPage => carroViewmodel.currentPage;

  @computed
  int get totalPages => carroViewmodel.totalPages;

  Future<void> showCartaVerde() async {
    await carroViewmodel.showCartaVerde();
  }

  @action
  Future<void> listAll({int page = 1, int perPage = 10}) async {
    await carroViewmodel.listAll(page: page, perPage: perPage);
  }

  @action
  Future<void> changePage(int page) async {
    await listAll(page: page);
  }

  clean() {
    carroViewmodel.clean();
  }
}
