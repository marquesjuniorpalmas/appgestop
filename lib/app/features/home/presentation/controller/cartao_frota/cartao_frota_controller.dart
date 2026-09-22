// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/home/domain/entities/cartao_frota_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/home/presentation/viewmodels/cartao_frota/cartao_frota_viewmodel.dart';

part 'cartao_frota_controller.g.dart';

class CartaoFrotaController = CartaoFrotaControllerBase
    with _$CartaoFrotaController;

abstract class CartaoFrotaControllerBase with Store {
  final CartaoFrotaViewmodel cartaoFrotaViewmodel;
  CartaoFrotaControllerBase({
    required this.cartaoFrotaViewmodel,
  });

   @computed
  bool get isLoading => cartaoFrotaViewmodel.isLoading;

  @computed
  bool get isServerError => cartaoFrotaViewmodel.serverError;

  @computed
  List<CartaoFrotaEntity>? get fleetCards =>
      cartaoFrotaViewmodel.fleetCards;

  @action
  Future<void> listMe() async {
    await cartaoFrotaViewmodel.listMe();
  }
}
