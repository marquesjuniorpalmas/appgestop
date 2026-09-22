// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/features/home/domain/entities/cartao_frota_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/repository/cartao_frota_repository.dart';

part 'cartao_frota_viewmodel.g.dart';

class CartaoFrotaViewmodel = CartaoFrotaViewmodelBase with _$CartaoFrotaViewmodel;

abstract class CartaoFrotaViewmodelBase with Store {
  final ResultMessageService resultMessageService;
  final CartaoFrotaRepository cartaoFrotaRepository;
  CartaoFrotaViewmodelBase({
    required this.resultMessageService,
    required this.cartaoFrotaRepository,
  });

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  List<CartaoFrotaEntity>? fleetCards;

  @action
  Future<void> listMe() async {
    isLoading = true;

    final result = await cartaoFrotaRepository.listMe();

    result.fold(
      (success) {
        serverError = false;
        fleetCards = success;
      },
      (failure) {
        serverError = true;
        resultMessageService.showMessageError(
          RestException.getErrorMessage(failure),
        );
      },
    );

    isLoading = false;
  }
}
