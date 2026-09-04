// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/features/auth/domain/entites/sistem_unit_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/core/services/messages/result_message_service.dart';
import 'package:gestop/app/features/auth/domain/repositories/system_unit_repository.dart';

part 'system_unit_viewmodel.g.dart';

class SystemUnitViewmodel = SystemUnitViewmodelBase with _$SystemUnitViewmodel;

abstract class SystemUnitViewmodelBase with Store {
    final ResultMessageService resultMessageService;
  final SystemUnitRepository systemUnitRepository;
  SystemUnitViewmodelBase({
    required this.resultMessageService,
    required this.systemUnitRepository,
  });

   @observable
  bool isLoading = false;

  @observable
  bool serverError = false;

  @observable
  SystemUnitEntity? systemUnit;

  @observable
  List<SystemUnitEntity>? systemUnits;

  @action
  Future<void> setSystemUnit(SystemUnitEntity newSystemUnit) async {
    systemUnit = newSystemUnit;
  }

    @action
  Future<void> clean() async {
    systemUnit = null;
  }

  @action
  Future<void> listAll() async {
    isLoading = true;

    final result = await systemUnitRepository.listAll();

    result.fold(
      (success) {
        serverError = false;
        systemUnits = success;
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
