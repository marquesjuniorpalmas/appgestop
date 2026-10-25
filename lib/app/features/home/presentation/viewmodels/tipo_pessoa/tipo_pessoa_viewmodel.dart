// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/entities/tipo_pessoa_entity.dart';
import 'package:gestop/app/features/home/domain/repository/tipo_pessoa_repository.dart';
import 'package:mobx/mobx.dart';

part 'tipo_pessoa_viewmodel.g.dart';

class TipoPessoaViewmodel = TipoPessoaViewmodelBase with _$TipoPessoaViewmodel;

abstract class TipoPessoaViewmodelBase with Store {
  final ResultMessageService resultMessageService;
  final TipoPessoaRepository tipoPessoaRepository;
  TipoPessoaViewmodelBase({
    required this.resultMessageService,
    required this.tipoPessoaRepository,
  });

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  List<TipoPessoaEntity>? tipoPessoas;

  @action
  Future<void> listAllActive() async {
    isLoading = true;

    final result = await tipoPessoaRepository.listAllActive();

    result.fold(
      (success) {
        serverError = false;
        tipoPessoas = success;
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
