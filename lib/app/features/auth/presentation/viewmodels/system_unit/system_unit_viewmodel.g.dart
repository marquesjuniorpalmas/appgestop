// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'system_unit_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SystemUnitViewmodel on SystemUnitViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'SystemUnitViewmodelBase.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$serverErrorAtom = Atom(
    name: 'SystemUnitViewmodelBase.serverError',
    context: context,
  );

  @override
  bool get serverError {
    _$serverErrorAtom.reportRead();
    return super.serverError;
  }

  @override
  set serverError(bool value) {
    _$serverErrorAtom.reportWrite(value, super.serverError, () {
      super.serverError = value;
    });
  }

  late final _$systemUnitAtom = Atom(
    name: 'SystemUnitViewmodelBase.systemUnit',
    context: context,
  );

  @override
  SystemUnitEntity? get systemUnit {
    _$systemUnitAtom.reportRead();
    return super.systemUnit;
  }

  @override
  set systemUnit(SystemUnitEntity? value) {
    _$systemUnitAtom.reportWrite(value, super.systemUnit, () {
      super.systemUnit = value;
    });
  }

  late final _$systemUnitsAtom = Atom(
    name: 'SystemUnitViewmodelBase.systemUnits',
    context: context,
  );

  @override
  List<SystemUnitEntity>? get systemUnits {
    _$systemUnitsAtom.reportRead();
    return super.systemUnits;
  }

  @override
  set systemUnits(List<SystemUnitEntity>? value) {
    _$systemUnitsAtom.reportWrite(value, super.systemUnits, () {
      super.systemUnits = value;
    });
  }

  late final _$setSystemUnitAsyncAction = AsyncAction(
    'SystemUnitViewmodelBase.setSystemUnit',
    context: context,
  );

  @override
  Future<void> setSystemUnit(SystemUnitEntity newSystemUnit) {
    return _$setSystemUnitAsyncAction.run(
      () => super.setSystemUnit(newSystemUnit),
    );
  }

  late final _$cleanAsyncAction = AsyncAction(
    'SystemUnitViewmodelBase.clean',
    context: context,
  );

  @override
  Future<void> clean() {
    return _$cleanAsyncAction.run(() => super.clean());
  }

  late final _$listAllAsyncAction = AsyncAction(
    'SystemUnitViewmodelBase.listAll',
    context: context,
  );

  @override
  Future<void> listAll() {
    return _$listAllAsyncAction.run(() => super.listAll());
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
serverError: ${serverError},
systemUnit: ${systemUnit},
systemUnits: ${systemUnits}
    ''';
  }
}
