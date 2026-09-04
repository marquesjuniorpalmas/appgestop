// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'system_unit_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SystemUnitController on SystemUnitControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading => (_$isLoadingComputed ??= Computed<bool>(
    () => super.isLoading,
    name: 'SystemUnitControllerBase.isLoading',
  )).value;
  Computed<bool>? _$isServerErrorComputed;

  @override
  bool get isServerError => (_$isServerErrorComputed ??= Computed<bool>(
    () => super.isServerError,
    name: 'SystemUnitControllerBase.isServerError',
  )).value;
  Computed<SystemUnitEntity?>? _$systemUnitComputed;

  @override
  SystemUnitEntity? get systemUnit =>
      (_$systemUnitComputed ??= Computed<SystemUnitEntity?>(
        () => super.systemUnit,
        name: 'SystemUnitControllerBase.systemUnit',
      )).value;
  Computed<List<SystemUnitEntity>?>? _$systemUnitsComputed;

  @override
  List<SystemUnitEntity>? get systemUnits =>
      (_$systemUnitsComputed ??= Computed<List<SystemUnitEntity>?>(
        () => super.systemUnits,
        name: 'SystemUnitControllerBase.systemUnits',
      )).value;

  late final _$listAllAsyncAction = AsyncAction(
    'SystemUnitControllerBase.listAll',
    context: context,
  );

  @override
  Future<void> listAll() {
    return _$listAllAsyncAction.run(() => super.listAll());
  }

  late final _$setSystemUnitAsyncAction = AsyncAction(
    'SystemUnitControllerBase.setSystemUnit',
    context: context,
  );

  @override
  Future<void> setSystemUnit(SystemUnitEntity newSystemUnit) {
    return _$setSystemUnitAsyncAction.run(
      () => super.setSystemUnit(newSystemUnit),
    );
  }

  late final _$cleanAsyncAction = AsyncAction(
    'SystemUnitControllerBase.clean',
    context: context,
  );

  @override
  Future<void> clean() {
    return _$cleanAsyncAction.run(() => super.clean());
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
isServerError: ${isServerError},
systemUnit: ${systemUnit},
systemUnits: ${systemUnits}
    ''';
  }
}
