import 'dart:typed_data';

import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/entities/extrato_acerto_entity.dart';
import 'package:gestop/app/features/home/domain/repository/extrato_acerto_repository.dart';
import 'package:mobx/mobx.dart';
part 'extrato_acerto_viewmodel.g.dart';

class ExtratoAcertoViewmodel = ExtratoAcertoViewmodelBase
    with _$ExtratoAcertoViewmodel;

abstract class ExtratoAcertoViewmodelBase with Store {
  final ResultMessageService resultMessageService;
  final ExtratoAcertoRepository extratoAcertoRepository;
  ExtratoAcertoViewmodelBase({
    required this.resultMessageService,
    required this.extratoAcertoRepository,
  });
  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  List<ExtratoAcertoEntity>? extratos;

  @observable
  int currentPage = 1;

  @observable
  int totalPages = 1;

  @observable
  Uint8List? pdfFile;

  @action
  Future<void> listMe({int page = 1}) async {
    isLoading = true;

    final result = await extratoAcertoRepository.listMe(page: page);

    result.fold(
      (success) {
        serverError = false;
        extratos = success.data;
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
  Future<void> getPdfByAcertoId(int param) async {
    isLoading = true;
    final result = await extratoAcertoRepository.getPdfByAcertoId(param);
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
  cleanPDF() {
    pdfFile = null;
  }
}
