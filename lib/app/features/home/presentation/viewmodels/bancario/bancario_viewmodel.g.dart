// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bancario_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$BancarioViewmodel on BancarioViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'BancarioViewmodelBase.isLoading',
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
    name: 'BancarioViewmodelBase.serverError',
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

  late final _$bankAtom = Atom(
    name: 'BancarioViewmodelBase.bank',
    context: context,
  );

  @override
  BancarioEntity? get bank {
    _$bankAtom.reportRead();
    return super.bank;
  }

  @override
  set bank(BancarioEntity? value) {
    _$bankAtom.reportWrite(value, super.bank, () {
      super.bank = value;
    });
  }

  late final _$showMeAsyncAction = AsyncAction(
    'BancarioViewmodelBase.showMe',
    context: context,
  );

  @override
  Future<void> showMe() {
    return _$showMeAsyncAction.run(() => super.showMe());
  }

  late final _$BancarioViewmodelBaseActionController = ActionController(
    name: 'BancarioViewmodelBase',
    context: context,
  );

  @override
  dynamic clean() {
    final _$actionInfo = _$BancarioViewmodelBaseActionController.startAction(
      name: 'BancarioViewmodelBase.clean',
    );
    try {
      return super.clean();
    } finally {
      _$BancarioViewmodelBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
serverError: ${serverError},
bank: ${bank}
    ''';
  }
}
