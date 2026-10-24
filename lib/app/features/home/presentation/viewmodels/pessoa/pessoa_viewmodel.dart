import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/entities/pessoa_entity.dart';
import 'package:gestop/app/features/home/domain/repository/pessoa_repository.dart';
import 'package:mobx/mobx.dart';
part 'pessoa_viewmodel.g.dart';

class PessoaViewmodel = PessoaViewmodelBase with _$PessoaViewmodel;

abstract class PessoaViewmodelBase with Store {
  final ResultMessageService resultMessageService;
  final PessoaRepository pessoaRepository;
  PessoaViewmodelBase({
    required this.resultMessageService,
    required this.pessoaRepository,
  });

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  PessoaEntity? person;

  @observable
  PessoaEntity? fleetPerson;

  @action
  Future<void> showTvdeCard() async {
    isLoading = true;

    final result = await pessoaRepository.showTvdeCard();

    result.fold(
      (success) {
        serverError = false;
        person = success;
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
  Future<void> showGeneralInformation() async {
    isLoading = true;

    final result = await pessoaRepository.showGeneralInformation();

    result.fold(
      (success) {
        serverError = false;
        person = success;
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
  Future<void> showGestaoFrota() async {
    isLoading = true;

    final result = await pessoaRepository.showGestaoFrota();

    result.fold(
      (success) {
        serverError = false;
        fleetPerson = success;
      },
      (failure) {
        serverError = true;
      },
    );

    isLoading = false;
  }

  @action
  Future<void> updatePersonType(int param) async {
    isLoading = true;

    final result = await pessoaRepository.updatePersonType(param);

    result.fold(
      (success) {
        serverError = false;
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
    person = null;
    fleetPerson = null;
  }
}
