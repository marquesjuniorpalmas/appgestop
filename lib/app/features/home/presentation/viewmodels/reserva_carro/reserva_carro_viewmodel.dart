// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/reserva_carro_entity.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_register.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_proof.dart';
import 'package:gestop/app/features/home/domain/params/reserva_carro/reserva_carro_update_return_data.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/repository/reserva_carro_repository.dart';

part 'reserva_carro_viewmodel.g.dart';

class ReservaCarroViewmodel = ReservaCarroViewmodelBase
    with _$ReservaCarroViewmodel;

abstract class ReservaCarroViewmodelBase with Store {
  final ResultMessageService resultMessageService;
  final ReservaCarroRepository reservaCarroRepository;
  ReservaCarroViewmodelBase({
    required this.resultMessageService,
    required this.reservaCarroRepository,
  });

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  List<ReservaCarroEntity>? reservas;

  @observable
  ReservaCarroEntity? reserva;

  @observable
  int currentPage = 1;

  @observable
  int totalPages = 1;

  CancelToken? listCancelToken;

 @action
  Future<void> listAllMe({
    int page = 1,
    String? tipoReserva,
    String? statusReserva,
  }) async {
    if (listCancelToken != null && !listCancelToken!.isCancelled) {
      listCancelToken!.cancel('Novo clique realizado pelo usuário');
    }

    final currentToken = CancelToken();
    listCancelToken = currentToken;

    isLoading = true;

    final result = await reservaCarroRepository.listAllMe(
      page: page,
      tipoReserva: tipoReserva,
      statusReserva: statusReserva,
      cancelToken: currentToken,
    );

    if (currentToken.isCancelled) {
      return;
    }

    result.fold(
      (success) {
        serverError = false;
        reservas = success.data;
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
  Future<void> detail(int data) async {
    isLoading = true;

    final result = await reservaCarroRepository.detail(data);

    result.fold(
      (success) {
        serverError = false;
        reserva = success;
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
  Future<void> register(ReservaCarroRegister data) async {
    isLoading = true;

    final result = await reservaCarroRepository.register(data);

    result.fold(
      (success) async {
        serverError = false;
        resultMessageService.showMessageSuccess(
          TextConstant.sucessRegisterReservedCarTitle,
          TextConstant.sucessRegisterReservedCarMessage,
        );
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
  Future<void> updateProof(ReservaCarroUpdateProof data) async {
    isLoading = true;

    final result = await reservaCarroRepository.updateProof(data);

    result.fold(
      (success) async {
        serverError = false;
        resultMessageService.showMessageSuccess(
          TextConstant.sucessUpdateProofReservedCarTitle,
          TextConstant.sucessUpdateProofReservedCarMessage,
        );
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
  Future<void> updateReturnDate(ReservaCarroUpdateReturnData data) async {
    isLoading = true;

    final result = await reservaCarroRepository.updateReturnDate(data);

    result.fold(
      (success) async {
        serverError = false;
        resultMessageService.showMessageSuccess(
          TextConstant.sucessUpdateReturnDataReservedCarTitle,
          TextConstant.sucessUpdateReturnDataReservedCarMessage,
        );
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
  Future<void> cancel(int data) async {
    isLoading = true;

    final result = await reservaCarroRepository.cancel(data);

    result.fold(
      (success) async {
        serverError = false;
        resultMessageService.showMessageSuccess(
          TextConstant.sucessCancelReservedCarTitle,
          TextConstant.sucessCancelReservedCarMessage,
        );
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
  cleanReserve() {
    reserva = null;
  }
}
