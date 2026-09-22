// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'carro_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CarroViewmodel on CarroViewmodelBase, Store {
  late final _$isLoadingAtom = Atom(
    name: 'CarroViewmodelBase.isLoading',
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
    name: 'CarroViewmodelBase.serverError',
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

  late final _$carAtom = Atom(name: 'CarroViewmodelBase.car', context: context);

  @override
  CarroEntity? get car {
    _$carAtom.reportRead();
    return super.car;
  }

  @override
  set car(CarroEntity? value) {
    _$carAtom.reportWrite(value, super.car, () {
      super.car = value;
    });
  }

  late final _$showCartaVerdeAsyncAction = AsyncAction(
    'CarroViewmodelBase.showCartaVerde',
    context: context,
  );

  @override
  Future<void> showCartaVerde() {
    return _$showCartaVerdeAsyncAction.run(() => super.showCartaVerde());
  }

  late final _$CarroViewmodelBaseActionController = ActionController(
    name: 'CarroViewmodelBase',
    context: context,
  );

  @override
  dynamic clean() {
    final _$actionInfo = _$CarroViewmodelBaseActionController.startAction(
      name: 'CarroViewmodelBase.clean',
    );
    try {
      return super.clean();
    } finally {
      _$CarroViewmodelBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
serverError: ${serverError},
car: ${car}
    ''';
  }
}
