// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:typed_data';

import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/contrato_entity.dart';
import 'package:gestop/app/features/home/domain/params/contrato/contrato_register_signature_param.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/repository/contrato_repository.dart';

part 'contrato_viewmodel.g.dart';

class ContratoViewmodel = ContratoViewmodelBase with _$ContratoViewmodel;

abstract class ContratoViewmodelBase with Store {
  final ResultMessageService resultMessageService;
  final ContratoRepository contratoRepository;
  ContratoViewmodelBase({
    required this.resultMessageService,
    required this.contratoRepository,
  });

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  List<ContratoEntity>? contratos;

  @observable
  Uint8List? pdfFile;

  @observable
  int currentPage = 1;

  @observable
  int totalPages = 1;

  @action
  Future<void> listMe({int page = 1}) async {
    isLoading = true;

    final result = await contratoRepository.listMe(page: page);

    result.fold(
      (success) {
        serverError = false;

        contratos = success.data;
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
  Future<void> getPdfByContratoId(int param) async {
    isLoading = true;
    final result = await contratoRepository.getPdfByContratoId(param);
    result.fold(
      (success) {
        serverError = false;
        pdfFile = success;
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
  Future<void> registerSignatureMe(ContratoRegisterSignatureParam param) async {
    isLoading = true;
    final result = await contratoRepository.registerSignatureMe(param);
    result.fold(
      (success) {
        serverError = false;
        resultMessageService.showMessageSuccess(
          TextConstant.sucessSignatureContractTitle,
          TextConstant.sucessSignatureContractMessage,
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
  cleanPDF() {
    pdfFile = null;
  }
}
