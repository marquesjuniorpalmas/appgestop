// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/home/domain/entities/bancario_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/home/domain/repository/bancario_repository.dart';

part 'bancario_viewmodel.g.dart';

class BancarioViewmodel = BancarioViewmodelBase with _$BancarioViewmodel;

abstract class BancarioViewmodelBase with Store {
  final ResultMessageService resultMessageService;
  final BancarioRepository bancarioRepository;
  BancarioViewmodelBase({
    required this.resultMessageService,
    required this.bancarioRepository,
  });

  @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  BancarioEntity? bank;

  @action
  Future<void> showMe() async {
    isLoading = true;

    final result = await bancarioRepository.showMe();

    result.fold(
      (success) {
        serverError = false;
        bank = success;
      },
      (failure) {
        serverError = true;
      },
    );

    isLoading = false;
  }

  @action
  clean() {
    bank = null;
  }
}
