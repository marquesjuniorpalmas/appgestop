// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/features/home/domain/entities/carro_carta_verde_entity.dart';
import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';
import 'package:gestop/app/features/home/domain/repository/carro_repository.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/services/messages/result_message_service.dart';

part 'carro_viewmodel.g.dart';

class CarroViewmodel = CarroViewmodelBase with _$CarroViewmodel;

abstract class CarroViewmodelBase with Store {
  final ResultMessageService resultMessageService;
  final CarroRepository carroRepository;
  CarroViewmodelBase({
    required this.resultMessageService,
    required this.carroRepository,
  });

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  CarroCartaVerdeEntity? carCard;

  @observable
  List<CarroEntity>? cars;

  @observable
  int currentPage = 1;

  @observable
  int totalPages = 1;

  @action
  Future<void> showCartaVerde() async {
    isLoading = true;

    final result = await carroRepository.showCartaVerde();

    result.fold(
      (success) {
        serverError = false;
        carCard = success;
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

  @action
  Future<void> listAll({int page = 1, int perPage=10}) async {
    isLoading = true;

    final result = await carroRepository.listAll(page: page, perPage: perPage);

    result.fold(
      (success) {
        serverError = false;

        cars = success.data;
        currentPage = success.pagination?.currentPage ?? page;
        totalPages = success.pagination?.totalPages ?? 1;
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

  @action
  clean() {
    carCard = null;
  }
}
