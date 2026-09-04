// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gestop/app/features/auth/domain/entites/sistem_unit_entity.dart';
import 'package:mobx/mobx.dart';

import 'package:gestop/app/features/auth/presentation/viewmodels/system_unit/system_unit_viewmodel.dart';

part 'system_unit_controller.g.dart';

class SystemUnitController = SystemUnitControllerBase
    with _$SystemUnitController;

abstract class SystemUnitControllerBase with Store {
  final SystemUnitViewmodel systemUnitViewmodel;
  SystemUnitControllerBase({required this.systemUnitViewmodel});

  @computed
  bool get isLoading => systemUnitViewmodel.isLoading;

  @computed
  bool get isServerError => systemUnitViewmodel.serverError;

  @computed
  SystemUnitEntity? get systemUnit => systemUnitViewmodel.systemUnit;

  @computed
  List<SystemUnitEntity>? get systemUnits => systemUnitViewmodel.systemUnits;

  @action
  Future<void> listAll() async {
    await systemUnitViewmodel.listAll();
  }

  @action
  Future<void> setSystemUnit(SystemUnitEntity newSystemUnit) async {
    await systemUnitViewmodel.setSystemUnit(newSystemUnit);
  }

  @action
  Future<void> clean() async {
    await systemUnitViewmodel.clean();
  }
}
