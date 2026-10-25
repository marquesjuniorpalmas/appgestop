// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pessoa_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PessoaViewmodel on PessoaViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'PessoaViewmodelBase.isLoading',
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
    name: 'PessoaViewmodelBase.serverError',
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

  late final _$personAtom = Atom(
    name: 'PessoaViewmodelBase.person',
    context: context,
  );

  @override
  PessoaEntity? get person {
    _$personAtom.reportRead();
    return super.person;
  }

  @override
  set person(PessoaEntity? value) {
    _$personAtom.reportWrite(value, super.person, () {
      super.person = value;
    });
  }

  late final _$fleetPersonAtom = Atom(
    name: 'PessoaViewmodelBase.fleetPerson',
    context: context,
  );

  @override
  PessoaEntity? get fleetPerson {
    _$fleetPersonAtom.reportRead();
    return super.fleetPerson;
  }

  @override
  set fleetPerson(PessoaEntity? value) {
    _$fleetPersonAtom.reportWrite(value, super.fleetPerson, () {
      super.fleetPerson = value;
    });
  }

  late final _$showTvdeCardAsyncAction = AsyncAction(
    'PessoaViewmodelBase.showTvdeCard',
    context: context,
  );

  @override
  Future<void> showTvdeCard() {
    return _$showTvdeCardAsyncAction.run(() => super.showTvdeCard());
  }

  late final _$showGeneralInformationAsyncAction = AsyncAction(
    'PessoaViewmodelBase.showGeneralInformation',
    context: context,
  );

  @override
  Future<void> showGeneralInformation() {
    return _$showGeneralInformationAsyncAction.run(
      () => super.showGeneralInformation(),
    );
  }

  late final _$showGestaoFrotaAsyncAction = AsyncAction(
    'PessoaViewmodelBase.showGestaoFrota',
    context: context,
  );

  @override
  Future<void> showGestaoFrota() {
    return _$showGestaoFrotaAsyncAction.run(() => super.showGestaoFrota());
  }

  late final _$updatePersonTypeAsyncAction = AsyncAction(
    'PessoaViewmodelBase.updatePersonType',
    context: context,
  );

  @override
  Future<void> updatePersonType(int param) {
    return _$updatePersonTypeAsyncAction.run(
      () => super.updatePersonType(param),
    );
  }

  late final _$PessoaViewmodelBaseActionController = ActionController(
    name: 'PessoaViewmodelBase',
    context: context,
  );

  @override
  dynamic clean() {
    final _$actionInfo = _$PessoaViewmodelBaseActionController.startAction(
      name: 'PessoaViewmodelBase.clean',
    );
    try {
      return super.clean();
    } finally {
      _$PessoaViewmodelBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
serverError: ${serverError},
person: ${person},
fleetPerson: ${fleetPerson}
    ''';
  }
}
