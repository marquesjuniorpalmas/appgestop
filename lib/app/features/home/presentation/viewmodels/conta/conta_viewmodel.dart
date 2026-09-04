// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/features/home/domain/params/conta/conta_read_ia_param.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/repository/conta_repository.dart';

part 'conta_viewmodel.g.dart';

class ContaViewmodel = ContaViewmodelBase with _$ContaViewmodel;

abstract class ContaViewmodelBase with Store {
  final ResultMessageService resultMessageService;
  final ContaRepository contaRepository;
  ContaViewmodelBase({
    required this.resultMessageService,
    required this.contaRepository,
  });

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  ContaReadIaParam? contaReadIaParam;

  @action
  Future<void> readDocsIa(File data) async {
    isLoading = true;

    final result = await contaRepository.readDocsIa(data);

    result.fold(
      (success) async {
        serverError = false;
        contaReadIaParam = success;
      },
      (failure) {
        serverError = true;
        resultMessageService.showMessageError(
          RestException.getErrorMessage(failure),
        );
        contaReadIaParam = null;
      },
    );

    isLoading = false;
  }

  @action
  Future<void> clear() async{
    contaReadIaParam = null;
  }
}
